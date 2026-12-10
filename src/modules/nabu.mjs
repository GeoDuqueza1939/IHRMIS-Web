"use strict";

import mysql from 'mysql2/promise';
import config from './config.mjs';

export default class nabu { // Networked Archive and Back-end Utility; MySQL data access layer
    // Fields
    #logger = null;
    #pool = null;
    #healthTimer = null;
    #dbHealthy = null; // null = unknown yet, true/false = last known state

    // Constructor
    constructor({ logger }) {
        this.#logger = logger;
        this.#initPool();
    }

    // Methods
    #where() {
        return `${config.mysql.host}:${config.mysql.port}/${config.mysql.database}`;
    }

    async #ping(timeoutMs = 0) {
        const attempt = (async () => {
            const connection = await this.#pool.getConnection();
            try {
                await connection.ping();
            } finally {
                connection.release();
            }
        })();
        if (!timeoutMs) return attempt;
        let timer;
        try {
            return await Promise.race([
                attempt,
                new Promise((_, reject) => {
                    timer = setTimeout(() => reject(new Error(`timed out after ${timeoutMs} ms`)), timeoutMs);
                }),
            ]);
        } finally {
            clearTimeout(timer);
        }
    }

    /** One-shot boot check with a prominent [DBHOST] result line. */
    async checkConnection({ timeoutMs = 5000 } = {}) {
        if (!this.#pool) {
            this.#logger.error('[DBHOST] Connection FAILED — MySQL connection pool is not initialized.');
            this.#dbHealthy = false;
            return false;
        }
        try {
            await this.#ping(timeoutMs);
            this.#dbHealthy = true;
            this.#logger.info(`[DBHOST] Connection OK [${this.#where()}].`);
            return true;
        } catch (err) {
            this.#dbHealthy = false;
            this.#logger.error(`[DBHOST] Connection FAILED [${this.#where()}]: ${err.message} — continuing in degraded mode (logins/sessions unavailable until DBHOST is reachable).`);
            return false;
        }
    }

    /** Live one-off ping for the CLI `dbcheck` command; logs nothing itself. */
    async checkDbHealth() {
        if (!this.#pool) {
            this.#dbHealthy = false;
            return { ok: false, latencyMs: 0, error: new Error('connection pool is not initialized') };
        }
        const started = Date.now();
        try {
            await this.#ping();
            this.#dbHealthy = true;
            return { ok: true, latencyMs: Date.now() - started, error: null };
        } catch (err) {
            this.#dbHealthy = false;
            return { ok: false, latencyMs: Date.now() - started, error: err };
        }
    }

    /**
     * Periodic health monitor: logs only on state transitions (lost /
     * restored) so a long outage doesn't spam the CLI. Interval from
     * config.mysql.healthCheckMs (0 disables). Timer is unref'd and
     * cleared on close().
     */
    startHealthChecks() {
        const intervalMs = Number(config.mysql.healthCheckMs) || 0;
        if (!this.#pool || intervalMs <= 0 || this.#healthTimer) return;
        this.#healthTimer = setInterval(async () => {
            if (!this.#pool) return;
            try {
                await this.#ping();
                if (this.#dbHealthy === false) {
                    this.#logger.info(`[DBHOST] Connection restored [${this.#where()}].`);
                }
                this.#dbHealthy = true;
            } catch (err) {
                if (this.#dbHealthy !== false) {
                    this.#logger.error(`[DBHOST] Connection lost [${this.#where()}]: ${err.message} — will retry silently every ${Math.round(intervalMs / 1000)}s.`);
                }
                this.#dbHealthy = false;
            }
        }, intervalMs);
        this.#healthTimer.unref?.();
    }

    async query(sql, params) {
        return this.#requirePool().query(sql, params);
    }

    async execute(sql, params) {
        return this.#requirePool().execute(sql, params);
    }

    async getConnection() {
        return this.#requirePool().getConnection();
    }

    async close() {
        if (this.#healthTimer) {
            clearInterval(this.#healthTimer);
            this.#healthTimer = null;
        }
        if (!this.#pool) {
            return;
        }
        const pool = this.#pool;
        this.#pool = null;
        try {
            await pool.end();
        } catch (err) {
            // e.g. a queued connection attempt rejected while ending
            // (boot-time checkConnection racing shutdown). The pool is
            // closing regardless; don't abort graceful shutdown over it.
            this.#logger.warn(`MySQL pool end reported an error (continuing shutdown): ${err.message}`);
        }
        this.#logger.info('MySQL connection pool closed.');
    }

    // Private methods
    #initPool() {
        try {
            // healthCheckMs is our own setting, not a mysql2 option —
            // passing it through makes mysql2 warn (and future versions
            // will throw), so strip it before creating the pool.
            const { healthCheckMs, ...poolConfig } = config.mysql;
            this.#pool = mysql.createPool(poolConfig);
            // Idle connections dropped by DBHOST/network surface here
            // immediately instead of at the next query.
            this.#pool.on('error', (err) => {
                this.#logger.error(`[DBHOST] Pool error: ${err.message}`);
            });
            this.#logger.info(`MySQL connection pool initialized [${this.#where()}].`);
        } catch (err) {
            this.#logger.error(`Unable to initialize the MySQL connection pool: ${err.message}`);
            this.#pool = null;
        }
    }

    #requirePool() {
        if (!this.#pool) {
            throw new Error('MySQL connection pool is not initialized.');
        }
        return this.#pool;
    }
}