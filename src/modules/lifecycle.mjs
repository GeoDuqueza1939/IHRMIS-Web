import readline from 'readline';

export default class lifecycle {
    // Fields
    #logger = null;
    #closeAll = null;
    #dbCheck = null;
    #filehostCheck = null;
    #storagePrune = null;
    #consoleInterface = null;
    #isShuttingDown = false;

    // Constructor
    constructor({ logger, closeAll, dbCheck = null, filehostCheck = null, storagePrune = null }) {
        this.#logger = logger;
        this.#closeAll = closeAll;
        this.#dbCheck = dbCheck;
        this.#filehostCheck = filehostCheck;
        this.#storagePrune = storagePrune;
        this.#registerShutdownHandlers();
    }

    // Methods
    startRepl() {
        this.#logger.info('Configuring Console Controls...');

        this.#consoleInterface = readline.createInterface({
            input: process.stdin,
            output: process.stdout
        });

        // add new console commands here
        this.#consoleInterface.on('line', (input) => {
            switch (input.trim().toLowerCase()) {
                case 'status':
                    // do not use #logger to avoid overwriting latest status
                    console.log(`\nLatest server status: ${this.#logger.getLastStatus()}\n`);
                    break;
                case 'help':
                    this.#logger.info("Showing help...");

                    console.log('\nAvailable commands:\n'
                        + '  status            - Show the latest server status.\n'
                        + '  dbcheck           - Ping DBHOST and show its health status.\n'
                        + '  filehost-check    - Lightweight THOTH/FILEHOST storage check (no writes).\n'
                        + '  filehost-check-full - Full THOTH diagnostic (isolated write/read/copy/edit/rename/delete tests).\n'
                        + '  filehost-prune      - Delete empty THOTH shard directories (SYS_ADMIN maintenance).\n'
                        + '  filehost-prune-dry  - Report empty THOTH shard directories without deleting.\n'
                        + '  help              - Show this help message.\n'
                        + '  exit              - Exit the application.\n');
                    break;
                case 'filehost-check':
                case 'filehost-check-full': {
                    if (this.#isShuttingDown) {
                        console.log('\n[THOTH] skipped — server is shutting down\n');
                        break;
                    }
                    const full = input.trim().toLowerCase() === 'filehost-check-full';
                    void (async () => {
                        try {
                            console.log(`\n[THOTH] running ${full ? 'full ' : ''}check…`);
                            let streamed = false;
                            const lines = await this.#filehostCheck?.(full, (line) => {
                                streamed = true;
                                console.log(line);
                            });
                            if (!streamed) {
                                for (const line of lines || []) console.log(line);
                                if (!lines?.length) console.log('\n[THOTH] no storage check configured\n');
                            }
                        } catch (err) {
                            console.log(`\n[THOTH] check failed: ${err.message}\n`);
                        }
                    })();
                    break;
                }
                case 'filehost-prune':
                case 'filehost-prune-dry': {
                    if (this.#isShuttingDown) {
                        console.log('\n[THOTH] skipped — server is shutting down\n');
                        break;
                    }
                    const dryRun = input.trim().toLowerCase() === 'filehost-prune-dry';
                    void (async () => {
                        try {
                            console.log(`\n[THOTH] running prune${dryRun ? ' (dry-run)' : ''}…`);
                            let streamed = false;
                            const lines = await this.#storagePrune?.(dryRun, (line) => {
                                streamed = true;
                                console.log(line);
                            });
                            if (!streamed) {
                                for (const line of lines || []) console.log(line);
                                if (!lines?.length) console.log('\n[THOTH] no storage prune configured\n');
                            }
                        } catch (err) {
                            console.log(`\n[THOTH] prune failed: ${err.message}\n`);
                        }
                    })();
                    break;
                }
                case 'dbcheck': {
                    if (this.#isShuttingDown) {
                        console.log('\n[DBHOST] skipped — server is shutting down\n');
                        break;
                    }
                    // Live ping via callback; console.log like `status` so
                    // the logger doesn't overwrite the REPL prompt line.
                    void (async () => {
                        let result = null;
                        try {
                            result = await this.#dbCheck?.();
                        } catch (err) {
                            result = { ok: false, error: err };
                        }
                        console.log(result?.ok
                            ? `\n[DBHOST] OK — ping ${result.latencyMs} ms\n`
                            : `\n[DBHOST] FAILED — ${result?.error?.message || 'health check unavailable'}\n`);
                    })();
                    break;
                }
                case 'exit':
                    this.#logger.info('Exiting the application...');
                    this.shutdown(0);
                    break;
                default:
                    this.#logger.warn(`Unknown command: ${input}`);
                    break;
            }
        });
    }

    async shutdown(exitCode = 0) {
        if (this.#isShuttingDown) {
            return;
        }
        this.#isShuttingDown = true;

        if (this.#consoleInterface) {
            this.#consoleInterface.close();
        }

        try {
            if (this.#closeAll) {
                await this.#closeAll();
            }
            this.#logger.info('Server shutting down gracefully.');
            await this.#logger.close();
        } catch (err) {
            this.#logger.error(`Error during shutdown: ${err?.message ?? String(err)}`);
            exitCode = 1;
        } finally {
            // Do not rely on the event loop draining on its own: live
            // keep-alive sockets, pool timers, or a TTY stdin can keep it
            // alive indefinitely after cleanup finished (the `exit`
            // command appeared to do nothing). Give pending log writes a
            // brief tick to flush, then exit explicitly.
            process.exitCode = exitCode;
            // Keep the timer referenced: after libsmbclient use, natural
            // event-loop drain can segfault in koffi teardown; the explicit
            // process.exit above preempts it (verified on WEBHOST).
            setTimeout(() => process.exit(exitCode), 50);
        }
    }

    // Private methods
    #registerShutdownHandlers() {
        process.on('SIGINT', () => {
            this.#logger.warn('Received SIGINT - shutting down...');
            this.shutdown(0);
        });

        process.on('SIGTERM', () => {
            this.#logger.warn('Received SIGTERM - shutting down...');
            this.shutdown(0);
        });

        process.on('uncaughtException', (err) => {
            this.#logger.error(`Uncaught exception: ${err?.message ?? String(err)}`);
            this.shutdown(1);
        });

        process.on('unhandledRejection', (reason) => {
            const message = reason instanceof Error ? reason.message : String(reason);
            this.#logger.error(`Unhandled promise rejection: ${message}`);
            this.shutdown(1);
        });
    }
}