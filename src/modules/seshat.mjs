"use strict";

/**
 * SESHAT — Secure Electronic Storage, Handling, and Access Technology.
 * API-first digital resource management: upload, download/stream, update,
 * versioned replacement, logical deletion, and (last) document requests.
 * Owns authorization, metadata lifecycle, history snapshots, and audit
 * events through NABU; THOTH (thoth.mjs) owns transport-specific storage.
 */

import crypto from 'crypto';
import fs from 'fs';
import os from 'os';
import path from 'path';
import { pipeline } from 'stream/promises';
import multer from 'multer';
import { fileTypeFromFile } from 'file-type';
import config from './config.mjs';
import {
    TRANSPORT_IDS, TRANSPORT_NAMES, classifyStorageError, createThothDriver,
    exerciseDriver, generateStagingKey, generateStorageKey, readTextObject,
    sanitizeDownloadFilename, sha256File, writeTextObject,
} from './thoth.mjs';

// ENUM_Res_History_Action ids (model seeds)
const HISTORY_ACTION = Object.freeze({
    unspecified: 0, created: 1, metadataUpdated: 2, contentReplaced: 3,
    archived: 4, restored: 5, purged: 6, contentReverted: 7,
});
// ENUM_Storage_Operation_Type / _Status ids (model seeds)
const OP_TYPE = Object.freeze({ unspecified: 0, deleteFallback: 1, deleteOrphan: 2, verify: 3, reconcile: 4 });
const OP_STATUS = Object.freeze({ unspecified: 0, pending: 1, inProgress: 2, completed: 3, failed: 4, abandoned: 5 });

// Formats that must never be served as ordinary uploads (active content /
// executables). Matched by extension and by detected MIME subtype.
const DENY_EXTENSIONS = new Set([
    'html', 'htm', 'xhtml', 'js', 'mjs', 'cjs', 'css', 'svg', 'xml',
    'exe', 'bat', 'cmd', 'com', 'scr', 'msi', 'sh', 'bash', 'php', 'jsp', 'asp', 'aspx', 'jar', 'swf',
]);

/** Creates an Error carrying an HTTP status code for handler responses. */
function httpError(status, message) {
    const err = new Error(message);
    err.statusCode = status;
    return err;
}

const RESOURCE_SELECT =
    'SELECT r.*, d.`name` AS doc_type_name, h.`name` AS hosting_type_name, '
    + 'f.`code` AS file_format_code, f.`extension` AS file_format_extension, f.`mime_string` AS mime_string, '
    + 't.`name` AS transport_name, '
    + 'u.`username` AS uploaded_by_name '
    + 'FROM `Resource` r '
    + 'JOIN `ENUM_Res_Doc_Type` d ON d.`doc_type` = r.`doc_type` '
    + 'JOIN `ENUM_Res_Hosting_Type` h ON h.`hosting_type` = r.`hosting_type` '
    + 'JOIN `File_Format` f ON f.`file_formatId` = r.`file_formatId` '
    + 'LEFT JOIN `ENUM_File_Transport_Type` t ON t.`file_transport_type` = r.`transport_used` '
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
    #thothHealth = new Map();
    #storageBlocked = false;
    #checksRunning = false;
    #pruneRunning = false;

    /** Wires routes, the upload staging area, and background workers. */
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
        void this.runThothCapabilityChecks()
            .catch((err) => this.#logger?.warn(`SESHAT startup storage checks failed: ${err.message}`));
    }

    /** Returns the NABU database handle, if wired. */
    #db() {
        try {
            return this.#ihrmis_app?.getDatabase?.(this) ?? null;
        } catch {
            return null;
        }
    }

    /** Registers all SESHAT API and resource-streaming routes. */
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

    /** Lists the caller's active role codes from User_Role. */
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

    /** Enforces the interim policy: SESHAT is SYS_ADMIN/HRMO-only. */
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

    /** Returns the session CSRF token, generating it on first use. */
    #csrfToken(req) {
        if (!req?.session) return '';
        if (!req.session.csrfToken) req.session.csrfToken = crypto.randomBytes(32).toString('hex');
        return req.session.csrfToken;
    }

    /** Validates the session CSRF token from body field or header. */
    #csrfValid(req) {
        const expected = req?.session?.csrfToken || '';
        const given = String(req?.body?._csrf || req?.headers?.['x-csrf-token'] || '');
        if (!expected || !given || expected.length !== given.length) return false;
        return crypto.timingSafeEqual(Buffer.from(expected), Buffer.from(given));
    }

    /** Sends a uniform JSON error response, logging 5xx details server-side. */
    #sendError(res, err) {
        const status = Number(err?.statusCode || 500);
        if (status >= 500) this.#logger?.error(`SESHAT error ${status}: ${err.message}`);
        return res.status(status).json({ error: status >= 500 ? 'Resource operation failed.' : err.message });
    }

    // --- storage mode/driver resolution ---

    /** Resolves the local filesystem root (explicit override or parent/share). */
    #localRoot() {
        return config.storage.localRoot || path.join(config.storage.parent, config.storage.share);
    }

    /** Resolves the remote POSIX root (parent/share). */
    #remoteRoot() {
        return `${String(config.storage.parent).replace(/\/$/, '')}/${config.storage.share}`;
    }

    /** Returns the configured driver order for the active storage mode. */
    #driverOrder() {
        if (config.storage.mode === 'local') return ['local'];
        const order = (config.storage.driverOrder || []).filter((b) => b !== 'local');
        return order.length ? order : ['smb', 'sftp', 'ssh'];
    }

    /** Builds the unified driver config object for a backend. */
    #driverConfig(backend) {
        const s = config.storage;
        switch (backend) {
            case 'local':
                return { rootDir: this.#localRoot() };
            case 'smb':
                return { host: s.host, port: s.smbPort, share: s.share, username: s.username, password: s.password, domain: s.domain };
            case 'sftp':
                return { host: s.host, port: s.sftpPort, username: s.username, password: s.password, keyPath: s.keyPath, root: s.sftpRoot || this.#remoteRoot(), hostFingerprint: s.sshHostFingerprint };
            case 'ssh':
                return { host: s.host, port: s.sshPort, username: s.username, password: s.password, keyPath: s.keyPath, root: s.sshRoot || this.#remoteRoot(), hostFingerprint: s.sshHostFingerprint };
            default:
                throw new Error(`Unknown storage backend "${backend}"`);
        }
    }

    /** Returns whether a backend has the minimum configuration to attempt. */
    #isConfigured(backend) {
        const s = config.storage;
        if (backend === 'local') return true;
        if (!s.host || !s.username) return false;
        if (backend === 'smb') return Boolean(s.share && s.password);
        return Boolean(s.keyPath || s.password);
    }

    /** Returns the display target (username plus UNC/URI path) for a backend. */
    #driverTarget(backend) {
        const cfg = this.#driverConfig(backend);
        switch (backend) {
            case 'local':
                return `target:${cfg.rootDir}`;
            case 'smb': {
                const shareName = String(cfg.share || '').replace(/^\\+/, '').replace(/\/+$/, '');
                const user = cfg.domain ? `${cfg.domain}\\${cfg.username}` : cfg.username;
                return `target:\\\\${cfg.host}\\${shareName} user:${user}`;
            }
            case 'sftp':
            case 'ssh': {
                const root = String(cfg.root || '').replace(/^\/+/, '');
                return `target:${backend}://${cfg.username}@${cfg.host}:${cfg.port}/${root}`;
            }
            default:
                return `target:${backend}`;
        }
    }

    /** Returns a cached THOTH driver instance for a backend. */
    async #driverFor(backend) {
        const key = String(backend || 'local').toLowerCase();
        if (!this.#drivers.has(key)) {
            this.#drivers.set(key, await createThothDriver(key, this.#driverConfig(key), this.#logger));
        }
        return this.#drivers.get(key);
    }

    /** Records a transport failure against a backend's health state. */
    #markFailure(backend, err) {
        const prev = this.#thothHealth.get(backend) || { failures: 0 };
        const failures = Number(prev.failures || 0) + 1;
        const state = failures >= 3 ? 'UNAVAILABLE' : 'DEGRADED';
        const retryMs = Math.min(30000 * (2 ** Math.max(0, failures - 1)), 300000);
        this.#thothHealth.set(backend, {
            state, failures, detail: err?.message || String(err),
            nextRetryAfter: Date.now() + retryMs, at: Date.now(),
        });
    }

    /** Records a backend success, clearing its failure count. */
    #markSuccess(backend) {
        this.#thothHealth.set(backend, { state: 'READY', failures: 0, detail: '', nextRetryAfter: 0, at: Date.now() });
    }

    /** Writes an object with classified fallback across the configured order. */
    async #putWithFallback(localPath, checksum) {
        const order = this.#driverOrder();
        const stagingKey = generateStagingKey();
        const finalKey = generateStorageKey();
        let lastErr = null;
        for (const backend of order) {
            if (!this.#isConfigured(backend)) continue;
            const health = this.#thothHealth.get(backend);
            if (health?.state === 'UNAVAILABLE' && health.nextRetryAfter > Date.now()) continue;
            if (health?.state === 'MISCONFIGURED') continue;
            const driver = await this.#driverFor(backend);
            let phase = 'stage';
            try {
                const staged = await driver.putStaged(localPath, stagingKey);
                phase = 'promote';
                await driver.promote(stagingKey, finalKey);
                phase = 'verify';
                if (backend !== 'local' && !(await driver.verify(finalKey, checksum))) {
                    throw httpError(503, 'Stored file failed checksum verification.');
                }
                this.#markSuccess(backend);
                return { backend, transportId: TRANSPORT_IDS[backend], driver, finalKey, size: staged.size };
            } catch (err) {
                lastErr = err;
                this.#markFailure(backend, err);
                const kind = classifyStorageError(err, phase);
                this.#logger?.warn(`SESHAT upload via ${backend} failed (${kind}, phase=${phase}): ${err.message}`);
                if (kind === 'fatal') break;
                if (kind === 'uncertain') {
                    // The write may have landed: reconcile the same immutable
                    // key through the remaining transports (same repository).
                    for (const other of order) {
                        if (other === backend || !this.#isConfigured(other)) continue;
                        try {
                            const od = await this.#driverFor(other);
                            if (await od.exists(finalKey) && await od.verify(finalKey, checksum)) {
                                const st = await od.stat(finalKey);
                                this.#markSuccess(other);
                                return { backend: other, transportId: TRANSPORT_IDS[other], driver: od, finalKey, size: st.size };
                            }
                        } catch { /* keep reconciling / falling through */ }
                    }
                }
                try { await driver.delete(stagingKey); } catch { /* best effort */ }
            }
        }
        throw httpError(503, `No healthy storage driver available (${lastErr?.message || 'not configured'}).`);
    }

    // --- capability checks (startup light / on-demand full) ---

    /**
     * Probes every configured driver (port, auth matrix, repository marker)
     * and, when full=true, exercises write/read/copy/edit/rename/delete in an
     * isolated `.thoth/health/<instance>/<run-id>/` namespace. Logs [THOTH]
     * lines (unless quiet=true, for REPL display; onLine, when given,
     * receives each line as it happens), updates cached health, and
     * returns the lines for CLI display. Never throws for driver failures.
     */
    async runThothCapabilityChecks({ full = false, quiet = false, onLine = null } = {}) {
        if (this.#checksRunning) return ['[THOTH] capability checks already running…'];
        this.#checksRunning = true;
        const lines = [];
        const say = (line, level = 'info') => {
            lines.push(line);
            if (onLine) {
                try { onLine(line); } catch { /* display only */ }
                return;
            }
            if (quiet) return;
            if (level === 'error') this.#logger?.error(line);
            else if (level === 'warn') this.#logger?.warn(line);
            else this.#logger?.info(line);
        };
        try {
            const mode = config.storage.mode || 'local';
            say(`[THOTH] mode=${mode} repository=${config.storage.repositoryId} check=${full ? 'FULL' : 'light'}`);
            const order = this.#driverOrder();
            const markerKey = '.thoth/repository.json';
            const repoIds = new Set();
            let anyUsable = false;
            for (const backend of order) {
                const label = backend.toUpperCase();
                if (!this.#isConfigured(backend)) {
                    this.#thothHealth.set(backend, { state: 'MISCONFIGURED', failures: 0, detail: 'incomplete configuration', at: Date.now() });
                    say(`[THOTH] ${label}: MISCONFIGURED (incomplete ${backend} configuration)`, 'warn');
                    continue;
                }
                const driver = await this.#driverFor(backend);
                const probe = await driver.probe({ full }).catch((e) => ({ error: e }));
                const warnings = [...(probe.warnings || [])];
                let detail = '';
                if (backend === 'sftp' || backend === 'ssh') {
                    const k = probe.auth?.key?.ok;
                    const p = probe.auth?.password?.ok;
                    if (k && p) warnings.push('key and password authentication both work — key is preferred; consider disabling password auth later');
                    else if (p && !k) warnings.push('only password authentication works — recommend configuring key authentication');
                    else if (k && !p) detail = 'key authentication';
                    else if (!k && !p) detail = 'authentication unavailable';
                }
                // Repository identity marker (read through every transport).
                let markerState = 'absent';
                if (probe.rootOk) {
                    try {
                        const raw = await readTextObject(driver, markerKey);
                        const parsed = JSON.parse(raw);
                        if (parsed?.repository_id) {
                            repoIds.add(String(parsed.repository_id));
                            markerState = String(parsed.repository_id) === config.storage.repositoryId ? 'ok' : `mismatch(${parsed.repository_id})`;
                        }
                    } catch {
                        markerState = 'absent';
                        if (full) {
                            try {
                                await writeTextObject(driver, markerKey, JSON.stringify({
                                    repository_id: config.storage.repositoryId,
                                    format_version: 1,
                                    created_by: 'SESHAT',
                                    created_on: new Date().toISOString(),
                                }, null, 2));
                                repoIds.add(config.storage.repositoryId);
                                markerState = 'initialized';
                            } catch (e) {
                                warnings.push(`could not initialize repository marker: ${e.message}`);
                            }
                        }
                    }
                }
                const ops = probe.operations;
                const opsText = ops
                    ? ` ops[create:${ops.create ? 'ok' : 'FAIL'} read:${ops.read ? 'ok' : 'FAIL'} copy:${ops.copy ? 'ok' : 'FAIL'} edit:${ops.edit ? 'ok' : 'FAIL'} rename:${ops.rename ? 'ok' : 'FAIL'} delete:${ops.delete ? 'ok' : 'FAIL'}]`
                    : ' write not tested';
                let state;
                if (probe.error || !probe.portOk || !probe.rootOk) state = 'UNAVAILABLE';
                else if (warnings.length || markerState.startsWith('mismatch')) state = 'DEGRADED';
                else state = 'READY';
                if (state === 'READY' || state === 'DEGRADED') anyUsable = true;
                this.#thothHealth.set(backend, {
                    state, failures: state === 'UNAVAILABLE' ? 3 : 0,
                    detail: detail || probe.error?.message || '',
                    nextRetryAfter: state === 'UNAVAILABLE' ? Date.now() + 30000 : 0,
                    at: Date.now(),
                });
                const bits = [
                    `port:${probe.portOk ? 'ok' : 'FAIL'}`,
                    backend === 'local' ? 'auth:n/a'
                        : backend === 'smb' ? `auth:${probe.auth?.password?.ok ? 'ok' : 'FAIL'}`
                        : `auth[key:${probe.auth?.key?.ok ? 'ok' : 'fail'} password:${probe.auth?.password?.ok ? 'ok' : 'fail'}]`,
                    `root:${probe.rootOk ? 'ok' : 'FAIL'}`,
                    `marker:${markerState}`,
                    this.#driverTarget(backend),
                ];
                say(`[THOTH] ${label}: ${state} (${bits.join(' ')}${detail ? ` ${detail}` : ''}${opsText})`,
                    state === 'UNAVAILABLE' ? 'error' : warnings.length ? 'warn' : 'info');
                for (const w of warnings) say(`[THOTH] ${label} WARNING: ${w}`, 'warn');
                if (probe.error) say(`[THOTH] ${label} error: ${probe.error.message}`, 'error');
            }
            if (repoIds.size > 1) {
                this.#storageBlocked = true;
                say(`[THOTH] Storage: UNAVAILABLE - repository identity mismatch (${[...repoIds].join(', ')})`, 'error');
            } else if (!anyUsable) {
                say('[THOTH] Storage: UNAVAILABLE - uploads disabled (no healthy driver)', 'error');
            } else {
                say(`[THOTH] Storage: READY (order: ${order.join(' -> ')})`);
            }
            // Mode-mismatch detection against already-stored resources.
            try {
                const db = this.#db();
                if (db) {
                    const [rows] = await db.query(
                        'SELECT DISTINCT `transport_used` AS t FROM `Resource` WHERE `deleted_on` IS NULL AND `transport_used` IS NOT NULL',
                    );
                    const present = (rows || []).map((r) => Number(r.t));
                    const localMode = mode === 'local';
                    const mismatch = present.filter((t) => (localMode ? t !== 1 : t === 1));
                    if (mismatch.length) {
                        this.#storageBlocked = true;
                        say(`[THOTH] WARNING: existing resources use transport(s) [${mismatch.join(', ')}] incompatible with mode=${mode}; migrate files preserving relative structure before writing`, 'warn');
                    }
                }
            } catch (err) {
                say(`[THOTH] storage mode check skipped (database unavailable: ${err.message})`, 'warn');
            }
        } finally {
            this.#checksRunning = false;
        }
        return lines;
    }

    /**
     * Manually sweeps empty shard directories via the first healthy
     * transport whose repository marker matches the configured
     * repository. SYS_ADMIN-only by design: the REPL is the current
     * caller, and a future admin API/UI can call this same method.
     * Returns display lines (streamed via onLine when given).
     */
    async runStoragePrune({ dryRun = false, quiet = false, onLine = null } = {}) {
        if (this.#pruneRunning) return ['[THOTH] storage prune already running…'];
        this.#pruneRunning = true;
        const lines = [];
        const say = (line, level = 'info') => {
            lines.push(line);
            if (onLine) {
                try { onLine(line); } catch { /* display only */ }
                return;
            }
            if (quiet) return;
            if (level === 'error') this.#logger?.error(line);
            else if (level === 'warn') this.#logger?.warn(line);
            else this.#logger?.info(line);
        };
        try {
            say(`[THOTH] prune mode=${config.storage.mode} repository=${config.storage.repositoryId} dryRun=${dryRun}`);
            if (this.#storageBlocked) {
                say('[THOTH] prune refused: storage blocked by a mode/identity mismatch', 'error');
                return lines;
            }
            const markerKey = '.thoth/repository.json';
            for (const backend of this.#driverOrder()) {
                const label = backend.toUpperCase();
                if (!this.#isConfigured(backend)) {
                    say(`[THOTH] ${label}: prune skipped (misconfigured)`, 'warn');
                    continue;
                }
                let driver;
                try {
                    driver = await this.#driverFor(backend);
                } catch (err) {
                    say(`[THOTH] ${label}: prune skipped (${err.message})`, 'warn');
                    continue;
                }
                let markerId = null;
                try {
                    markerId = JSON.parse(await readTextObject(driver, markerKey, 4096))?.repository_id ?? null;
                } catch {
                    markerId = null;
                }
                if (!markerId) {
                    say(`[THOTH] ${label}: prune refused (no readable repository marker; run filehost-check-full first)`, 'warn');
                    continue;
                }
                if (String(markerId) !== String(config.storage.repositoryId)) {
                    say(`[THOTH] ${label}: prune refused (repository marker mismatch: ${markerId})`, 'error');
                    continue;
                }
                try {
                    const result = await driver.pruneEmptyDirs({ dryRun });
                    const removed = result?.removed || [];
                    const preview = removed.length
                        ? ` (${removed.slice(0, 20).join(', ')}${removed.length > 20 ? ', …' : ''})`
                        : '';
                    say(`[THOTH] ${label}: prune ${dryRun ? 'dry-run ' : ''}complete (${this.#driverTarget(backend)}) scanned=${result?.scannedDirs ?? 0} removed=${removed.length}${preview}`);
                    return lines;
                } catch (err) {
                    say(`[THOTH] ${label}: prune failed (${err.message})`, 'error');
                }
            }
            say('[THOTH] prune: no healthy transport with a matching repository marker', 'error');
            return lines;
        } finally {
            this.#pruneRunning = false;
        }
    }

    // --- validation helpers ---

    /** Checks a row exists in a lookup table for the given key value. */
    async #enumExists(db, table, column, value) {
        const [rows] = await db.query(`SELECT 1 FROM \`${table}\` WHERE \`${column}\` = ? LIMIT 1`, [value]);
        return !!rows?.length;
    }

    /** Validates a Web-resource URL (https, no embedded credentials, allowlist). */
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

    /** Validates an uploaded temp file (deny-list, magic bytes, File_Format). */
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

    /** Runs the multer single-file parser as a promise. */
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

    /** Removes the multer temp file, ignoring failures. */
    #cleanupTempFile(file) {
        if (file?.path) fs.promises.rm(file.path, { force: true }).catch(() => {});
    }

    /** Blocks write operations while a storage mode/identity mismatch is latched. */
    #assertStorageUsable() {
        if (this.#storageBlocked) {
            throw httpError(503, 'Storage is temporarily unavailable due to a configuration mismatch. Please contact the administrator.');
        }
    }

    // --- history snapshots ---

    /** Returns the current revision/content-revision counters for a resource. */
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

    /** Inserts the post-change metadata snapshot for a history action. */
    async #insertHistory(conn, resource, action, changedBy, { revision, contentRevision, fallbackPath = null, fallbackRetainedOn = null, remarks = null }) {
        await conn.query(
            'INSERT INTO `Resource_History` (`resourceId`, `revision_number`, `content_revision`, '
            + '`resource_history_action`, `title`, `description`, `file_path`, `web_url`, `file_size`, '
            + '`checksum_sha256`, `transport_used`, `doc_type`, `issuing_authority`, `issuance_code`, '
            + '`date_issued`, `hosting_type`, `file_formatId`, `fallback_path`, `fallback_retained_on`, '
            + '`changed_by`, `remarks`) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
            [
                resource.resourceId, revision, contentRevision, action,
                resource.title, resource.description ?? null, resource.file_path ?? null,
                resource.web_url ?? null, resource.file_size ?? null, resource.checksum_sha256 ?? null,
                resource.transport_used ?? null, resource.doc_type, resource.issuing_authority ?? null,
                resource.issuance_code ?? null, resource.date_issued ?? null, resource.hosting_type,
                resource.file_formatId, fallbackPath, fallbackRetainedOn, changedBy, remarks,
            ],
        );
    }

    /** Strips internal storage locators from an API resource representation. */
    #publicResource(row) {
        if (!row) return null;
        const { file_path: _fp, deleted_by: _db, ...rest } = row;
        return rest;
    }

    /** Fetches one resource with resolved lookup names, or null. */
    async #fetchResource(db, resourceId) {
        const [rows] = await db.query(`${RESOURCE_SELECT} WHERE r.\`resourceId\` = ? LIMIT 1`, [resourceId]);
        return rows?.length ? rows[0] : null;
    }

    // --- handlers ---

    /** Returns lookup metadata (doc types, hosting types, formats, backend). */
    async #handleMeta(req, res) {
        if (!await this.#requireAccess(req, res)) return;
        const db = this.#db();
        if (!db) return this.#sendError(res, httpError(503, 'Database is not available.'));
        try {
            const [docTypes] = await db.query('SELECT `doc_type`, `name` FROM `ENUM_Res_Doc_Type` ORDER BY `doc_type`');
            const [hostingTypes] = await db.query('SELECT `hosting_type`, `name` FROM `ENUM_Res_Hosting_Type` ORDER BY `hosting_type`');
            const [formats] = await db.query('SELECT `file_formatId`, `code`, `name`, `extension`, `mime_string` FROM `File_Format` ORDER BY `file_formatId`');
            return res.json({ docTypes, hostingTypes, formats, backend: this.#driverOrder()[0] || this.#defaultBackendName() });
        } catch (err) {
            return this.#sendError(res, err);
        }
    }

    /** Returns the configured write-backend name (or local in local mode). */
    #defaultBackendName() {
        return config.storage.mode === 'local' ? 'local' : (this.#driverOrder()[0] || 'local');
    }

    /** Lists resources with doc_type/hosting/search filters (deleted excluded). */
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

    /** Returns one resource's public metadata (404 when deleted/missing). */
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

    /** Creates a resource from an upload (file hosting) or metadata (Web). */
    async #handleCreate(req, res) {
        if (!await this.#requireAccess(req, res)) return;
        const isMultipart = String(req.headers['content-type'] || '').includes('multipart/form-data');
        let file = null;
        try {
            this.#assertStorageUsable();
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
            let transportUsed = null;
            let formatId = Number(body.file_formatId ?? 0);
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
                const stored = await this.#putWithFallback(file.path, checksum);
                filePath = stored.finalKey;
                fileSize = stored.size;
                transportUsed = stored.transportId;
                var storedDriver = stored.driver;
                var storedBackend = stored.backend;
            }
            const conn = await db.getConnection();
            let resourceId;
            try {
                await conn.beginTransaction();
                const [ins] = await conn.query(
                    'INSERT INTO `Resource` (`title`, `description`, `file_path`, `web_url`, `file_size`, '
                    + '`doc_type`, `issuing_authority`, `issuance_code`, `date_issued`, `hosting_type`, '
                    + '`file_formatId`, `checksum_sha256`, `transport_used`, `uploaded_by`, `updated_by`) '
                    + 'VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)',
                    [
                        title, body.description || null, filePath, webUrl, fileSize, docType,
                        body.issuing_authority || null, body.issuance_code || null,
                        body.date_issued || null, hostingType, formatId, checksum, transportUsed,
                        userId, userId,
                    ],
                );
                resourceId = ins.insertId;
                await conn.query('UPDATE `Resource` SET `updated_on` = NOW() WHERE `resourceId` = ?', [resourceId]);
                await this.#insertHistory(conn, {
                    resourceId, title, description: body.description || null, file_path: filePath,
                    web_url: webUrl, file_size: fileSize, checksum_sha256: checksum,
                    transport_used: transportUsed, doc_type: docType,
                    issuing_authority: body.issuing_authority || null,
                    issuance_code: body.issuance_code || null,
                    date_issued: body.date_issued || null, hosting_type: hostingType,
                    file_formatId: formatId,
                }, HISTORY_ACTION.created, userId, { revision: 1, contentRevision: 1 });
                await conn.commit();
            } catch (err) {
                await conn.rollback().catch(() => {});
                if (filePath && typeof storedDriver !== 'undefined' && storedDriver) {
                    await storedDriver.delete(filePath).catch(() => {});
                }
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

    /** Updates resource metadata only (revision-checked, snapshotted). */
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

    /** Replaces stored content (new immutable object; previous becomes fallback). */
    async #handleReplaceContent(req, res) {
        if (!await this.#requireAccess(req, res)) return;
        let file = null;
        try {
            this.#assertStorageUsable();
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
            const stored = await this.#putWithFallback(file.path, checksum);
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
                await conn.query(
                    'UPDATE `Resource` SET `file_path` = ?, `file_size` = ?, `checksum_sha256` = ?, '
                    + '`transport_used` = ?, `file_formatId` = ?, `updated_on` = NOW(), `updated_by` = ? '
                    + 'WHERE `resourceId` = ?',
                    [stored.finalKey, stored.size, checksum, stored.transportId, validated.format.file_formatId, userId, resourceId],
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
                const [fallbacks] = await conn.query(
                    'SELECT `resource_historyId`, `fallback_path`, `transport_used` FROM `Resource_History` '
                    + 'WHERE `resourceId` = ? AND `fallback_path` IS NOT NULL AND `fallback_discarded_on` IS NULL '
                    + 'ORDER BY `resource_historyId` ASC',
                    [resourceId],
                );
                const discardable = (fallbacks || []).slice(0, -1);
                for (const fb of discardable) {
                    await conn.query(
                        'INSERT INTO `Resource_Storage_Operation` (`resourceId`, `transport_used`, `storage_key`, '
                        + '`operation_type`, `status`) VALUES (?, ?, ?, ?, ?)',
                        [resourceId, fb.transport_used ?? null, fb.fallback_path,
                            OP_TYPE.deleteFallback, OP_STATUS.pending],
                    );
                }
                await conn.commit();
            } catch (err) {
                await conn.rollback().catch(() => {});
                await stored.driver.delete(stored.finalKey).catch(() => {});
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

    /** Logically deletes a resource (bytes retained until authorized purge). */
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

    /** Streams a resource (or redirects Web resources after validation). */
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
            const backend = TRANSPORT_NAMES[Number(row.transport_used)] || this.#defaultBackendName();
            const driver = await this.#driverFor(backend);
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
            // pipeline destroys the storage stream when the response
            // finishes or closes early (bare pipe() would leak SMB handles).
            try {
                await pipeline(stream, res);
            } catch (err) {
                this.#logger?.error(`SESHAT download stream failed (resource=${resourceId}): ${err.message}`);
                if (!res.headersSent) res.status(502).end();
                else res.destroy();
            }
            return undefined;
        } catch (err) {
            if (res.headersSent) return;
            return this.#sendError(res, err);
        }
    }

    // --- cleanup worker ---

    /** Starts the periodic storage-operation cleanup worker. */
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
                        const backend = TRANSPORT_NAMES[Number(op.transport_used)] || this.#defaultBackendName();
                        const driver = await this.#driverFor(backend);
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
