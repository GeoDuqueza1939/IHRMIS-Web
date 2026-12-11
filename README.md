# IHRMIS-Web

Integrated Human Resource Management Information System (IHRMIS) for DepEd
Sto. Tomas City — CSC PRIME-HRM-aligned recruitment, performance,
learning & development, rewards & recognition, workforce, workload,
payroll, and case-management support.

The MySQL Workbench model (`.docsanddesign/DB-ERD.mwb`) is the **single
source of truth** for schema and seed data. `db/schema.sql` is generated
from it — never hand-edit it; regenerate with `tools/mwb-ddl.mjs`.

## Prerequisites

- Node.js 22+ (developed on Node 26) and npm
- MariaDB 10.6+ / MySQL 8 (server may run on a separate host — "DBHOST")
- TLS certificate/key for the HTTPS listener (`/etc/ihrmis/tls/` by default,
  override with `IHRMIS_SECURE_PATH`)

## Database setup

1. Create the database and a least-privilege app user (DDL rights are not
   needed by the app):
   ```sql
   CREATE DATABASE IF NOT EXISTS `IHRMIS` CHARACTER SET utf8 COLLATE utf8_general_ci;
   CREATE USER '<app-user>'@'%' IDENTIFIED BY '<strong-password>';
   GRANT SELECT, INSERT, UPDATE, DELETE ON `IHRMIS`.* TO '<app-user>'@'%';
   ```
2. Load the schema + seeds (SQL Editor → Execute All in Workbench, or CLI):
   ```sh
   mariadb -u root -p < db/schema.sql
   ```
   Expected: 262 tables, 449 FKs, 783 seed rows.
3. See `db/README.md` for regeneration and verification queries.

## App configuration

Copy `src/.env.example` to `src/.env` and fill in real values (never commit
`src/.env`). Real environment variables take precedence over the file, so
the launch script may also export them directly. Key variables:

- `IHRMIS_MYSQL_HOST/PORT/USER/PASSWORD/DATABASE` (default database `IHRMIS`)
- `IHRMIS_SESSION_SECRET` — long random secret, keep stable across restarts
- `IHRMIS_GOOGLE_CLIENT_ID/SECRET`, `IHRMIS_MS_CLIENT_ID/SECRET/TENANT` (OIDC)

## Run

```sh
cd src
npm install
npm start          # HTTPS on 8443 (HTTP 3000 redirects), base path /ihrmis
npm test           # JANUS helper smoke tests (node --test)
```

At the server CLI: `status` (last log), `dbcheck` (live DBHOST ping),
`help`, `exit` (graceful shutdown). Boot prints `[DBHOST] Connection OK`
or a `FAILED` banner *before* the server starts listening; a background
monitor logs only lost/restored transitions.

Sign-in: DepEd accounts use Google/Microsoft 365 OAuth; applicants and
non-DepEd users use email + password (Phase 2a account page at
`/ihrmis/janus/account`).

## Layout

- `src/` — app (`ihrmis-server.mjs` entry, `src/modules/`, views, public assets)
- `db/` — generated `schema.sql`, operator SQL scripts, `README.md`
- `tools/` — zero-dependency MWB model tooling (`mwb-edit.mjs`, `mwb-ddl.mjs`, `mwb-inserts.py`)
- `.docsanddesign/` — the MWB model, developer notes (`DevNotes.md`),
  task list (`ToDo.md`), and the Business Rules specification bundle

Project milestones: `.docsanddesign/Milestones.md`.
