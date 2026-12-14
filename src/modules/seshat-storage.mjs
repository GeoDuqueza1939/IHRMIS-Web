"use strict";

/**
 * SESHAT storage drivers (mountless, protocol-direct).
 *
 * Interface (all async):
 *   putStaged(localPath)            -> { stagingKey, size }
 *   promote(stagingKey)             -> finalKey (immutable random object key)
 *   openReadStream(key, {start,end})-> Readable stream of object bytes
 *   delete(key)
 *   exists(key)                     -> boolean
 *   stat(key)                       -> { size }
 *   verify(key, expectedSha256)     -> boolean (read-back hash compare)
 *   healthCheck()
 *   capabilities                    -> { atomicPromotion, remoteChecksum, rangeReads, reliableLocking }
 *
 * Objects are addressed by server-generated keys (`aa/bb/<48 hex>.bin`);
 * the database reference is the publication boundary, so promotion does
 * not need to be atomic for correctness on any backend.
 */

import crypto from 'crypto';
import fs from 'fs';
import path from 'path';
import { pipeline } from 'stream/promises';

export function generateStorageKey() {
    const h = crypto.randomBytes(32).toString('hex');
    return `${h.slice(0, 2)}/${h.slice(2, 4)}/${h}.bin`;
}

export function generateStagingKey() {
    return `staging/${crypto.randomBytes(24).toString('hex')}.tmp`;
}

export async function sha256File(localPath) {
    const hash = crypto.createHash('sha256');
    await pipeline(fs.createReadStream(localPath), hash);
    return hash.digest('hex');
}

async function sha256Stream(stream) {
    const hash = crypto.createHash('sha256');
    await pipeline(stream, hash);
    return hash.digest('hex');
}

export function sanitizeDownloadFilename(title, extension) {
    const base = String(title || 'resource')
        .replace(/[\\/:*?"<>|\u0000-\u001f]/g, ' ')
        .replace(/\s+/g, ' ')
        .trim()
        .slice(0, 120) || 'resource';
    const ext = String(extension || '').replace(/^\./, '').replace(/[^A-Za-z0-9]/g, '');
    return ext ? `${base}.${ext}` : base;
}

// ---------------------------------------------------------------------------
// Local filesystem driver
// ---------------------------------------------------------------------------

class LocalDriver {
    backend = 'local';
    capabilities = { atomicPromotion: true, remoteChecksum: false, rangeReads: true, reliableLocking: true };

    constructor(rootDir) {
        this.root = path.resolve(rootDir);
    }

    #resolve(key) {
        const resolved = path.resolve(this.root, String(key));
        if (resolved !== this.root && !resolved.startsWith(this.root + path.sep)) {
            throw new Error(`storage key escapes root: ${key}`);
        }
        return resolved;
    }

    async putStaged(localPath) {
        const key = generateStagingKey();
        const dest = this.#resolve(key);
        await fs.promises.mkdir(path.dirname(dest), { recursive: true });
        await fs.promises.copyFile(localPath, dest);
        const st = await fs.promises.stat(dest);
        return { stagingKey: key, size: st.size };
    }

    async promote(stagingKey) {
        const finalKey = generateStorageKey();
        const dest = this.#resolve(finalKey);
        await fs.promises.mkdir(path.dirname(dest), { recursive: true });
        await fs.promises.rename(this.#resolve(stagingKey), dest);
        return finalKey;
    }

    openReadStream(key, { start, end } = {}) {
        return fs.createReadStream(this.#resolve(key), { start, end });
    }

    async delete(key) {
        await fs.promises.rm(this.#resolve(key), { force: true });
    }

    async exists(key) {
        try {
            await fs.promises.access(this.#resolve(key));
            return true;
        } catch {
            return false;
        }
    }

    async stat(key) {
        const st = await fs.promises.stat(this.#resolve(key));
        return { size: st.size };
    }

    async verify(key, expectedSha256) {
        if (!expectedSha256) return true;
        return (await sha256File(this.#resolve(key))) === String(expectedSha256).toLowerCase();
    }

    async healthCheck() {
        await fs.promises.mkdir(this.root, { recursive: true });
        await fs.promises.access(this.root, fs.constants.R_OK | fs.constants.W_OK);
    }
}

// ---------------------------------------------------------------------------
// SFTP driver (ssh2-sftp-client)
// ---------------------------------------------------------------------------

class SftpDriver {
    backend = 'sftp';
    capabilities = { atomicPromotion: false, remoteChecksum: false, rangeReads: true, reliableLocking: false };

    constructor(cfg) {
        this.cfg = cfg; // { host, port, username, password, keyPath, root }
        this.client = null;
    }

    async #connect() {
        if (this.client) return this.client;
        const { default: SFTPClient } = await import('ssh2-sftp-client');
        const client = new SFTPClient();
        await client.connect({
            host: this.cfg.host,
            port: Number(this.cfg.port) || 22,
            username: this.cfg.username,
            password: this.cfg.password || undefined,
            privateKey: this.cfg.keyPath ? await fs.promises.readFile(this.cfg.keyPath) : undefined,
            readyTimeout: 15000,
        });
        this.client = client;
        return client;
    }

    #remote(key) {
        const root = String(this.cfg.root || '').replace(/\/$/, '');
        return `${root}/${key}`;
    }

    async #disconnectQuiet() {
        try { await this.client?.end(); } catch { /* ignore */ }
        this.client = null;
    }

    async putStaged(localPath) {
        const client = await this.#connect();
        const key = generateStagingKey();
        const remote = this.#remote(key);
        await client.mkdir(path.posix.dirname(remote), true);
        await client.put(localPath, remote);
        const st = await client.stat(remote);
        return { stagingKey: key, size: st.size };
    }

    async promote(stagingKey) {
        const client = await this.#connect();
        const finalKey = generateStorageKey();
        const remote = this.#remote(finalKey);
        await client.mkdir(path.posix.dirname(remote), true);
        await client.rename(this.#remote(stagingKey), remote);
        return finalKey;
    }

    async openReadStream(key, { start, end } = {}) {
        const client = await this.#connect();
        const stream = client.createReadStream(this.#remote(key), { start, end });
        const cleanup = () => { this.#disconnectQuiet(); };
        stream.on('close', cleanup);
        stream.on('error', cleanup);
        return stream;
    }

    async delete(key) {
        const client = await this.#connect();
        if (await client.exists(this.#remote(key))) await client.delete(this.#remote(key));
    }

    async exists(key) {
        const client = await this.#connect();
        return !!(await client.exists(this.#remote(key)));
    }

    async stat(key) {
        const client = await this.#connect();
        const st = await client.stat(this.#remote(key));
        return { size: st.size };
    }

    async verify(key, expectedSha256) {
        if (!expectedSha256) return true;
        const stream = await this.openReadStream(key);
        // openReadStream schedules disconnect on close; hash the same stream.
        return (await sha256Stream(stream)) === String(expectedSha256).toLowerCase();
    }

    async healthCheck() {
        const client = await this.#connect();
        const root = String(this.cfg.root || '/');
        await client.stat(root);
    }
}

// ---------------------------------------------------------------------------
// SMB driver (@marsaud/smb2, callback/promise dual API tolerated)
// ---------------------------------------------------------------------------

function smbCall(fn) {
    return new Promise((resolve, reject) => {
        let settled = false;
        const done = (err, val) => {
            if (settled) return;
            settled = true;
            if (err) reject(err);
            else resolve(val);
        };
        try {
            const ret = fn(done);
            if (ret && typeof ret.then === 'function') ret.then((v) => done(null, v), done);
            else if (ret !== undefined && ret && typeof ret.on === 'function') done(null, ret);
        } catch (err) {
            done(err);
        }
    });
}

class SmbDriver {
    backend = 'smb';
    capabilities = { atomicPromotion: false, remoteChecksum: false, rangeReads: true, reliableLocking: false };

    constructor(cfg) {
        this.cfg = cfg; // { host, share, username, password, domain }
        this.client = null;
    }

    async #connect() {
        if (this.client) return this.client;
        const { default: SMB2 } = await import('@marsaud/smb2');
        this.client = new SMB2({
            host: this.cfg.host,
            port: 445,
            share: String(this.cfg.share || '').replace(/^\//, ''),
            username: this.cfg.username,
            password: this.cfg.password,
            domain: this.cfg.domain || undefined,
            autoCloseTimeout: 0,
        });
        return this.client;
    }

    #remote(key) {
        return String(key).replace(/^\/+/, '');
    }

    async putStaged(localPath) {
        const client = await this.#connect();
        const key = generateStagingKey();
        const remote = this.#remote(key);
        const data = await fs.promises.readFile(localPath);
        if (typeof client.writeFile === 'function') {
            await smbCall((cb) => client.writeFile(remote, data, cb));
        } else {
            throw new Error('smb client has no writeFile');
        }
        const st = await this.stat(key);
        return { stagingKey: key, size: st.size };
    }

    async promote(stagingKey) {
        const client = await this.#connect();
        const finalKey = generateStorageKey();
        const from = this.#remote(stagingKey);
        const to = this.#remote(finalKey);
        if (typeof client.rename === 'function') {
            await smbCall((cb) => client.rename(from, to, cb));
        } else {
            const data = await smbCall((cb) => client.readFile(from, cb));
            await smbCall((cb) => client.writeFile(to, data, cb));
            await smbCall((cb) => client.unlink(from, cb));
        }
        return finalKey;
    }

    async openReadStream(key, { start, end } = {}) {
        const client = await this.#connect();
        if (typeof client.createReadStream === 'function') {
            return client.createReadStream(this.#remote(key), { start, end });
        }
        const data = await smbCall((cb) => client.readFile(this.#remote(key), cb));
        const { Readable } = await import('stream');
        const buf = Buffer.isBuffer(data) ? data : Buffer.from(String(data));
        return Readable.from([buf.subarray(start || 0, end != null ? end + 1 : undefined)]);
    }

    async delete(key) {
        const client = await this.#connect();
        if (await this.exists(key)) await smbCall((cb) => client.unlink(this.#remote(key), cb));
    }

    async exists(key) {
        const client = await this.#connect();
        try {
            return !!(await smbCall((cb) => client.exists(this.#remote(key), cb)));
        } catch {
            return false;
        }
    }

    async stat(key) {
        const client = await this.#connect();
        const pathOrSize = await smbCall((cb) => client.stat(this.#remote(key), cb));
        return { size: Number(pathOrSize?.size ?? pathOrSize ?? 0) };
    }

    async verify(key, expectedSha256) {
        if (!expectedSha256) return true;
        const stream = await this.openReadStream(key);
        return (await sha256Stream(stream)) === String(expectedSha256).toLowerCase();
    }

    async healthCheck() {
        const client = await this.#connect();
        await smbCall((cb) => client.readdir('.', cb));
    }
}

// ---------------------------------------------------------------------------
// SSH (SCP-style over exec) driver (ssh2)
// ---------------------------------------------------------------------------

function shellQuote(s) {
    return `'${String(s).replace(/'/g, `'\\''`)}'`;
}

class SshDriver {
    backend = 'ssh';
    capabilities = { atomicPromotion: true, remoteChecksum: true, rangeReads: true, reliableLocking: false };

    constructor(cfg) {
        this.cfg = cfg; // { host, port, username, password, keyPath, root }
    }

    async #withClient(fn) {
        const { Client } = await import('ssh2');
        const conn = new Client();
        await new Promise((resolve, reject) => {
            conn.on('ready', resolve);
            conn.on('error', reject);
            conn.connect({
                host: this.cfg.host,
                port: Number(this.cfg.port) || 22,
                username: this.cfg.username,
                password: this.cfg.password || undefined,
                privateKey: this.cfg.keyPath ? fs.readFileSync(this.cfg.keyPath) : undefined,
                readyTimeout: 15000,
            });
        });
        try {
            return await fn(conn);
        } finally {
            conn.end();
        }
    }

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

    #remote(key) {
        const root = String(this.cfg.root || '').replace(/\/$/, '');
        return `${root}/${key}`;
    }

    async putStaged(localPath) {
        const key = generateStagingKey();
        const remote = this.#remote(key);
        await this.#withClient(async (conn) => {
            await this.#exec(conn, `mkdir -p -- ${shellQuote(path.posix.dirname(remote))}`);
            await this.#exec(conn, `cat > ${shellQuote(remote)}`, fs.createReadStream(localPath));
        });
        const st = await this.stat(key);
        return { stagingKey: key, size: st.size };
    }

    async promote(stagingKey) {
        const finalKey = generateStorageKey();
        const remote = this.#remote(finalKey);
        await this.#withClient(async (conn) => {
            await this.#exec(conn, `mkdir -p -- ${shellQuote(path.posix.dirname(remote))} && mv -- ${shellQuote(this.#remote(stagingKey))} ${shellQuote(remote)}`);
        });
        return finalKey;
    }

    async openReadStream(key, { start, end } = {}) {
        const conn = new (await import('ssh2')).Client();
        await new Promise((resolve, reject) => {
            conn.on('ready', resolve);
            conn.on('error', reject);
            conn.connect({
                host: this.cfg.host,
                port: Number(this.cfg.port) || 22,
                username: this.cfg.username,
                password: this.cfg.password || undefined,
                privateKey: this.cfg.keyPath ? fs.readFileSync(this.cfg.keyPath) : undefined,
                readyTimeout: 15000,
            });
        });
        const cmd = (start != null || end != null)
            ? `tail -c +${(start || 0) + 1} ${shellQuote(this.#remote(key))} | head -c ${(end != null ? end - (start || 0) + 1 : 1073741824)}`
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

    async delete(key) {
        await this.#withClient(async (conn) => {
            await this.#exec(conn, `rm -f -- ${shellQuote(this.#remote(key))}`);
        });
    }

    async exists(key) {
        try {
            await this.stat(key);
            return true;
        } catch {
            return false;
        }
    }

    async stat(key) {
        const out = await this.#withClient((conn) =>
            this.#exec(conn, `stat -c %s -- ${shellQuote(this.#remote(key))}`));
        return { size: Number(String(out).trim()) };
    }

    async verify(key, expectedSha256) {
        if (!expectedSha256) return true;
        const out = await this.#withClient((conn) =>
            this.#exec(conn, `sha256sum -- ${shellQuote(this.#remote(key))}`));
        return String(out).trim().split(/\s+/)[0].toLowerCase() === String(expectedSha256).toLowerCase();
    }

    async healthCheck() {
        await this.#withClient(async (conn) => {
            await this.#exec(conn, `test -d ${shellQuote(String(this.cfg.root || '/'))}`);
        });
    }
}

// ---------------------------------------------------------------------------
// Factory
// ---------------------------------------------------------------------------

export async function createStorageDriver(backend, config, logger = null) {
    const key = String(backend || 'local').toLowerCase();
    switch (key) {
        case 'local':
            return new LocalDriver(config.resourceDir);
        case 'sftp':
            return new SftpDriver(config.sftp);
        case 'smb':
            return new SmbDriver(config.smb);
        case 'ssh':
            return new SshDriver(config.ssh);
        default:
            throw new Error(`Unknown storage driver "${backend}" (expected local|smb|sftp|ssh)`);
    }
}

export { LocalDriver, SftpDriver, SmbDriver, SshDriver };
