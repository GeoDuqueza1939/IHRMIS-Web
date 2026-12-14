"use strict";

import crypto from 'crypto';
import fs from 'fs';
import os from 'os';
import path from 'path';
import multer from 'multer';
import { fileTypeFromFile } from 'file-type';
import config from './config.mjs';
import { createStorageDriver, sanitizeDownloadFilename, sha256File } from './seshat-storage.mjs';

// ENUM_Res_History_Action ids (model seeds)
const HISTORY_ACTION = Object.freeze({
    unspecified: 0, created: 1, metadataUpdated: 2, contentReplaced: 3,
    archived: 4, restored: 5, purged: 6, contentReverted: 7,
});
// ENUM_Storage_Operation_Type / _Status ids (model seeds)
const OP_TYPE = Object.freeze({ unspecified: 0, deleteFallback: 1, deleteOrphan: 2, verify: 3, reconcile: 4 });
const OP_STATUS = Object.freeze({ unspecified: 0, pending: 1, inProgress: 2, completed: 3, failed: 4, abandoned: 5 });

// Formats that must never be served as ordinary uploads (active content /
// executables). Detected by extension AND carried MIME after sniffing.
const DENY_EXTENSIONS = new Set([
    'html', 'htm', 'xhtml', 'js', 'mjs', 'cjs', 'css', 'svg', 'xml',
    'exe', 'bat', 'cmd', 'com', 'scr', 'msi', 'sh', 'bash', 'php', 'jsp', 'asp', 'aspx', 'jar', 'swf',
]);

function httpError(status, message) {
    const err = new Error(message);
    err.statusCode = status;
    return err;
}

const RESOURCE_SELECT =
    'SELECT r.*, d.`name` AS doc_type_name, h.`name` AS hosting_type_name, '
    + 'f.`code` AS file_format_code, f.`extension` AS file_format_extension, f.`mime_string` AS mime_string, '
    + 'u.`username` AS uploaded_by_name '
    + 'FROM `Resource` r '
    + 'JOIN `ENUM_Res_Doc_Type` d ON d.`doc_type` = r.`doc_type` '
    + 'JOIN `ENUM_Res_Hosting_Type` h ON h.`hosting_type` = r.`hosting_type` '
    + 'JOIN `File_Format` f ON f.`file_formatId` = r.`file_formatId` '
    + 'LEFT JOIN `User` u ON u.`userId` = r.`uploaded_by`';

export default class seshat {
    app_name = 'IHRMIS';
    module_name = 'Secure Electronic Storage, Handling, and Access Technology';
    module_shortname = 'SESHAT';

    #ihrmis_app = null;
    #logger = null;
    #controller = null;
    #drivers = new Map();
    #upload = null;
    #workerTimer = null;
    #workerRunning = false;

    constructor(ihrmis_app) {
        this.#ihrmis_app = ihrmis_app;
        this.#logger = this.#ihrmis_app.getLogger(this);
        this.#controller = this.#ihrmis_app.getController(this);
        const stagingDir = path.join(os.tmpdir(), 'ihrmis-seshat-staging');
        fs.mkdirSync(stagingDir, { recursive: true });
        this.#upload = multer({
            storage: multer.diskStorage({
                destination: stagingDir,
                filename: (_req, _file, cb) => cb(null, crypto.randomBytes(16).toString('hex')),
            }),
            limits: {
                fileSize: config.storage.maxUploadBytes,
                files: 1,
                fields: 24,
                parts: 25,
            },
        });
        this.#setupRoutes();
        this.#startWorker();
    }

    #db() {
        try {
            return this.#ihrmis_app?.getDatabase?.(this) ?? null;
        } catch {
            return null;
        }
    }

    #setupRoutes() {
        if (!this.#controller) return;
        const api = `${config.baseDir}/api/v1/seshat`;
        try {
            this.#controller.addCustomRoute('get', `${api}/meta`, (req, res) => this.#handleMeta(req, res));
            this.#controller.addCustomRoute('get', `${api}/resources`, (req, res) => this.#handleList(req, res));
            this.#controller.addCustomRoute('post', `${api}/resources`, (req, res) => this.#handleCreate(req, res));
            this.#controller.addCustomRoute('get', `${api}/resources/:resourceId`, (req, res) => this.#handleGet(req, res));
            this.#controller.addCustomRoute('patch', `${api}/resources/:resourceId`, (req, res) => this.#handlePatch(req, res));
            this.#controller.addCustomRoute('put', `${api}/resources/:resourceId/content`, (req, res) => this.#handleReplaceContent(req, res));
            this.#controller.addCustomRoute('delete', `${api}/resources/:resourceId`, (req, res) => this.#handleDelete(req, res));
            this.#controller.addCustomRoute('get', `${config.baseDir}/res/:resourceId`, (req, res) => this.#handleDownload(req, res));
        } catch (err) {
            this.#logger?.error(`SESHAT route setup failed: ${err?.message ?? String(err)}`);
        }
    }

    // --- authN/authZ/CSRF helpers ---

    async #userRoles(userId) {
        const db = this.#db();
        if (!db || userId == null) return [];
        try {
            const [rows] = await db.query(
                'SELECT r.`code` FROM `User_Role` ur JOIN `Role` r ON r.`roleId` = ur.`roleId` '
                + 'WHERE ur.`userId` = ? AND ur.`revoked_on` IS NULL '
                + 'AND (ur.`effective_until` IS NULL OR ur.`effective_until` > NOW())',
                [userId],
            );
            return (rows || []).map((r) => r.code);
        } catch (err) {
            this.#logger?.warn(`SESHAT role check failed: ${err.message}`);
            return [];
        }
    }

    /** Interim policy: SESHAT is SYS_ADMIN/HRMO-only (RBAC permissions later). */
    async #requireAccess(req, res, { redirectToLogin = false } = {}) {
        if (!req.session?.userId) {
            if (redirectToLogin) res.redirect(`${config.baseDir}/janus/login`);
            else res.status(401).json({ error: 'Authentication required.' });
            return false;
        }
        const roles = await this.#userRoles(req.session.userId);
        if (!roles.includes('SYS_ADMIN') && !roles.includes('HRMO')) {
            if (redirectToLogin) {
                res.status(403).render('error', {
                    baseDir: config.baseDir, app_name: config.shortname, statusCode: 403,
                    message: 'Access to resources is limited to system administrators and HRMO personnel.',
                });
            } else {
                res.status(403).json({ error: 'Insufficient permission for resource access.' });
            }
            return false;
        }
        return true;
    }

    #csrfToken(req) {
        if (!req?.session) return '';
        if (!req.session.csrfToken) req.session.csrfToken = crypto.randomBytes(32).toString('hex');
        return req.session.csrfToken;
    }

    #csrfValid(req) {
        const expected = req?.session?.csrfToken || '';
        const given = String(req?.body?._csrf || req?.headers?.['x-csrf-token'] || '');
        if (!expected || !given || expected.length !== given.length) return false;
        return crypto.timingSafeEqual(Buffer.from(expected), Buffer.from(given));
    }

    #sendError(res, err) {
        const status = Number(err?.statusCode || 500);
        if (status >= 500) this.#logger?.error(`SESHAT error ${status}: ${err.message}`);
        return res.status(status).json({ error: status >= 500 ? 'Resource operation failed.' : err.message });
    }

    // --- storage drivers ---

    async #driverFor(backend) {
        const key = String(backend || config.storage.driver || 'local').toLowerCase();
        if (!this.#drivers.has(key)) {
            this.#drivers.set(key, await createStorageDriver(key, config.storage, this.#logger));
        }
        return this.#drivers.get(key);
    }

    #defaultBackend() {
        return String(config.storage.driver || 'local').toLowerCase();
    }

    // --- validation helpers ---

    async #enumExists(db, table, column, value) {
        const [rows] = await db.query(`SELECT 1 FROM \`${table}\` WHERE \`${column}\` = ? LIMIT 1`, [value]);
        return !!rows?.length;
    }

    #validateWebUrl(raw) {
        let url;
        try {
            url = new URL(String(raw || ''));
        } catch {
            throw httpError(422, 'A valid web_url is required for Web-hosted resources.');
        }
        if (url.protocol !== 'https:' || !url.hostname || url.username || url.password) {
            throw httpError(422, 'Web resources must use an https URL without embedded credentials.');
        }
        const allowed = config.storage.webAllowedHosts || [];
        if (allowed.length) {
            const host = url.hostname.toLowerCase();
            const ok = allowed.some((a) => host === a || (a.startsWith('*.') && host.endsWith(a.slice(1))));
            if (!ok) throw httpError(422, 'Web resource host is not on the approved list.');
        }
        return url.href;
    }

    async #validateUploadFile(db, file) {
        if (!file) throw httpError(400, 'An uploaded file is required.');
        const ext = path.extname(String(file.originalname || '')).slice(1).toLowerCase();
        if (!ext || DENY_EXTENSIONS.has(ext)) {
            throw httpError(415, `Files of type ".${ext || '?'}" are not accepted for upload.`);
        }
        const sniffed = await fileTypeFromFile(file.path).catch(() => undefined);
        const [formats] = await db.query(
            'SELECT `file_formatId`, `code`, `name`, `extension`, `mime_string` FROM `File_Format`',
        );
        const normExt = (e) => String(e || '').toLowerCase().replace(/^\./, '');
        const canon = (e) => (normExt(e) === 'jpeg' ? 'jpg' : normExt(e));
        const byExt = (formats || []).find((f) => canon(f.extension) === canon(ext));
        const byMime = sniffed?.mime
            ? (formats || []).find((f) => String(f.mime_string || '').toLowerCase() === sniffed.mime.toLowerCase())
            : null;
        if (sniffed && byExt && byMime && Number(byExt.file_formatId) !== Number(byMime.file_formatId)) {
            throw httpError(415, 'Uploaded file content does not match its extension.');
        }
        const format = byMime || byExt;
        if (!format || Number(format.file_formatId) === 0) {
            throw httpError(415, 'Unsupported upload format.');
        }
        if (!sniffed) {
            // Text-like formats (txt/csv) have no magic bytes: require the
            // declared type to be text-ish and the extension to be known.
            const declared = String(file.mimetype || '').toLowerCase();
            if (!declared.startsWith('text/') && declared !== 'application/csv' && declared !== 'application/json') {
                throw httpError(415, 'Could not verify the uploaded file type.');
            }
        }
        const mime = sniffed?.mime || format.mime_string || file.mimetype;
        if (mime && DENY_EXTENSIONS.has(String(mime).split('/').pop())) {
            throw httpError(415, 'This file type is not accepted for upload.');
        }
        return { format, ext: sniffed?.ext || ext, mime };
    }

    #runUpload(req, res) {
        return new Promise((resolve, reject) => {
            this.#upload.single('file')(req, res, (err) => {
                if (err) {
                    const wrapped = err.code === 'LIMIT_FILE_SIZE'
                        ? httpError(413, `Upload exceeds the maximum size of ${config.storage.maxUploadBytes} bytes.`)
                        : httpError(400, `Upload rejected: ${err.message}`);
                    reject(wrapped);
                } else {
                    resolve();
                }
            });
        });
    }

    #cleanupTempFile(file) {
        if (file?.path) fs.promises.rm(file.path, { force: true }).catch(() => {});
    }

    // --- history snapshots ---

    async #revisionState(conn, resourceId) {
        const [rows] = await conn.query(
            'SELECT MAX(`revision_number`) AS rev, MAX(`content_revision`) AS crev '
            + 'FROM `Resource_History` WHERE `resourceId` = ?',
            [resourceId],
        );
        return {
            revision: Number(rows?.[0]?.rev || 1),
            contentRevision: Number(rows?.[0]?.crev || 1),
        };
    }

    async #insertHistory(conn, resource, action, changedBy, { revision, contentRevision, fallbackPath = null, fallbackRetainedOn = null, remarks = null }) {
        await conn.query(
            'INSERT INTO `Resource_History` (`resourceId`, `revision_number`, `content_revision`, '
            + '`resource_history_action`, `title`, `description`, `file_path`, `web_url`, `file_size`, '
            + '`checksum_sha256`, `storage_backend`, `doc_type`, `issuing_authority`, `issuance_code`, '
            + '`date_issued`, `hosting_type`, `file_formatId`, `fallback_path`, `fallback_retained_on`, '
            + '`changed_by`, `remarks`) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
            [
                resource.resourceId, revision, contentRevision, action,
                resource.title, resource.description ?? null, resource.file_path ?? null,
                resource.web_url ?? null, resource.file_size ?? null, resource.checksum_sha256 ?? null,
                resource.storage_backend ?? null, resource.doc_type, resource.issuing_authority ?? null,
                resource.issuance_code ?? null, resource.date_issued ?? null, resource.hosting_type,
                resource.file_formatId, fallbackPath, fallbackRetainedOn, changedBy, remarks,
            ],
        );
    }

    #publicResource(row) {
        if (!row) return null;
        const { file_path: _fp, deleted_by: _db, ...rest } = row;
        return rest;
    }

    async #fetchResource(db, resourceId) {
        const [rows] = await db.query(`${RESOURCE_SELECT} WHERE r.\`resourceId\` = ? LIMIT 1`, [resourceId]);
        return rows?.length ? rows[0] : null;
    }

    // --- handlers ---

    async #handleMeta(req, res) {
        if (!await this.#requireAccess(req, res)) return;
        const db = this.#db();
        if (!db) return this.#sendError(res, httpError(503, 'Database is not available.'));
        try {
            const [docTypes] = await db.query('SELECT `doc_type`, `name` FROM `ENUM_Res_Doc_Type` ORDER BY `doc_type`');
            const [hostingTypes] = await db.query('SELECT `hosting_type`, `name` FROM `ENUM_Res_Hosting_Type` ORDER BY `hosting_type`');
            const [formats] = await db.query('SELECT `file_formatId`, `code`, `name`, `extension`, `mime_string` FROM `File_Format` ORDER BY `file_formatId`');
            return res.json({ docTypes, hostingTypes, formats, backend: this.#defaultBackend() });
        } catch (err) {
            return this.#sendError(res, err);
        }
    }

    async #handleList(req, res) {
        if (!await this.#requireAccess(req, res)) return;
        const db = this.#db();
        if (!db) return this.#sendError(res, httpError(503, 'Database is not available.'));
        try {
            const limit = Math.min(Math.max(parseInt(req.query.limit, 10) || 50, 1), 100);
            const offset = Math.max(parseInt(req.query.offset, 10) || 0, 0);
            const where = ['r.`deleted_on` IS NULL'];
            const params = [];
            if (req.query.doc_type !== undefined && req.query.doc_type !== '') {
                where.push('r.`doc_type` = ?'); params.push(Number(req.query.doc_type));
            }
            if (req.query.hosting_type !== undefined && req.query.hosting_type !== '') {
                where.push('r.`hosting_type` = ?'); params.push(Number(req.query.hosting_type));
            }
            if (req.query.q) {
                where.push('(r.`title` LIKE ? OR r.`issuance_code` LIKE ?)');
                const like = `%${String(req.query.q).replace(/[%_]/g, '\\$&')}%`;
                params.push(like, like);
            }
            const [rows] = await db.query(
                `${RESOURCE_SELECT} WHERE ${where.join(' AND ')} ORDER BY r.\`uploaded_at\` DESC LIMIT ? OFFSET ?`,
                [...params, limit, offset],
            );
            return res.json({ resources: rows.map((r) => this.#publicResource(r)), limit, offset });
        } catch (err) {
            return this.#sendError(res, err);
        }
    }

    async #handleGet(req, res) {
        if (!await this.#requireAccess(req, res)) return;
        const db = this.#db();
        if (!db) return this.#sendError(res, httpError(503, 'Database is not available.'));
        try {
            const row = await this.#fetchResource(db, Number(req.params.resourceId));
            if (!row || row.deleted_on) throw httpError(404, 'Resource not found.');
            return res.json({ resource: this.#publicResource(row) });
        } catch (err) {
            return this.#sendError(res, err);
        }
    }

    async #handleCreate(req, res) {
        if (!await this.#requireAccess(req, res)) return;
        const isMultipart = String(req.headers['content-type'] || '').includes('multipart/form-data');
        let file = null;
        let promotedKey = null;
        let driver = null;
        try {
            if (isMultipart) await this.#runUpload(req, res);
            file = req.file || null;
            if (!this.#csrfValid(req)) throw httpError(403, 'Invalid or missing CSRF token.');
            const db = this.#db();
            if (!db) throw httpError(503, 'Database is not available.');
            const body = req.body || {};
            const title = String(body.title || '').trim();
            if (!title) throw httpError(422, 'Title is required.');
            const docType = Number(body.doc_type ?? 0);
            const hostingType = Number(body.hosting_type ?? 0);
            if (!await this.#enumExists(db, 'ENUM_Res_Doc_Type', 'doc_type', docType)) throw httpError(422, 'Unknown doc_type.');
            if (!await this.#enumExists(db, 'ENUM_Res_Hosting_Type', 'hosting_type', hostingType)) throw httpError(422, 'Unknown hosting_type.');
            const userId = Number(req.session.userId);
            let filePath = null;
            let webUrl = null;
            let fileSize = null;
            let checksum = null;
            let formatId = Number(body.file_formatId ?? 0);
            let backend = null;
            if (hostingType === 2) {
                webUrl = this.#validateWebUrl(body.web_url);
                if (file) throw httpError(422, 'Web-hosted resources are created with metadata only (no file upload).');
                if (formatId && !await this.#enumExists(db, 'File_Format', 'file_formatId', formatId)) {
                    throw httpError(422, 'Unknown file_formatId.');
                }
            } else {
                const validated = await this.#validateUploadFile(db, file);
                formatId = Number(validated.format.file_formatId);
                checksum = await sha256File(file.path);
                backend = this.#defaultBackend();
                driver = await this.#driverFor(backend);
                const staged = await driver.putStaged(file.path);
                promotedKey = await driver.promote(staged.stagingKey);
                filePath = promotedKey;
                fileSize = staged.size;
                if (backend !== 'local' && !(await driver.verify(promotedKey, checksum))) {
                    throw httpError(503, 'Stored file failed checksum verification; upload rejected.');
                }
            }
            const conn = await db.getConnection();
            let resourceId;
            try {
                await conn.beginTransaction();
                const [ins] = await conn.query(
                    'INSERT INTO `Resource` (`title`, `description`, `file_path`, `web_url`, `file_size`, '
                    + '`doc_type`, `issuing_authority`, `issuance_code`, `date_issued`, `hosting_type`, '
                    + '`file_formatId`, `checksum_sha256`, `storage_backend`, `uploaded_by`, `updated_by`) '
                    + 'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
                    [
                        title, body.description || null, filePath, webUrl, fileSize, docType,
                        body.issuing_authority || null, body.issuance_code || null,
                        body.date_issued || null, hostingType, formatId, checksum, backend,
                        userId, userId,
                    ],
                );
                resourceId = ins.insertId;
                await conn.query('UPDATE `Resource` SET `updated_on` = NOW() WHERE `resourceId` = ?', [resourceId]);
                await this.#insertHistory(conn, {
                    resourceId, title, description: body.description || null, file_path: filePath,
                    web_url: webUrl, file_size: fileSize, checksum_sha256: checksum,
                    storage_backend: backend, doc_type: docType,
                    issuing_authority: body.issuing_authority || null,
                    issuance_code: body.issuance_code || null,
                    date_issued: body.date_issued || null, hosting_type: hostingType,
                    file_formatId: formatId,
                }, HISTORY_ACTION.created, userId, { revision: 1, contentRevision: 1 });
                await conn.commit();
            } catch (err) {
                await conn.rollback().catch(() => {});
                if (promotedKey && driver) await driver.delete(promotedKey).catch(() => {});
                throw err;
            } finally {
                conn.release();
            }
            const created = await this.#fetchResource(db, resourceId);
            return res.status(201).json({ resource: this.#publicResource(created) });
        } catch (err) {
            return this.#sendError(res, err);
        } finally {
            this.#cleanupTempFile(file);
        }
    }

    async #handlePatch(req, res) {
        if (!await this.#requireAccess(req, res)) return;
        if (!this.#csrfValid(req)) return this.#sendError(res, httpError(403, 'Invalid or missing CSRF token.'));
        const db = this.#db();
        if (!db) return this.#sendError(res, httpError(503, 'Database is not available.'));
        try {
            const resourceId = Number(req.params.resourceId);
            const current = await this.#fetchResource(db, resourceId);
            if (!current || current.deleted_on) throw httpError(404, 'Resource not found.');
            const body = req.body || {};
            const allowed = ['title', 'description', 'issuing_authority', 'issuance_code', 'date_issued', 'doc_type'];
            const changes = {};
            for (const k of allowed) {
                if (body[k] !== undefined) changes[k] = k === 'doc_type' ? Number(body[k]) : body[k];
            }
            if (!Object.keys(changes).length) throw httpError(422, 'No updatable fields supplied.');
            if (changes.title !== undefined && !String(changes.title).trim()) throw httpError(422, 'Title is required.');
            if (changes.doc_type !== undefined
                && !await this.#enumExists(db, 'ENUM_Res_Doc_Type', 'doc_type', changes.doc_type)) {
                throw httpError(422, 'Unknown doc_type.');
            }
            const conn = await db.getConnection();
            let updated;
            try {
                await conn.beginTransaction();
                const { revision, contentRevision } = await this.#revisionState(conn, resourceId);
                const ifMatch = req.headers['if-match'] ? Number(req.headers['if-match']) : null;
                if (ifMatch != null && ifMatch !== revision) throw httpError(409, 'Resource was modified since it was loaded (revision mismatch).');
                const userId = Number(req.session.userId);
                const setSql = Object.keys(changes).map((k) => `\`${k}\` = ?`).join(', ');
                await conn.query(
                    `UPDATE \`Resource\` SET ${setSql}, \`updated_on\` = NOW(), \`updated_by\` = ? WHERE \`resourceId\` = ? AND \`deleted_on\` IS NULL`,
                    [...Object.values(changes), userId, resourceId],
                );
                const [fresh] = await conn.query(`${RESOURCE_SELECT} WHERE r.\`resourceId\` = ? LIMIT 1`, [resourceId]);
                updated = fresh?.[0];
                await this.#insertHistory(conn, updated, HISTORY_ACTION.metadataUpdated, userId, {
                    revision: revision + 1, contentRevision,
                });
                await conn.commit();
            } catch (err) {
                await conn.rollback().catch(() => {});
                throw err;
            } finally {
                conn.release();
            }
            return res.json({ resource: this.#publicResource(updated) });
        } catch (err) {
            return this.#sendError(res, err);
        }
    }

    async #handleReplaceContent(req, res) {
        if (!await this.#requireAccess(req, res)) return;
        let file = null;
        let promotedKey = null;
        let driver = null;
        try {
            await this.#runUpload(req, res);
            file = req.file || null;
            if (!this.#csrfValid(req)) throw httpError(403, 'Invalid or missing CSRF token.');
            const db = this.#db();
            if (!db) throw httpError(503, 'Database is not available.');
            const resourceId = Number(req.params.resourceId);
            const current = await this.#fetchResource(db, resourceId);
            if (!current || current.deleted_on) throw httpError(404, 'Resource not found.');
            if (Number(current.hosting_type) === 2) {
                throw httpError(422, 'Web-hosted resources have no stored content to replace.');
            }
            const validated = await this.#validateUploadFile(db, file);
            const checksum = await sha256File(file.path);
            const backend = this.#defaultBackend();
            driver = await this.#driverFor(backend);
            const staged = await driver.putStaged(file.path);
            promotedKey = await driver.promote(staged.stagingKey);
            if (backend !== 'local' && !(await driver.verify(promotedKey, checksum))) {
                throw httpError(503, 'Stored file failed checksum verification; replacement rejected.');
            }
            const userId = Number(req.session.userId);
            const conn = await db.getConnection();
            let updated;
            try {
                await conn.beginTransaction();
                const { revision, contentRevision } = await this.#revisionState(conn, resourceId);
                const ifMatch = req.headers['if-match'] ? Number(req.headers['if-match']) : null;
                if (ifMatch != null && ifMatch !== revision) throw httpError(409, 'Resource was modified since it was loaded (revision mismatch).');
                const [freshRows] = await conn.query(
                    'SELECT * FROM `Resource` WHERE `resourceId` = ? AND `deleted_on` IS NULL FOR UPDATE', [resourceId],
                );
                const fresh = freshRows?.[0];
                if (!fresh) throw httpError(404, 'Resource not found.');
                const previousPath = fresh.file_path || null;
                const previousBackend = fresh.storage_backend || backend;
                await conn.query(
                    'UPDATE `Resource` SET `file_path` = ?, `file_size` = ?, `checksum_sha256` = ?, '
                    + '`storage_backend` = ?, `file_formatId` = ?, `updated_on` = NOW(), `updated_by` = ? '
                    + 'WHERE `resourceId` = ?',
                    [promotedKey, staged.size, checksum, backend, validated.format.file_formatId, userId, resourceId],
                );
                const [afterRows] = await conn.query(`${RESOURCE_SELECT} WHERE r.\`resourceId\` = ? LIMIT 1`, [resourceId]);
                updated = afterRows?.[0];
                await this.#insertHistory(conn, updated, HISTORY_ACTION.contentReplaced, userId, {
                    revision: revision + 1,
                    contentRevision: contentRevision + 1,
                    fallbackPath: previousPath,
                    fallbackRetainedOn: previousPath ? new Date() : null,
                });
                // Queue deletion of the fallback this replacement supersedes.
                const [prevFallback] = await conn.query(
                    'SELECT `resource_historyId`, `fallback_path`, `storage_backend` FROM `Resource_History` '
                    + 'WHERE `resourceId` = ? AND `fallback_path` IS NOT NULL AND `fallback_discarded_on` IS NULL '
                    + 'AND `resource_history_action` = ? ORDER BY `resource_historyId` DESC LIMIT 1',
                    [resourceId, HISTORY_ACTION.contentReplaced],
                );
                // (the row just inserted has its own fallback_path; the one to
                // discard is the newest *earlier* fallback)
                const [fallbacks] = await conn.query(
                    'SELECT `resource_historyId`, `fallback_path`, `storage_backend` FROM `Resource_History` '
                    + 'WHERE `resourceId` = ? AND `fallback_path` IS NOT NULL AND `fallback_discarded_on` IS NULL '
                    + 'ORDER BY `resource_historyId` ASC',
                    [resourceId],
                );
                const discardable = (fallbacks || []).slice(0, -1);
                for (const fb of discardable) {
                    await conn.query(
                        'INSERT INTO `Resource_Storage_Operation` (`resourceId`, `storage_backend`, `storage_key`, '
                        + '`operation_type`, `status`) VALUES (?, ?, ?, ?, ?)',
                        [resourceId, fb.storage_backend || previousBackend, fb.fallback_path,
                            OP_TYPE.deleteFallback, OP_STATUS.pending],
                    );
                }
                await conn.commit();
            } catch (err) {
                await conn.rollback().catch(() => {});
                if (promotedKey && driver) await driver.delete(promotedKey).catch(() => {});
                throw err;
            } finally {
                conn.release();
            }
            return res.json({ resource: this.#publicResource(updated) });
        } catch (err) {
            return this.#sendError(res, err);
        } finally {
            this.#cleanupTempFile(file);
        }
    }

    async #handleDelete(req, res) {
        if (!await this.#requireAccess(req, res)) return;
        if (!this.#csrfValid(req)) return this.#sendError(res, httpError(403, 'Invalid or missing CSRF token.'));
        const db = this.#db();
        if (!db) return this.#sendError(res, httpError(503, 'Database is not available.'));
        try {
            const resourceId = Number(req.params.resourceId);
            const conn = await db.getConnection();
            try {
                await conn.beginTransaction();
                const [rows] = await conn.query(
                    'SELECT * FROM `Resource` WHERE `resourceId` = ? AND `deleted_on` IS NULL FOR UPDATE', [resourceId],
                );
                const current = rows?.[0];
                if (!current) throw httpError(404, 'Resource not found.');
                const { revision, contentRevision } = await this.#revisionState(conn, resourceId);
                const userId = Number(req.session.userId);
                await conn.query(
                    'UPDATE `Resource` SET `deleted_on` = NOW(), `deleted_by` = ?, `updated_on` = NOW(), `updated_by` = ? WHERE `resourceId` = ?',
                    [userId, userId, resourceId],
                );
                const [afterRows] = await conn.query(`${RESOURCE_SELECT} WHERE r.\`resourceId\` = ? LIMIT 1`, [resourceId]);
                await this.#insertHistory(conn, afterRows?.[0] || current, HISTORY_ACTION.archived, userId, {
                    revision: revision + 1, contentRevision,
                });
                await conn.commit();
            } catch (err) {
                await conn.rollback().catch(() => {});
                throw err;
            } finally {
                conn.release();
            }
            return res.status(204).end();
        } catch (err) {
            return this.#sendError(res, err);
        }
    }

    async #handleDownload(req, res) {
        if (!await this.#requireAccess(req, res, { redirectToLogin: true })) return;
        const db = this.#db();
        if (!db) return this.#sendError(res, httpError(503, 'Database is not available.'));
        try {
            const resourceId = Number(req.params.resourceId);
            const row = await this.#fetchResource(db, resourceId);
            if (!row || row.deleted_on) throw httpError(404, 'Resource not found.');
            if (Number(row.hosting_type) === 2) {
                const href = this.#validateWebUrl(row.web_url);
                return res.redirect(302, href);
            }
            if (!row.file_path) throw httpError(404, 'Resource content is not available.');
            const driver = await this.#driverFor(row.storage_backend || this.#defaultBackend());
            const st = await driver.stat(row.file_path).catch(() => null);
            if (!st) throw httpError(404, 'Resource content is not available.');
            const filename = sanitizeDownloadFilename(row.title, row.file_format_extension || row.file_format_code);
            res.setHeader('Content-Type', row.mime_string || 'application/octet-stream');
            res.setHeader('Content-Disposition', `attachment; filename="${filename.replace(/"/g, '')}"`);
            res.setHeader('Content-Length', String(st.size));
            const range = /^bytes=(\d*)-(\d*)$/.exec(String(req.headers.range || ''));
            let stream;
            if (range && driver.capabilities.rangeReads) {
                const start = range[1] ? Number(range[1]) : 0;
                const end = range[2] ? Number(range[2]) : st.size - 1;
                if (start > end || start >= st.size) {
                    res.setHeader('Content-Range', `bytes */${st.size}`);
                    return res.status(416).end();
                }
                res.setHeader('Content-Range', `bytes ${start}-${Math.min(end, st.size - 1)}/${st.size}`);
                res.status(206);
                stream = await driver.openReadStream(row.file_path, { start, end: Math.min(end, st.size - 1) });
            } else {
                stream = await driver.openReadStream(row.file_path);
            }
            stream.on('error', (err) => {
                this.#logger?.error(`SESHAT download stream failed (resource=${resourceId}): ${err.message}`);
                if (!res.headersSent) res.status(502).end();
                else res.destroy();
            });
            return stream.pipe(res);
        } catch (err) {
            if (res.headersSent) return;
            return this.#sendError(res, err);
        }
    }

    // --- cleanup worker ---

    #startWorker() {
        const tick = async () => {
            if (this.#workerRunning) return;
            this.#workerRunning = true;
            const db = this.#db();
            try {
                if (!db) return;
                const [ops] = await db.query(
                    'SELECT * FROM `Resource_Storage_Operation` '
                    + 'WHERE `operation_type` IN (?, ?, ?) AND `status` IN (?, ?) '
                    + 'AND (`next_attempt_on` IS NULL OR `next_attempt_on` <= NOW()) '
                    + 'ORDER BY `created_on` ASC LIMIT 5',
                    [OP_TYPE.deleteFallback, OP_TYPE.deleteOrphan, OP_TYPE.verify, OP_STATUS.pending, OP_STATUS.failed],
                );
                for (const op of ops || []) {
                    const [claim] = await db.query(
                        'UPDATE `Resource_Storage_Operation` SET `status` = ?, `attempts` = `attempts` + 1 '
                        + 'WHERE `operationId` = ? AND `status` IN (?, ?)',
                        [OP_STATUS.inProgress, op.operationId, OP_STATUS.pending, OP_STATUS.failed],
                    );
                    if (!claim?.affectedRows) continue;
                    const attempts = Number(op.attempts || 0) + 1;
                    try {
                        const driver = await this.#driverFor(op.storage_backend || this.#defaultBackend());
                        if (Number(op.operation_type) === OP_TYPE.verify) {
                            const [rrows] = await db.query(
                                'SELECT `checksum_sha256` FROM `Resource` WHERE `resourceId` = ?', [op.resourceId],
                            );
                            const ok = await driver.verify(op.storage_key, rrows?.[0]?.checksum_sha256 || null);
                            if (!ok) throw new Error('checksum verification failed');
                        } else {
                            await driver.delete(op.storage_key);
                            if (Number(op.operation_type) === OP_TYPE.deleteFallback) {
                                await db.query(
                                    'UPDATE `Resource_History` SET `fallback_discarded_on` = NOW() '
                                    + 'WHERE `resourceId` = ? AND `fallback_path` = ? AND `fallback_discarded_on` IS NULL',
                                    [op.resourceId, op.storage_key],
                                );
                            }
                        }
                        await db.query(
                            'UPDATE `Resource_Storage_Operation` SET `status` = ?, `completed_on` = NOW(), `last_error` = NULL WHERE `operationId` = ?',
                            [OP_STATUS.completed, op.operationId],
                        );
                    } catch (err) {
                        const abandoned = attempts >= 5;
                        const backoffMin = Math.min(2 ** attempts, 60);
                        await db.query(
                            'UPDATE `Resource_Storage_Operation` SET `status` = ?, `last_error` = ?, '
                            + '`next_attempt_on` = DATE_ADD(NOW(), INTERVAL ? MINUTE) WHERE `operationId` = ?',
                            [abandoned ? OP_STATUS.abandoned : OP_STATUS.failed,
                                String(err.message).slice(0, 500), backoffMin, op.operationId],
                        );
                        this.#logger?.warn(`SESHAT storage op ${op.operationId} failed (attempt ${attempts}): ${err.message}`);
                    }
                }
            } catch (err) {
                this.#logger?.warn(`SESHAT cleanup worker tick failed: ${err.message}`);
            } finally {
                this.#workerRunning = false;
            }
        };
        this.#workerTimer = setInterval(() => { void tick(); }, 60000);
        this.#workerTimer.unref?.();
    }
}
