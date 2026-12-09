"use strict";

import crypto from 'crypto';
import session from 'express-session';

/**
 * express-session store backed by the `User_Session` audit table.
 *
 * - Authenticated sessions (req.session.userId set) persist to MySQL:
 *   the cookie carries the raw session id; only its SHA-256 hash is stored.
 * - Anonymous sessions (e.g. pre-login CSRF token, future OAuth state)
 *   live in an in-memory map only — `User_Session.userId` is NOT NULL, so
 *   there is no row to write until a user signs in.
 * - If the database is unreachable, the store degrades to memory-only and
 *   logs a warning, so the app can still boot/render in a no-DB dev state.
 *
 * NOTE: `User_Session.session_token_hash` has no UNIQUE index in the model
 * yet, so persistence is SELECT-then-INSERT/UPDATE rather than an upsert.
 * Adding that unique index is a small future model change (+ live ALTER).
 */
export default class userSessionStore extends session.Store {
    #db = null;
    #logger = null;
    #mem = new Map();
    #maxAgeMs;

    constructor({ db, logger, sessionMaxAgeMs } = {}) {
        super();
        this.#db = db ?? null;
        this.#logger = logger ?? null;
        this.#maxAgeMs = sessionMaxAgeMs || (12 * 60 * 60 * 1000);
    }

    static hashSessionId(sid) {
        return crypto.createHash('sha256').update(String(sid)).digest('hex');
    }

    #expiresFor(sess) {
        const fromCookie = sess?.cookie?.expires ? new Date(sess.cookie.expires) : null;
        if (fromCookie && !Number.isNaN(fromCookie.getTime())) return fromCookie;
        return new Date(Date.now() + this.#maxAgeMs);
    }

    get(sid, cb) {
        const mem = this.#mem.get(sid);
        if (mem) return cb(null, structuredClone(mem));
        (async () => {
            if (!this.#db) return null;
            const [rows] = await this.#db.query(
                'SELECT `userId`, `provider`, `expires_on` FROM `User_Session` '
                + 'WHERE `session_token_hash` = ? AND `revoked_on` IS NULL AND `expires_on` > NOW() LIMIT 1',
                [userSessionStore.hashSessionId(sid)],
            );
            if (!rows?.length) return null;
            const r = rows[0];
            const sess = {
                cookie: { originalMaxAge: this.#maxAgeMs, expires: new Date(r.expires_on).toISOString(), httpOnly: true, path: '/' },
                userId: Number(r.userId),
                provider: Number(r.provider),
            };
            this.#mem.set(sid, sess);
            return structuredClone(sess);
        })().then((sess) => cb(null, sess), (err) => {
            this.#logger?.warn(`User_Session store get failed (memory fallback): ${err.message}`);
            cb(null, this.#mem.has(sid) ? structuredClone(this.#mem.get(sid)) : null);
        });
    }

    set(sid, sess, cb) {
        this.#mem.set(sid, structuredClone(sess));
        (async () => {
            if (!this.#db || sess?.userId == null) return;
            const hash = userSessionStore.hashSessionId(sid);
            const expires = this.#expiresFor(sess);
            const ip = String(sess.ipAddress || '').slice(0, 45);
            const ua = String(sess.userAgent || '').slice(0, 500);
            const persistent = sess.isPersistent ? 1 : 0;
            const [existing] = await this.#db.query(
                'SELECT `sessionId` FROM `User_Session` WHERE `session_token_hash` = ? LIMIT 1', [hash],
            );
            if (existing?.length) {
                await this.#db.query(
                    'UPDATE `User_Session` SET `userId` = ?, `provider` = ?, `ip_address` = ?, '
                    + '`user_agent` = ?, `is_persistent` = ?, `last_activity_on` = NOW(), '
                    + '`expires_on` = ?, `revoked_on` = NULL WHERE `session_token_hash` = ?',
                    [sess.userId, sess.provider ?? 1, ip, ua, persistent, expires, hash],
                );
            } else {
                await this.#db.query(
                    'INSERT INTO `User_Session` (`userId`, `provider`, `session_token_hash`, '
                    + '`ip_address`, `user_agent`, `is_persistent`, `created_on`, `last_activity_on`, `expires_on`) '
                    + 'VALUES (?, ?, ?, ?, ?, ?, NOW(), NOW(), ?)',
                    [sess.userId, sess.provider ?? 1, hash, ip, ua, persistent, expires],
                );
            }
        })().then(() => cb(null), (err) => {
            this.#logger?.warn(`User_Session store set failed (memory fallback): ${err.message}`);
            cb(null);
        });
    }

    destroy(sid, cb) {
        this.#mem.delete(sid);
        (async () => {
            if (!this.#db) return;
            await this.#db.query(
                'UPDATE `User_Session` SET `revoked_on` = NOW() WHERE `session_token_hash` = ?',
                [userSessionStore.hashSessionId(sid)],
            );
        })().then(() => cb(null), (err) => {
            this.#logger?.warn(`User_Session store destroy failed: ${err.message}`);
            cb(null);
        });
    }

    touch(sid, sess, cb) {
        if (this.#mem.has(sid)) this.#mem.set(sid, structuredClone(sess));
        (async () => {
            if (!this.#db || sess?.userId == null) return;
            await this.#db.query(
                'UPDATE `User_Session` SET `last_activity_on` = NOW(), `expires_on` = ? '
                + 'WHERE `session_token_hash` = ? AND `revoked_on` IS NULL',
                [this.#expiresFor(sess), userSessionStore.hashSessionId(sid)],
            );
        })().then(() => cb(null), (err) => {
            this.#logger?.warn(`User_Session store touch failed: ${err.message}`);
            cb(null);
        });
    }
}
