import crypto from 'crypto';
import express from 'express';
import config from './config.mjs';

export default class controller {
    // Fields
    #logger = null;
    #app = null;
    #router = null;
    #database = null;

    // Constructor
    constructor({ app, logger, database = null }) {
        this.#logger = logger;
        this.#app = app;
        this.#database = database;
        this.#setupRoutes();
    }

    // Private methods
    #setupRoutes() {
        // create a router for handling routes
        this.#router = express.Router();

        // define routes
        // HRMO main console (Design 2). Mock HRM data is defined in-view
        // for now; real data binding arrives with the EmRE loader.
        this.#router.get(config.baseDir, (req, res) => {
            this.#logger.info(`${req.method} ${req.url}`);
            if (!req.session?.userId) {
                const back = encodeURIComponent(req.originalUrl || `${config.baseDir}/`);
                return res.redirect(`${config.baseDir}/login?returnTo=${back}`);
            }
            if (req.session && !req.session.csrfToken) {
                req.session.csrfToken = crypto.randomBytes(32).toString('hex');
            }
            res.render('main', {
                baseDir: config.baseDir, name: '',
                isSignedIn: !!req.session?.userId,
                email: req.session?.email || '',
                csrfToken: req.session?.csrfToken || '',
            });
        });

        this.#setupSSPRoutes();
        this.#setupEmreRoutes(); // employee record views for iframes

        // TEMP ROUTES
        this.#setupTestRoutes();
        // TEMP ROUTES

        // use defined routes
        this.#app.use(this.#router);
        
        // 404 handler
        this.#app.use((req, res) => {
            const friendlyErrorMessage = 'The page you are looking for could not be found.';
            res.status(404).render('error', { baseDir: config.baseDir, message: friendlyErrorMessage, statusCode: 404, app_name: config.shortname });
            this.#logger.warn(`404 Not Found: ${req.method} ${req.url}`);
        });

        // Error handling middleware
        this.#app.use((err, req, res, next) => {
            const statusCode = err?.statusCode ?? err?.status ?? 500;
            const errorMessage = `Unhandled error: ${err?.message ?? String(err)}`;
            const friendlyErrorMessage = 'An unexpected error occurred.';
            this.#showErrorPage(err, friendlyErrorMessage, errorMessage, res, statusCode);
        });
    }

    // #setupJanusRoutes() {
    //     const urls = {
    //         janus: `${config.baseDir}/janus`,
    //         login: `${config.baseDir}/janus/login`,
    //     };

    //     const renderLogin = (req, res) => {
    //         this.#logger.info("Loading login page...");
    //         res.render('login31', { baseDir: config.baseDir, username: req.body?.username, password: req.body?.password, });
    //     };

    //     this.#router.get(urls.login, renderLogin);
    //     this.#router.post(urls.login, renderLogin);
    // }

    #setupSSPRoutes() {
        const url = `${config.baseDir}/aurora`;
        const render = (req, res) => {
            this.#logger.info(`${req.method} ${req.url}`);
            res.render('ssp', { baseDir: config.baseDir });
        };
        this.#router.get(url, render);
        this.#router.post(url, render);

        const accountUrl = `${url}/myaccount`;
        const renderAccount = (req, res) => {
            this.#logger.info(`${req.method} ${req.url}`);
            if (!req.session?.userId) {
                const back = encodeURIComponent(req.originalUrl || accountUrl);
                return res.redirect(`${config.baseDir}/login?returnTo=${back}`);
            }
            return res.redirect(`${config.baseDir}/janus/account`);
        };
        this.#router.get(accountUrl, renderAccount);
        this.#router.post(accountUrl, renderAccount);
    }

    /** Lists the caller's active role codes via NABU (empty on any failure). */
    async #userRoles(userId) {
        if (!this.#database || userId == null) return [];
        try {
            const [rows] = await this.#database.query(
                'SELECT r.`code` FROM `User_Role` ur JOIN `Role` r ON r.`roleId` = ur.`roleId` '
                + 'WHERE ur.`userId` = ? AND ur.`revoked_on` IS NULL '
                + 'AND (ur.`effective_until` IS NULL OR ur.`effective_until` > NOW())',
                [userId],
            );
            return (rows || []).map((r) => r.code);
        } catch (err) {
            this.#logger?.warn(`EmRE guard role check failed: ${err.message}`);
            return [];
        }
    }

    #setupEmreRoutes() {
        const url = `${config.baseDir}/emre/view`;
        const render = async (req, res) => {
            this.#logger.info(`${req.method} ${req.url}`);
            // Guard: signed-out -> login (with returnTo); signed-in without
            // an HRMO/SYS_ADMIN role -> 403. (Permission-based RBAC later.)
            if (!req.session?.userId) {
                const back = encodeURIComponent(req.originalUrl || `${url}/${req.params.empno}`);
                return res.redirect(`${config.baseDir}/login?returnTo=${back}`);
            }
            const roles = await this.#userRoles(req.session.userId);
            if (!roles.includes('SYS_ADMIN') && !roles.includes('HRMO')) {
                return res.status(403).render('error', {
                    baseDir: config.baseDir, app_name: config.shortname, statusCode: 403,
                    message: 'Access to employee records is limited to HRMO personnel.',
                });
            }
            // employee binding (loader) comes with EmRE; the view tolerates
            // an undefined employee and shows placeholder data meanwhile.
            return res.render('emre', { baseDir: config.baseDir, empno: req.params.empno, employee: undefined });
        };
        this.#router.get(`${url}/:empno`, render);
        this.#router.post(`${url}/:empno`, render);
    }

    // TEMPORARY TEST ROUTES : BEGIN
    #setupTestRoutes() {
        const urlTest = `${config.baseDir}/test`;
        const urlSample = {
            login: `${config.baseDir}/test/login`,
            ssp: `${config.baseDir}/test/ssp`,
            main: `${config.baseDir}/test/main`,
            emre: `${config.baseDir}/test/emre`,
        };

        // login sample layouts
        const loginDesigns = [1, 2, 3, 4, 31];

        const renderLogin = (req, res) => {
            console.log(`login${req.params.id}`);
            console.log(JSON.stringify(req.params));
            if (loginDesigns.includes(parseInt(req.params.id))) {
                res.render(`login${req.params.id}`, { baseDir: config.baseDir, username: req.body?.username || '', password: req.body?.password || '' });
            }
            else {
                res.status(404).render('error', { baseDir: config.baseDir, message: 'Login page not found.', statusCode: 404, app_name: config.shortname });
                return;
            }
        }

        this.#router.get(`${urlSample.login}/:id`, renderLogin);
        this.#router.post(`${urlSample.login}/:id`, renderLogin);
        this.#router.get(urlSample.login, this.#sampleLayoutViewer("Login", loginDesigns, urlSample.login));

        // SSP sample layouts
        const sspDesigns = [1, 2, 3, 4];

        const renderSSP = (req, res) => {
            if (sspDesigns.includes(parseInt(req.params.id))) {
                res.render(`ssp${req.params.id}`, { baseDir: config.baseDir });
            }
            else {
                res.status(404).render('error', { baseDir: config.baseDir, message: 'Self-Service Portal page not found.', statusCode: 404, app_name: config.shortname });
                return;
            }
        };

        this.#router.get(`${urlSample.ssp}/:id`, renderSSP);
        this.#router.post(`${urlSample.ssp}/:id`, renderSSP);
        this.#router.get(urlSample.ssp, this.#sampleLayoutViewer("SSP", sspDesigns, urlSample.ssp));

        // main sample layouts
        const mainDesigns = [1, 2, 3];

        const renderMainById = (req, res) => {
            if (mainDesigns.includes(parseInt(req.params.id))) {
                res.render(`main${req.params.id}`, { baseDir: config.baseDir });
            }
            else {
                res.status(404).render('error', { baseDir: config.baseDir, message: 'HRMO main page not found.', statusCode: 404, app_name: config.shortname });
                return;
            }
        };

        this.#router.get(`${urlSample.main}/:id`, renderMainById);
        this.#router.post(`${urlSample.main}/:id`, renderMainById);
        this.#router.get(urlSample.main, this.#sampleLayoutViewer("Main", mainDesigns, urlSample.main));

        const emreDesigns = [1, 2, 3];

        const renderEmREById = (req, res) => {
            if (emreDesigns.includes(parseInt(req.params.id))) {
                res.render(`emre${req.params.id}`, { baseDir: config.baseDir });
            }
            else {
                res.status(404).render('error', { baseDir: config.baseDir, message: 'EmRE Viewer page not found.', statusCode: 404, app_name: config.shortname });
                return;
            }
        };

        this.#router.get(`${urlSample.emre}/:id`, renderEmREById);
        this.#router.post(`${urlSample.emre}/:id`, renderEmREById);
        this.#router.get(urlSample.emre, this.#sampleLayoutViewer("EmRE", emreDesigns, urlSample.emre));

        // test page
        const renderTest = (req, res) => {
            res.render('test', { baseDir: config.baseDir, testdata: req, urls: JSON.stringify(urlSample), });
        }
        this.#router.get(urlTest, renderTest);
        this.#router.post(urlTest, renderTest);
    }
    // TEMPORARY TEST ROUTES : END

    #showErrorPage(err, friendlyErrorMessage, consoleErrorMessage, res, statusCode = 0) {
        statusCode = (statusCode === 0 ? ((err && err.statusCode) || 500) : statusCode);
        this.#logger.error(consoleErrorMessage);
        res.status(statusCode).render('error', { baseDir: config.baseDir, message: friendlyErrorMessage, statusCode, app_name: config.shortname });
    }

    #sampleLayoutViewer(sampleLayoutName, sampleLayoutIds, url) {
        return (req, res) => {
            res.render('testsample', { sampleLayoutName, sampleLayoutIds, url });
        };
    }

    addCustomRoute(method, url, renderFunc) {
        if (typeof method === 'string' && typeof url === 'string' && typeof renderFunc === 'function'
            && ['get', 'post', 'put', 'patch', 'delete'].includes(method.toLowerCase())) {
            this.#router[method.toLowerCase()](url, renderFunc);
        }
    }
}