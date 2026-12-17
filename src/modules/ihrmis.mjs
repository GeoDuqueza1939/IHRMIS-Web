"use strict";

import path from 'path';
import express from 'express';
import helmet from 'helmet';
import session from 'express-session';
import argus from './argus.mjs';
import userSessionStore from './user-session-store.mjs';
import config from './config.mjs';
import server from './server.mjs';
import lifecycle from './lifecycle.mjs';
import controller from './controller.mjs';
import nabu from './nabu.mjs';
import janus from './janus.mjs';
import emre from './emre.mjs';
import seshat from './seshat.mjs';

const __dirname = config.rootDir;

export default class ihrmis_app {
    // Fields
    // #name and #shortname have been moved to src/modules/config.mjs.
    // #name = 'Integrated Human Resource Management Information System';
    // #shortname = 'IHRMIS';

    #logger = null;
    #app = null;
    #server = null;
    #lifecycle = null;
    #controller = null;
    #nabu = null;
    #janus = null;
    #emre = null;
    #seshat = null;
    #ready = false;

    // Constructor
    constructor() {
        this.#logger = new argus(config.logs);
        this.#logger.banner(`=== ${config.name} (${config.shortname}) - ARGUS system logging started [directory: ${config.logs.dir}] ===`);

        this.#app = express();

        this.#app.disable('x-powered-by');
        // nginx (127.0.0.1:443) reverse-proxies to this app (8443) in
        // production; trust X-Forwarded-For only from loopback so
        // express-rate-limit and req.ip see the real client address.
        this.#app.set('trust proxy', 'loopback');
        this.#app.set('view engine', 'ejs');
        this.#app.set('views', path.join(__dirname, 'views'));
        this.#app.use(express.urlencoded({ extended: true }));
        this.#app.use(express.json());
        this.#app.use(express.static(path.join(__dirname, 'public')));

        this.#lifecycle = new lifecycle({
            logger: this.#logger,
            closeAll: () => this.#closeResources(),
            dbCheck: () => this.#nabu?.checkDbHealth(),
            filehostCheck: (full, onLine) => this.#seshat?.runThothCapabilityChecks({ full, quiet: true, onLine }),
            storagePrune: (dryRun, onLine) => this.#seshat?.runStoragePrune({ dryRun, quiet: true, onLine })
        });

        this.#nabu = new nabu({ logger: this.#logger });

        try {
            this.#server = new server({ logger: this.#logger, app: this.#app });
        } catch (err) {
            this.#logger.error(err.message);
            this.#lifecycle.shutdown(1);
            return;
        }

        // Security middleware + sessions (Phase 1 login). Registered on the
        // app before the controller mounts its router, so every route —
        // JANUS and EmRE alike — gets headers, a session, and (where
        // handlers check) CSRF protection.
        this.#app.use(helmet({
            contentSecurityPolicy: {
                directives: {
                    defaultSrc: ["'self'"],
                    // EJS views still carry inline scripts/styles; loosen
                    // only these two until views are externalized.
                    scriptSrc: ["'self'", "'unsafe-inline'"],
                    styleSrc: ["'self'", "'unsafe-inline'"],
                    imgSrc: ["'self'", 'data:'],
                    fontSrc: ["'self'", 'data:'],
                    objectSrc: ["'none'"],
                    frameAncestors: ["'none'"],
                },
            },
            crossOriginEmbedderPolicy: false,
        }));
        // Framing relaxations (config.framing): helmet set frame-ancestors
        // 'none' above; for frameable requests rewrite it to 'self' so
        // same-origin IFRAME previews/embeds work while everything else
        // stays clickjacking-protected. Dev mode ('all') relaxes every
        // view; allowlist mode relaxes only the configured path prefixes.
        this.#app.use((_req, res, next) => {
            const framing = config.framing || {};
            const frameable = framing.mode === 'all'
                || (framing.allow || []).some((prefix) => _req.path.startsWith(prefix));
            if (frameable) {
                const csp = res.getHeader('Content-Security-Policy');
                if (typeof csp === 'string') {
                    res.setHeader('Content-Security-Policy', csp.replace(/frame-ancestors\s+'none'/, "frame-ancestors 'self'"));
                }
                res.setHeader('X-Frame-Options', 'SAMEORIGIN');
            }
            next();
        });
        if (!config.janus.sessionSecret) {
            this.#logger.warn('IHRMIS_SESSION_SECRET is not set — using an insecure dev fallback secret. Set it before any real deployment.');
        }
        this.#app.use(session({
            name: 'ihrmis.sid',
            secret: config.janus.sessionSecret || 'ihrmis-dev-secret-change-me',
            store: new userSessionStore({
                db: this.#nabu,
                logger: this.#logger,
                sessionMaxAgeMs: config.janus.sessionMaxAgeMs,
            }),
            resave: false,
            saveUninitialized: true, // pre-auth sessions hold the CSRF token
            rolling: true,
            cookie: {
                httpOnly: true,
                secure: true, // app is HTTPS-only (server.mjs redirects HTTP -> HTTPS)
                sameSite: 'lax', // OAuth IdP redirects must return with the cookie
                maxAge: config.janus.sessionMaxAgeMs,
                path: config.baseDir || '/',
            },
        }));

        this.#controller = new controller({ app: this.#app, logger: this.#logger, database: this.#nabu });

        // JANUS owns /janus/* auth + account routes (login31.ejs is canonical UI; login3.ejs kept as fallback).
        this.#janus = new janus(this);

        // EmRE owns /emre/* employee record routes (emre1.ejs is the default
        // view; emre2.ejs is the dossier layout and emre3.ejs the card deck).
        this.#emre = new emre(this);

        // SESHAT (API-first) owns /api/v1/seshat/* and /res/:resourceId.
        this.#seshat = new seshat(this);

        this.#ready = true;

        this.#logger.info('Server initialized.');
    }

    // Methods
    run() {
        if (!this.#ready) {
            return;
        }

        this.#lifecycle.startRepl();
        void this.#init();
    }

    async #init() {
        // Check DBHOST *before* accepting traffic so connection problems
        // are the first thing in the CLI (previously the check ran after
        // "Secure server is running" and was easy to miss). The check is
        // time-boxed; on failure the server still starts (degraded) and
        // the health monitor keeps retrying in the background.
        await this.#nabu?.checkConnection();
        this.#nabu?.startHealthChecks();
        this.#server.start();
        this.#logger.info('Server is running.');
    }

    getDatabase(app) {
        return (app.app_name === config.shortname ? this.#nabu : null);
    }

    getLogger(app) {
        return (app.app_name === config.shortname ? this.#logger : null);
    }
    
    getController(app) {
        return (app.app_name === config.shortname ? this.#controller : null);
    }

    // Private methods
    #closeResources() {
        const closing = [];

        if (this.#server) {
            closing.push(this.#server.closeAll());
        }
        if (this.#nabu) {
            closing.push(this.#nabu.close());
        }

        return Promise.all(closing);
    }
}