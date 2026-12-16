"use strict";

/**
 * THOTH — Transfer and Handling Operations through Transport Handlers.
 * Mountless storage drivers (local / SMB / SFTP / SSH-SCP-style) behind one
 * interface, plus capability probing, failure classification, and shared
 * helpers used by SESHAT. Drivers address objects by server-generated
 * immutable keys; the database reference is the publication boundary.
 */

import crypto from 'crypto';
import fs from 'fs';
import net from 'net';
import os from 'os';
import path from 'path';
import { Readable } from 'stream';
import { pipeline } from 'stream/promises';

// ---------------------------------------------------------------------------
// Key + hash helpers
// ---------------------------------------------------------------------------

/** Generates a sharded immutable storage key for a new stored object. */
export function generateStorageKey() {
    const h = crypto.randomBytes(32).toString('hex');
    return `${h.slice(0, 2)}/${h.slice(2, 4)}/${h}.bin`;
}

/** Generates a staging key for an in-flight upload on any backend. */
export function generateStagingKey() {
    return `staging/${crypto.randomBytes(24).toString('hex')}.tmp`;
}

/** Returns whether a relative path matches the two-level shard layout (aa[/bb]). */
function isShardRel(rel) {
    return /^[0-9a-f]{2}(\/[0-9a-f]{2})?$/.test(String(rel || ''));
}

/** Computes the SHA-256 hex digest of a local file by streaming it. */
export async function sha256File(localPath) {
    const hash = crypto.createHash('sha256');
    await pipeline(fs.createReadStream(localPath), hash);
    return hash.digest('hex');
}

/** Computes the SHA-256 hex digest of a byte stream. */
async function sha256Stream(stream) {
    const hash = crypto.createHash('sha256');
    await pipeline(stream, hash);
    return hash.digest('hex');
}

/** Produces a safe download filename from a resource title and extension. */
export function sanitizeDownloadFilename(title, extension) {
    const base = String(title || 'resource')
        .replace(/[\\/:*?"<>|\u0000-\u001f]/g, ' ')
        .replace(/\s+/g, ' ')
        .trim()
        .slice(0, 120) || 'resource';
    const ext = String(extension || '').replace(/^\./, '').replace(/[^A-Za-z0-9]/g, '');
    return ext ? `${base}.${ext}` : base;
}

/** TCP-connects to host:port with a timeout; resolves true/false, never throws. */
export function tcpProbe(host, port, timeoutMs = 3000) {
    return new Promise((resolve) => {
        const socket = net.connect({ host, port });
        const done = (ok) => {
            socket.destroy();
            resolve(ok);
        };
        socket.setTimeout(timeoutMs);
        socket.once('connect', () => done(true));
        socket.once('timeout', () => done(false));
        socket.once('error', () => done(false));
    });
}

/**
 * Classifies a storage failure for fallback decisions.
 * phase: 'connect' | 'stage' | 'promote' | 'verify'
 * Returns 'safe' (nothing committed; another driver may be tried),
 * 'uncertain' (the operation may have landed; reconcile first), or
 * 'fatal' (never fall through automatically).
 */
export function classifyStorageError(err, phase = 'stage') {
    const msg = String(err?.message || err || '');
    if (/host.?key|fingerprint/i.test(msg)) return 'fatal';
    if (/checksum/i.test(msg)) return 'fatal';
    if (/ENOSPC|no space|disk full|quota|read.only|EROFS/i.test(msg)) return 'fatal';
    const connectionish = /ECONNREFUSED|ENOTFOUND|EAI_AGAIN|ETIMEDOUT|connect/i.test(msg);
    const authish = /authentication|permission denied|publickey|password/i.test(msg);
    const resetish = /ECONNRESET|EPIPE|socket hang up|connection reset|timed out|timeout/i.test(msg);
    if (phase === 'connect') {
        return 'safe';
    }
    if (phase === 'stage') {
        if (connectionish || authish) return 'safe';
        return 'uncertain';
    }
    // promote / verify: completion is ambiguous on transport errors.
    return 'uncertain';
}

/** Normalizes an expected SSH host-key fingerprint for comparison. */
function normalizeFingerprint(expected) {
    const raw = String(expected || '').trim();
    if (!raw) return '';
    return raw.startsWith('SHA256:') ? raw : `SHA256:${raw}`;
}

/** Builds an ssh2 hostVerifier enforcing the pinned fingerprint, if configured. */
function makeHostVerifier(expectedFingerprint) {
    const expected = normalizeFingerprint(expectedFingerprint);
    if (!expected) return undefined;
    return (key, callback) => {
        const actual = `SHA256:${crypto.createHash('sha256').update(key).digest('base64')}`;
        callback(actual === expected);
    };
}

/** Shell-quotes a value for safe interpolation into a remote exec command. */
function shellQuote(s) {
    return `'${String(s).replace(/'/g, `'\\''`)}'`;
}

/** Rejects if a promise does not settle within timeoutMs. */
function withTimeout(promise, timeoutMs = 15000) {
    return new Promise((resolve, reject) => {
        let settled = false;
        const timer = setTimeout(() => {
            if (settled) return;
            settled = true;
            reject(new Error(`SMB operation timed out after ${timeoutMs}ms`));
        }, timeoutMs);
        Promise.resolve(promise).then(
            (value) => {
                if (settled) return;
                settled = true;
                clearTimeout(timer);
                resolve(value);
            },
            (err) => {
                if (settled) return;
                settled = true;
                clearTimeout(timer);
                reject(err);
            },
        );
    });
}

/** Streams a small text object from a driver into a string (bounded). */
export async function readTextObject(driver, key, maxBytes = 65536) {
    const stream = await driver.openReadStream(key);
    const chunks = [];
    let total = 0;
    for await (const chunk of stream) {
        total += chunk.length;
        if (total > maxBytes) throw new Error(`object ${key} exceeds ${maxBytes} bytes`);
        chunks.push(chunk);
    }
    return Buffer.concat(chunks).toString('utf8');
}

/** Writes a small text object to a predetermined key via a local temp file. */
export async function writeTextObject(driver, key, text) {
    const tmp = path.join(os.tmpdir(), `thoth-${crypto.randomBytes(12).toString('hex')}.tmp`);
    await fs.promises.writeFile(tmp, text, 'utf8');
    try {
        const staged = await driver.putStaged(tmp, `staging/${crypto.randomBytes(24).toString('hex')}.tmp`);
        return driver.promote(staged.stagingKey, key);
    } finally {
        await fs.promises.rm(tmp, { force: true }).catch(() => {});
    }
}

/**
 * Exercises a driver end-to-end (create/stage, promote/rename, stat, read
 * + checksum, copy, edit-as-replace, delete) using its own generated keys.
 * Returns per-operation booleans; best-effort cleanup of its own keys only.
 */
export async function exerciseDriver(driver, backend) {
    const ops = { create: false, move: false, read: false, copy: false, edit: false, rename: false, delete: false };
    const runDir = `.thoth/health/${crypto.randomBytes(8).toString('hex')}`;
    const keys = [];
    const tmpFiles = [];
    const mkTmp = async (content) => {
        const p = path.join(os.tmpdir(), `thoth-probe-${crypto.randomBytes(12).toString('hex')}.tmp`);
        await fs.promises.writeFile(p, content);
        tmpFiles.push(p);
        return p;
    };
    try {
        const src1 = await mkTmp(crypto.randomBytes(64));
        const expected = await sha256File(src1);
        const staged = await driver.putStaged(src1, `${runDir}/probe.tmp`);
        keys.push(`${runDir}/probe.tmp`);
        ops.create = true;
        const key1 = await driver.promote(staged.stagingKey, `${runDir}/current.bin`);
        keys.push(key1);
        ops.move = true;
        await driver.renameKey(key1, `${runDir}/renamed.bin`).catch(() => null);
        const renamed = `${runDir}/renamed.bin`;
        if (await driver.exists(renamed)) { ops.rename = true; keys.push(renamed); }
        const readKey = ops.rename ? renamed : key1;
        const got = await sha256Stream(await driver.openReadStream(readKey));
        ops.read = got === expected;
        const copyTmp = await mkTmp(Buffer.alloc(0));
        await pipeline(await driver.openReadStream(readKey), fs.createWriteStream(copyTmp));
        const copyStaged = await driver.putStaged(copyTmp, `${runDir}/copy-stage.tmp`);
        keys.push(`${runDir}/copy-stage.tmp`);
        const copyKey = await driver.promote(copyStaged.stagingKey, `${runDir}/copy.bin`);
        keys.push(copyKey);
        ops.copy = await driver.verify(copyKey, expected);
        const src2 = await mkTmp(crypto.randomBytes(32));
        const staged2 = await driver.putStaged(src2, `${runDir}/edit-stage.tmp`);
        keys.push(`${runDir}/edit-stage.tmp`);
        const editKey = await driver.promote(staged2.stagingKey, `${runDir}/edited.bin`);
        keys.push(editKey);
        ops.edit = await driver.verify(editKey, await sha256File(src2));
    } finally {
        for (const k of keys) {
            try { await driver.delete(k); } catch { /* best effort */ }
        }
        for (const t of tmpFiles) await fs.promises.rm(t, { force: true }).catch(() => {});
    }
    ops.delete = true;
    for (const k of keys) {
        if (await driver.exists(k).catch(() => true)) { ops.delete = false; break; }
    }
    return ops;
}

// ---------------------------------------------------------------------------
// Local filesystem driver
// ---------------------------------------------------------------------------

/** Stores objects on the local filesystem under a root directory. */
export class Thoth_LocalDriver {
    backend = 'local';
    capabilities = { atomicPromotion: true, remoteChecksum: false, rangeReads: true, reliableLocking: true, streamingUpload: true, streamingDownload: true, serverSideCopy: false };

    /** Binds the driver to a local root directory. */
    constructor(rootDir) {
        this.root = path.resolve(rootDir);
    }

    /** Resolves a storage key inside the root, rejecting traversal. */
    #resolve(key) {
        const resolved = path.resolve(this.root, String(key));
        if (resolved !== this.root && !resolved.startsWith(this.root + path.sep)) {
            throw new Error(`storage key escapes root: ${key}`);
        }
        return resolved;
    }

    /** Copies a local temp file into staging under the given key. */
    async putStaged(localPath, stagingKey = generateStagingKey()) {
        const dest = this.#resolve(stagingKey);
        await fs.promises.mkdir(path.dirname(dest), { recursive: true });
        await fs.promises.copyFile(localPath, dest);
        const st = await fs.promises.stat(dest);
        return { stagingKey, size: st.size };
    }

    /** Atomically renames a staged object to its (or a given) permanent key. */
    async promote(stagingKey, finalKey = generateStorageKey()) {
        const dest = this.#resolve(finalKey);
        await fs.promises.mkdir(path.dirname(dest), { recursive: true });
        await fs.promises.rename(this.#resolve(stagingKey), dest);
        return finalKey;
    }

    /** Opens a read stream for an object, optionally ranged. */
    openReadStream(key, { start, end } = {}) {
        return fs.createReadStream(this.#resolve(key), { start, end });
    }

    /** Deletes an object if present; missing keys are not an error. */
    async delete(key) {
        await fs.promises.rm(this.#resolve(key), { force: true });
        await this.#pruneParents(key);
    }

    /** Best-effort removal of empty parent directories after a delete. */
    async #pruneParents(key) {
        let dir = path.posix.dirname(String(key).replace(/\\/g, '/'));
        while (dir && dir !== '.') {
            try {
                await fs.promises.rmdir(this.#resolve(dir));
            } catch {
                break;
            }
            dir = path.posix.dirname(dir);
        }
    }

    /** Sweeps empty two-level shard directories under the root (manual pruning). */
    async pruneEmptyDirs({ dryRun = false } = {}) {
        const removed = [];
        let scannedDirs = 0;
        const visit = async (rel) => {
            const abs = rel ? this.#resolve(rel) : this.root;
            let entries;
            try {
                entries = await fs.promises.readdir(abs, { withFileTypes: true });
            } catch {
                return false;
            }
            let effectivelyEmpty = true;
            for (const entry of entries) {
                if (!entry.isDirectory()) {
                    effectivelyEmpty = false;
                    continue;
                }
                const childRel = rel ? `${rel}/${entry.name}` : entry.name;
                if (!isShardRel(childRel) || !await visit(childRel)) effectivelyEmpty = false;
            }
            if (rel && isShardRel(rel)) {
                scannedDirs += 1;
                if (effectivelyEmpty) {
                    if (!dryRun) {
                        try { await fs.promises.rmdir(abs); } catch { return false; }
                    }
                    removed.push(rel);
                    return true;
                }
                return false;
            }
            return effectivelyEmpty;
        };
        await visit('');
        return { scannedDirs, removed, dryRun };
    }

    /** Reports whether an object exists. */
    async exists(key) {
        try {
            await fs.promises.access(this.#resolve(key));
            return true;
        } catch {
            return false;
        }
    }

    /** Returns object metadata (size). */
    async stat(key) {
        const st = await fs.promises.stat(this.#resolve(key));
        return { size: st.size };
    }

    /** Renames/moves an object to a new key. */
    async renameKey(oldKey, newKey) {
        const dest = this.#resolve(newKey);
        await fs.promises.mkdir(path.dirname(dest), { recursive: true });
        await fs.promises.rename(this.#resolve(oldKey), dest);
        return newKey;
    }

    /** Verifies an object's SHA-256 against the expected digest. */
    async verify(key, expectedSha256) {
        if (!expectedSha256) return true;
        return (await sha256File(this.#resolve(key))) === String(expectedSha256).toLowerCase();
    }

    /** Checks the storage root exists and is readable/writable. */
    async healthCheck() {
        await fs.promises.mkdir(this.root, { recursive: true });
        await fs.promises.access(this.root, fs.constants.R_OK | fs.constants.W_OK);
    }

    /** Capability probe: local drivers skip port/auth entirely. */
    async probe({ full = false } = {}) {
        const result = { portOk: true, auth: { key: { attempted: false, ok: true }, password: { attempted: false, ok: true } }, rootOk: false, operations: null, warnings: [], error: null };
        try {
            await this.healthCheck();
            result.rootOk = true;
            if (full) result.operations = await exerciseDriver(this, 'local');
        } catch (err) {
            result.error = err;
        }
        return result;
    }
}

// ---------------------------------------------------------------------------
// SFTP driver (ssh2-sftp-client for ops; raw ssh2 for auth probes)
// ---------------------------------------------------------------------------

/** Stores objects over SFTP (ssh2-sftp-client; raw ssh2 for auth probes). */
export class Thoth_SftpDriver {
    backend = 'sftp';
    capabilities = { atomicPromotion: false, remoteChecksum: false, rangeReads: true, reliableLocking: false, streamingUpload: true, streamingDownload: true, serverSideCopy: false };

    /** Binds the driver to a remote SFTP root with unified credentials. */
    constructor(cfg) {
        this.cfg = cfg; // { host, port, username, password, keyPath, root, hostFingerprint }
        this.client = null;
    }

    /** Builds ssh2 connect options for a single auth mode ('key'|'password'|'preferred'). */
    #connectOpts(authMode = 'preferred') {
        const opts = {
            host: this.cfg.host,
            port: Number(this.cfg.port) || 22,
            username: this.cfg.username,
            readyTimeout: 15000,
            agent: false,
            tryKeyboard: false,
        };
        const verifier = makeHostVerifier(this.cfg.hostFingerprint);
        if (verifier) opts.hostVerifier = verifier;
        if (authMode === 'key') {
            opts.privateKey = fs.readFileSync(this.cfg.keyPath);
        } else if (authMode === 'password') {
            opts.password = this.cfg.password;
        } else {
            if (this.cfg.keyPath) opts.privateKey = fs.readFileSync(this.cfg.keyPath);
            if (this.cfg.password) opts.password = this.cfg.password;
        }
        return opts;
    }

    /** Connects (cached) the SFTP client using the preferred auth method. */
    async #connect() {
        if (this.client) return this.client;
        const { default: SFTPClient } = await import('ssh2-sftp-client');
        const client = new SFTPClient();
        await client.connect(this.#connectOpts('preferred'));
        this.client = client;
        return client;
    }

    /** Joins the remote root and a storage key into an absolute remote path. */
    #remote(key) {
        const root = String(this.cfg.root || '').replace(/\/$/, '');
        return `${root}/${key}`;
    }

    /** Disconnects the cached client, ignoring errors. */
    async #disconnectQuiet() {
        try { await this.client?.end(); } catch { /* ignore */ }
        this.client = null;
    }

    /** Uploads a local temp file to staging on the SFTP server. */
    async putStaged(localPath, stagingKey = generateStagingKey()) {
        const client = await this.#connect();
        const remote = this.#remote(stagingKey);
        await client.mkdir(path.posix.dirname(remote), true);
        await client.put(localPath, remote);
        const st = await client.stat(remote);
        return { stagingKey, size: st.size };
    }

    /** Renames a staged object to its (or a given) permanent key. */
    async promote(stagingKey, finalKey = generateStorageKey()) {
        const client = await this.#connect();
        const remote = this.#remote(finalKey);
        await client.mkdir(path.posix.dirname(remote), true);
        await client.rename(this.#remote(stagingKey), remote);
        return finalKey;
    }

    /** Opens a read stream for an object, optionally ranged. */
    async openReadStream(key, { start, end } = {}) {
        const client = await this.#connect();
        // Do not disconnect the shared client on stream close/error: the
        // session is cached for reuse, and ending it makes the next
        // operation fail with "No response from server" (exerciseDriver
        // reads mid-sequence). Callers must consume/destroy streams.
        return client.createReadStream(this.#remote(key), { start, end });
    }

    /** Deletes an object if present; missing keys are not an error. */
    async delete(key) {
        const client = await this.#connect();
        if (await client.exists(this.#remote(key))) await client.delete(this.#remote(key));
        await this.#pruneParents(key);
    }

    /** Best-effort removal of empty parent directories after a delete. */
    async #pruneParents(key) {
        const client = await this.#connect().catch(() => null);
        if (!client) return;
        const parts = String(key).replace(/^\/+/, '').split('/').slice(0, -1);
        while (parts.length) {
            try {
                await client.rmdir(this.#remote(parts.join('/')));
            } catch {
                break;
            }
            parts.pop();
        }
    }

    /** Sweeps empty two-level shard directories under the root (manual pruning). */
    async pruneEmptyDirs({ dryRun = false } = {}) {
        const removed = [];
        let scannedDirs = 0;
        const client = await this.#connect();
        const visit = async (rel) => {
            let entries;
            try {
                entries = await client.list(rel ? this.#remote(rel) : String(this.cfg.root || '/'));
            } catch {
                return false;
            }
            let effectivelyEmpty = true;
            for (const entry of entries || []) {
                if (entry.type !== 'd') {
                    effectivelyEmpty = false;
                    continue;
                }
                const childRel = rel ? `${rel}/${entry.name}` : entry.name;
                if (!isShardRel(childRel) || !await visit(childRel)) effectivelyEmpty = false;
            }
            if (rel && isShardRel(rel)) {
                scannedDirs += 1;
                if (effectivelyEmpty) {
                    if (!dryRun) {
                        try { await client.rmdir(this.#remote(rel)); } catch { return false; }
                    }
                    removed.push(rel);
                    return true;
                }
                return false;
            }
            return effectivelyEmpty;
        };
        await visit('');
        return { scannedDirs, removed, dryRun };
    }

    /** Reports whether an object exists. */
    async exists(key) {
        const client = await this.#connect();
        return !!(await client.exists(this.#remote(key)));
    }

    /** Returns object metadata (size). */
    async stat(key) {
        const client = await this.#connect();
        const st = await client.stat(this.#remote(key));
        return { size: st.size };
    }

    /** Renames/moves an object to a new key. */
    async renameKey(oldKey, newKey) {
        const client = await this.#connect();
        const remote = this.#remote(newKey);
        await client.mkdir(path.posix.dirname(remote), true);
        await client.rename(this.#remote(oldKey), remote);
        return newKey;
    }

    /** Verifies an object's SHA-256 by reading it back over SFTP. */
    async verify(key, expectedSha256) {
        if (!expectedSha256) return true;
        const stream = await this.openReadStream(key);
        return (await sha256Stream(stream)) === String(expectedSha256).toLowerCase();
    }

    /** Checks the remote root is stat-able over an authenticated SFTP session. */
    async healthCheck() {
        const client = await this.#connect();
        await client.stat(String(this.cfg.root || '/'));
    }

    /** Attempts one raw-SSH auth mode and reports success/failure reason. */
    async #authAttempt(authMode) {
        const { Client } = await import('ssh2');
        const conn = new Client();
        try {
            await new Promise((resolve, reject) => {
                conn.on('ready', resolve);
                conn.on('error', reject);
                conn.connect(this.#connectOpts(authMode));
            });
            await new Promise((resolve, reject) => {
                conn.sftp((err, sftp) => {
                    if (err) return reject(err);
                    sftp.stat(String(this.cfg.root || '/'), (e2) => (e2 ? reject(e2) : resolve()));
                });
            });
            return { attempted: true, ok: true, error: null };
        } catch (err) {
            return { attempted: true, ok: false, error: err };
        } finally {
            conn.end();
        }
    }

    /** Capability probe: port, separate key/password auth, root, optional full exercise. */
    async probe({ full = false } = {}) {
        const result = {
            portOk: await tcpProbe(this.cfg.host, Number(this.cfg.port) || 22),
            auth: {
                key: this.cfg.keyPath ? await this.#authAttempt('key') : { attempted: false, ok: false, error: new Error('no key configured') },
                password: this.cfg.password ? await this.#authAttempt('password') : { attempted: false, ok: false, error: new Error('no password configured') },
            },
            rootOk: false, operations: null, warnings: [], error: null,
        };
        const preferredOk = result.auth.key.ok || result.auth.password.ok;
        if (result.portOk && preferredOk) {
            try {
                await this.healthCheck();
                result.rootOk = true;
            } catch (err) {
                result.error = err;
            }
        }
        if (result.rootOk && full) {
            result.operations = await exerciseDriver(this, 'sftp').catch((e) => { result.error = result.error || e; return null; });
        }
        return result;
    }
}

// ---------------------------------------------------------------------------
// SMB driver (@openinc/smb-client over libsmbclient)
// ---------------------------------------------------------------------------

/** Stores objects over SMB via libsmbclient (no OS mount, SMB2/3 + NTLMv2). */
export class Thoth_SmbDriver {
    backend = 'smb';
    capabilities = { atomicPromotion: false, remoteChecksum: false, rangeReads: false, reliableLocking: false, streamingUpload: true, streamingDownload: true, serverSideCopy: true };

    /** Binds the driver to an SMB host/share with unified credentials. */
    constructor(cfg) {
        this.cfg = cfg; // { host, port, share, username, password, domain }
        this.client = null;
    }

    /** Connects (cached) the libsmbclient-backed SMB client. */
    async #connect() {
        if (this.client) return this.client;
        const mod = await import('@openinc/smb-client');
        const SMB = mod.SMB || mod.default;
        const shareName = String(this.cfg.share || '').replace(/^\\+/, '').replace(/\/+$/, '');
        this.client = new SMB({
            host: this.cfg.host,
            port: Number(this.cfg.port) || 445,
            share: shareName,
            username: this.cfg.username,
            password: this.cfg.password,
            domain: this.cfg.domain || '',
        });
        return this.client;
    }

    /** Drops the cached client so the next operation reconnects from scratch. */
    #invalidateClient() {
        try {
            const result = this.client?.disconnect?.();
            if (result && typeof result.catch === 'function') result.catch(() => {});
        } catch { /* ignore */ }
        this.client = null;
    }

    /** Runs an SMB operation, invalidating the cached client on any failure. */
    async #call(makeOperation) {
        try {
            return await withTimeout(makeOperation());
        } catch (err) {
            this.#invalidateClient();
            throw err;
        }
    }

    /** Normalizes a storage key to a share-relative SMB path. */
    #remote(key) {
        return String(key).replace(/^\/+/, '');
    }

    /** Creates parent directories for a remote key (best-effort recursive). */
    async #ensureDir(client, remoteKey) {
        const dir = String(remoteKey).split('/').slice(0, -1).join('/');
        if (!dir) return;
        try {
            await client.mkdir(dir);
        } catch { /* already exists; the operation itself will surface real errors */ }
    }

    /** Streams a local temp file to staging inside the share. */
    async putStaged(localPath, stagingKey = generateStagingKey()) {
        const client = await this.#connect();
        const remote = this.#remote(stagingKey);
        await this.#ensureDir(client, remote);
        await this.#call(() => pipeline(fs.createReadStream(localPath), client.createWriteStream(remote)));
        const st = await this.stat(stagingKey);
        return { stagingKey, size: st.size };
    }

    /** Renames a staged object to its permanent key (server-side, same share). */
    async promote(stagingKey, finalKey = generateStorageKey()) {
        const client = await this.#connect();
        const from = this.#remote(stagingKey);
        const to = this.#remote(finalKey);
        await this.#ensureDir(client, to);
        await this.#call(() => client.rename(from, to));
        return finalKey;
    }

    /** Opens a read stream for an object (range reads unsupported; full stream). */
    async openReadStream(key) {
        const client = await this.#connect();
        return client.createReadStream(this.#remote(key));
    }

    /** Deletes an object if present; missing keys are not an error. */
    async delete(key) {
        const client = await this.#connect();
        if (await this.exists(key)) await this.#call(() => client.unlink(this.#remote(key)));
        await this.#pruneParents(key);
    }

    /** Best-effort removal of empty parent directories after a delete. */
    async #pruneParents(key) {
        const parts = String(key).replace(/^\/+/, '').split('/').slice(0, -1);
        while (parts.length) {
            const client = await this.#connect().catch(() => null);
            if (!client) return;
            try {
                await this.#call(() => client.rmdir(parts.join('/')));
            } catch {
                break;
            }
            parts.pop();
        }
    }

    /** Sweeps empty two-level shard directories under the root (manual pruning). */
    async pruneEmptyDirs({ dryRun = false } = {}) {
        const removed = [];
        let scannedDirs = 0;
        const client = await this.#connect();
        const visit = async (rel) => {
            let entries;
            try {
                entries = await this.#call(() => client.readdir(rel, { stat: false }));
            } catch {
                return false;
            }
            let effectivelyEmpty = true;
            for (const entry of entries || []) {
                if (entry.type !== 'dir') {
                    effectivelyEmpty = false;
                    continue;
                }
                const childRel = rel ? `${rel}/${entry.name}` : entry.name;
                if (!isShardRel(childRel) || !await visit(childRel)) effectivelyEmpty = false;
            }
            if (rel && isShardRel(rel)) {
                scannedDirs += 1;
                if (effectivelyEmpty) {
                    if (!dryRun) {
                        try {
                            await this.#call(() => client.rmdir(rel));
                        } catch {
                            return false;
                        }
                    }
                    removed.push(rel);
                    return true;
                }
                return false;
            }
            return effectivelyEmpty;
        };
        await visit('');
        return { scannedDirs, removed, dryRun };
    }

    /** Reports whether an object exists. */
    async exists(key) {
        try {
            const client = await this.#connect();
            return !!(await this.#call(() => client.exists(this.#remote(key))));
        } catch {
            return false;
        }
    }

    /** Returns object metadata (size). */
    async stat(key) {
        const client = await this.#connect();
        const result = await this.#call(() => client.stat(this.#remote(key)));
        return { size: Number(result?.size ?? result ?? 0) };
    }

    /** Renames/moves an object to a new key (server-side, same share). */
    async renameKey(oldKey, newKey) {
        const client = await this.#connect();
        const from = this.#remote(oldKey);
        const to = this.#remote(newKey);
        await this.#ensureDir(client, to);
        await this.#call(() => client.rename(from, to));
        return newKey;
    }

    /** Verifies an object's SHA-256 by reading it back over SMB. */
    async verify(key, expectedSha256) {
        if (!expectedSha256) return true;
        const stream = await this.openReadStream(key);
        return (await sha256Stream(stream)) === String(expectedSha256).toLowerCase();
    }

    /** Checks share reachability by listing the share root. */
    async healthCheck() {
        const client = await this.#connect();
        await this.#call(() => client.readdir());
    }

    /** Capability probe: port, authenticated share access, optional full exercise. */
    async probe({ full = false } = {}) {
        const result = {
            portOk: await tcpProbe(this.cfg.host, Number(this.cfg.port) || 445),
            auth: { key: { attempted: false, ok: false, error: null }, password: { attempted: false, ok: false, error: null } },
            rootOk: false, operations: null, warnings: [], error: null,
        };
        try {
            const client = await this.#connect();
            await this.#call(() => client.readdir());
            result.auth.password = { attempted: true, ok: true, error: null };
            result.rootOk = true;
        } catch (err) {
            result.auth.password = { attempted: true, ok: false, error: err };
            result.error = err;
        }
        if (result.rootOk && full) {
            result.operations = await exerciseDriver(this, 'smb').catch((e) => { result.error = result.error || e; return null; });
        }
        return result;
    }
}

// ---------------------------------------------------------------------------
// SSH (SCP-style over exec) driver (ssh2)
// ---------------------------------------------------------------------------

/** Stores objects over SSH exec (cat/mv/dd/sha256sum), no SFTP subsystem needed. */
export class Thoth_SshDriver {
    backend = 'ssh';
    capabilities = { atomicPromotion: true, remoteChecksum: true, rangeReads: true, reliableLocking: false, streamingUpload: true, streamingDownload: true, serverSideCopy: false };

    /** Binds the driver to a remote SSH root with unified credentials. */
    constructor(cfg) {
        this.cfg = cfg; // { host, port, username, password, keyPath, root, hostFingerprint }
    }

    /** Builds ssh2 connect options for a single auth mode ('key'|'password'|'preferred'). */
    #connectOpts(authMode = 'preferred') {
        const opts = {
            host: this.cfg.host,
            port: Number(this.cfg.port) || 22,
            username: this.cfg.username,
            readyTimeout: 15000,
            agent: false,
            tryKeyboard: false,
        };
        const verifier = makeHostVerifier(this.cfg.hostFingerprint);
        if (verifier) opts.hostVerifier = verifier;
        if (authMode === 'key') {
            opts.privateKey = fs.readFileSync(this.cfg.keyPath);
        } else if (authMode === 'password') {
            opts.password = this.cfg.password;
        } else {
            if (this.cfg.keyPath) opts.privateKey = fs.readFileSync(this.cfg.keyPath);
            if (this.cfg.password) opts.password = this.cfg.password;
        }
        return opts;
    }

    /** Connects a fresh SSH client for one operation and tears it down after. */
    async #withClient(fn, authMode = 'preferred') {
        const { Client } = await import('ssh2');
        const conn = new Client();
        await new Promise((resolve, reject) => {
            conn.on('ready', resolve);
            conn.on('error', reject);
            conn.connect(this.#connectOpts(authMode));
        });
        try {
            return await fn(conn);
        } finally {
            conn.end();
        }
    }

    /** Runs a remote command, optionally streaming stdin into it; resolves stdout text. */
    #exec(conn, command, stdinStream = null) {
        return new Promise((resolve, reject) => {
            conn.exec(command, (err, stream) => {
                if (err) return reject(err);
                const chunks = [];
                stream.on('data', (d) => chunks.push(d));
                stream.on('close', (code) => {
                    const out = Buffer.concat(chunks).toString();
                    if (code === 0) resolve(out);
                    else reject(new Error(`remote command failed (${code}): ${out.slice(0, 300)}`));
                });
                stream.on('error', reject);
                if (stdinStream) stdinStream.pipe(stream);
                else stream.end();
            });
        });
    }

    /** Joins the remote root and a storage key into an absolute remote path. */
    #remote(key) {
        const root = String(this.cfg.root || '').replace(/\/$/, '');
        return `${root}/${key}`;
    }

    /** Uploads a local temp file to staging via `cat` over SSH exec. */
    async putStaged(localPath, stagingKey = generateStagingKey()) {
        const remote = this.#remote(stagingKey);
        await this.#withClient(async (conn) => {
            await this.#exec(conn, `mkdir -p -- ${shellQuote(path.posix.dirname(remote))}`);
            await this.#exec(conn, `cat > ${shellQuote(remote)}`, fs.createReadStream(localPath));
        });
        const st = await this.stat(stagingKey);
        return { stagingKey, size: st.size };
    }

    /** Renames (mv) a staged object to its (or a given) permanent key. */
    async promote(stagingKey, finalKey = generateStorageKey()) {
        const remote = this.#remote(finalKey);
        await this.#withClient(async (conn) => {
            await this.#exec(conn, `mkdir -p -- ${shellQuote(path.posix.dirname(remote))} && mv -- ${shellQuote(this.#remote(stagingKey))} ${shellQuote(remote)}`);
        });
        return finalKey;
    }

    /** Opens a read stream by exec-ing `cat` (or a ranged tail/head pipeline). */
    async openReadStream(key, { start, end } = {}) {
        const { Client } = await import('ssh2');
        const conn = new Client();
        await new Promise((resolve, reject) => {
            conn.on('ready', resolve);
            conn.on('error', reject);
            conn.connect(this.#connectOpts('preferred'));
        });
        const cmd = (start != null || end != null)
            ? `tail -c +${(start || 0) + 1} ${shellQuote(this.#remote(key))} | head -c ${end != null ? end - (start || 0) + 1 : 1073741824}`
            : `cat -- ${shellQuote(this.#remote(key))}`;
        return new Promise((resolve, reject) => {
            conn.exec(cmd, (err, stream) => {
                if (err) { conn.end(); return reject(err); }
                stream.on('close', () => conn.end());
                stream.on('error', () => conn.end());
                resolve(stream);
            });
        });
    }

    /** Deletes an object if present via remote `rm -f`. */
    async delete(key) {
        await this.#withClient(async (conn) => {
            await this.#exec(conn, `rm -f -- ${shellQuote(this.#remote(key))}`);
        });
        await this.#pruneParents(key);
    }

    /** Best-effort removal of empty parent directories after a delete. */
    async #pruneParents(key) {
        const parts = String(key).replace(/^\/+/, '').split('/').slice(0, -1);
        try {
            await this.#withClient(async (conn) => {
                for (let len = parts.length; len >= 1; len -= 1) {
                    try {
                        await this.#exec(conn, `rmdir -- ${shellQuote(this.#remote(parts.slice(0, len).join('/')))}`);
                    } catch {
                        break;
                    }
                }
            });
        } catch { /* best effort */ }
    }

    /** Sweeps empty two-level shard directories under the root (manual pruning). */
    async pruneEmptyDirs({ dryRun = false } = {}) {
        const root = String(this.cfg.root || '').replace(/\/$/, '');
        const toRel = (p) => (p.startsWith(`${root}/`) ? p.slice(root.length + 1) : p);
        return this.#withClient(async (conn) => {
            const all = await this.#exec(conn, `find ${shellQuote(root)} -mindepth 1 -maxdepth 2 -type d -print`);
            const scannedDirs = all.split(/\r?\n/).filter(Boolean).map(toRel).filter(isShardRel).length;
            const emptyOut = await this.#exec(conn, `find ${shellQuote(root)} -mindepth 1 -maxdepth 2 -type d -empty -print`);
            const removed = emptyOut.split(/\r?\n/).filter(Boolean).map(toRel).filter(isShardRel);
            if (!dryRun && removed.length) {
                await this.#exec(conn, `find ${shellQuote(root)} -mindepth 1 -maxdepth 2 -type d -empty -delete`);
            }
            return { scannedDirs, removed, dryRun };
        });
    }

    /** Reports whether an object exists via remote `test -e`. */
    async exists(key) {
        try {
            await this.stat(key);
            return true;
        } catch {
            return false;
        }
    }

    /** Returns object metadata (size via remote `stat`). */
    async stat(key) {
        const out = await this.#withClient((conn) =>
            this.#exec(conn, `stat -c %s -- ${shellQuote(this.#remote(key))}`));
        return { size: Number(String(out).trim()) };
    }

    /** Renames/moves an object to a new key via remote `mv`. */
    async renameKey(oldKey, newKey) {
        const remote = this.#remote(newKey);
        await this.#withClient(async (conn) => {
            await this.#exec(conn, `mkdir -p -- ${shellQuote(path.posix.dirname(remote))} && mv -- ${shellQuote(this.#remote(oldKey))} ${shellQuote(remote)}`);
        });
        return newKey;
    }

    /** Verifies an object's SHA-256 via remote `sha256sum`. */
    async verify(key, expectedSha256) {
        if (!expectedSha256) return true;
        const out = await this.#withClient((conn) =>
            this.#exec(conn, `sha256sum -- ${shellQuote(this.#remote(key))}`));
        return String(out).trim().split(/\s+/)[0].toLowerCase() === String(expectedSha256).toLowerCase();
    }

    /** Checks the remote root directory exists over SSH exec. */
    async healthCheck() {
        await this.#withClient(async (conn) => {
            await this.#exec(conn, `test -d ${shellQuote(String(this.cfg.root || '/'))}`);
        });
    }

    /** Attempts one SSH auth mode and reports success/failure reason. */
    async #authAttempt(authMode) {
        try {
            await this.#withClient(async (conn) => {
                await this.#exec(conn, `test -d ${shellQuote(String(this.cfg.root || '/'))}`);
            }, authMode);
            return { attempted: true, ok: true, error: null };
        } catch (err) {
            return { attempted: true, ok: false, error: err };
        }
    }

    /** Capability probe: port, separate key/password auth, root, optional full exercise. */
    async probe({ full = false } = {}) {
        const result = {
            portOk: await tcpProbe(this.cfg.host, Number(this.cfg.port) || 22),
            auth: {
                key: this.cfg.keyPath ? await this.#authAttempt('key') : { attempted: false, ok: false, error: new Error('no key configured') },
                password: this.cfg.password ? await this.#authAttempt('password') : { attempted: false, ok: false, error: new Error('no password configured') },
            },
            rootOk: false, operations: null, warnings: [], error: null,
        };
        const preferredOk = result.auth.key.ok || result.auth.password.ok;
        if (result.portOk && preferredOk) {
            try {
                await this.healthCheck();
                result.rootOk = true;
            } catch (err) {
                result.error = err;
            }
        }
        if (result.rootOk && full) {
            result.operations = await exerciseDriver(this, 'ssh').catch((e) => { result.error = result.error || e; return null; });
        }
        return result;
    }
}

// ---------------------------------------------------------------------------
// Factory + transport id mapping
// ---------------------------------------------------------------------------

/** Maps a backend name to its ENUM_File_Transport_Type id. */
export const TRANSPORT_IDS = Object.freeze({ local: 1, smb: 2, sftp: 3, ssh: 4 });

/** Maps an ENUM_File_Transport_Type id back to a backend name. */
export const TRANSPORT_NAMES = Object.freeze({ 1: 'local', 2: 'smb', 3: 'sftp', 4: 'ssh' });

/** Creates the storage driver for a backend name from unified driver config. */
export async function createThothDriver(backend, cfg, logger = null) {
    const key = String(backend || 'local').toLowerCase();
    switch (key) {
        case 'local':
            return new Thoth_LocalDriver(cfg.rootDir);
        case 'sftp':
            return new Thoth_SftpDriver(cfg);
        case 'smb':
            return new Thoth_SmbDriver(cfg);
        case 'ssh':
            return new Thoth_SshDriver(cfg);
        default:
            throw new Error(`Unknown storage driver "${backend}" (expected local|smb|sftp|ssh)`);
    }
}

