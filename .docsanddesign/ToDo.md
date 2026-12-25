# IHRMIS — To-Do

> Consolidated work items for the IHRMIS project. Single source of truth for
> what is outstanding, what was just finished, and what is being proposed for
> removal. Supersedes inline `TODO` comments in the source and the `TODO:`
> blocks that used to ride along in commit messages.
>
> **Maintained at the end of each development session**, by a single developer
> or by a group of human and/or agentic developers. Whoever closes out a
> session updates this file.

## How this list is maintained

- Checkboxes are the state: `[ ]` open, `[x]` done, `~~struck~~` removed.
- New items go under the priority they belong to, with enough context that
  someone picking this up cold knows where to start.
- Items that turn out to be done or obsolete are moved to **Completed** rather
  than silently deleted.
- Source-code `TODO` comments and commit-message `TODO:` blocks are written
  here instead. New inline `TODO` comments are not to be added.
- Short comments that explain the code beside them may stay in the source.
  Longer notes belong in `DevNotes.md`.

---

## P0 — Foundations (block every other item)

### Design the feature-suite tables in the model

Each suite needs its tables in the model before the schema is deployed — adding
them afterwards means migrating a live system. Design them now, so that one
deployment carries the complete schema. The build of each suite is tracked
under **P0 — Feature suites**.

- [x] **SESHAT** (resources/documents) — `Resource` lifecycle fields,
      `Resource_History` (metadata snapshots + one-file fallback),
      `Resource_Storage_Operation` cleanup queue, history/operation ENUMs;
      access interim: SYS_ADMIN + HRMO only
- [x] **Time and Attendance** — shifts, schedules, holiday calendar,
      attendance logs/day, leaves + ledger
- [x] **Workload Management** - workload, workload transactions
- [x] **Payroll** - compensation, benefits, taxation, loyalty incentive, step
      increment tracking (business-rules docs generated under
      `.docsanddesign/Business Rules/`; Payroll Officer consultation may still
      refine rules at build time)
- [x] **Case Registry** — cases, case documents, case parties, case history, case tags
- [x] **Tags** - tags and case tags, tables to be tagged (`Tag`, `Tag_Item`, `Case_Tag`)
- [x] **Log** — superseded by `User_Event` + `ENUM_User_Event_Type`, now placed
      on the `Log and Audit Data` diagram
- [x] **Proceedings** — proceedings, participant, participant messages and logs, minutes, documents
- [x] **Teams** - teams, team members, team roles (`Team`, `Team_Member`,
      `ENUM_Team_Role`, RSP/RR/PM/LD team junctions)

### Redesign of Position and Plantilla Item tables

- [x] Position-related tables
- [x] Plantilla item-related tables

### Fill in the ENUM descriptions

- [x] **All 743 ENUM seed descriptions filled** (404 NULLs at start of
      2026-12-11; filled in reviewed batches across 60 ENUM tables, plus the
      `ENUM_Leave_Status` duplicate-PK renumber). Sync to DBHOST via the
      idempotent `db/apply-enum-descriptions.sql`
- [ ] Cover any ENUM rows added by later model revisions

### Enter the RBAC seed rows

> Deferred by owner decision (2026-12-09) — login work comes first. Note the
> renames: `Right` → `Permission`, `Role_Right` → `Role_Permission`,
> `User_Right` → `User_Permission`. The Permission Matrix
> (`.docsanddesign/Business Rules/05-Permission-Matrix.md`) is the policy
> source, but its role labels (Employee, Supervisor, HR Officer, …) must be
> mapped to the model `Role` codes (`JOB_APPLICANT`, `EXT_USER`, `REG_EMP`,
> `HRMO`, `SYS_ADMIN`, `TOP_MGMT`) before seeding.

- [ ] `Permission` rows — **0 present** in generated DDL
- [ ] `Role_Permission` grant rows — **0 present**
- [ ] `User_Permission` rows — **0 present**
- [ ] Confirm final `Role` seed set (6 model rows exist today)
- [ ] Add the permissions each feature suite will need
- [ ] Clean up the 3 orphan GUID-keyed seed tables in `data.db` (78 rows,
      excluded from DDL): 51-row draft superseded by `ENUM_User_Event_Type`,
      25-row pay-component draft (source list for future
      `Payroll_Component` seeds), 2-row `Primary`/`Override` draft

### Provision the live database and app user

- [x] Regenerate `db/schema.sql` from the completed model (`fa2267e`)
- [x] Load it, and verify the table, FK and seed counts — **262 tables /
      449 FKs / 783 seed rows** loaded and verified live on DBHOST (861 rows
      in `data.db`; 78 orphan GUID rows excluded — see RBAC cleanup)
- [x] Create the least-privilege app user and export `IHRMIS_MYSQL_*`
      (done by owner during deployment; values live in the WEBHOST launch
      script / `src/.env`, never in git)
- [x] Wire the app's connection check green — `[DBHOST] Connection OK` at
      boot plus the transition-logging health monitor (intermittent drops
      are logged and recovered without restart)

---

## P0 — Authentication

> The finalized model (`b21103e`) and the Business Rules bundle
> (`.docsanddesign/Business Rules/05-Permission-Matrix.md`,
> `06-Event-Catalog.md`) are authoritative — code follows them. Table renames
> are already reflected in `src/modules/janus.mjs`: `User_Login` → `Auth_Email`,
> `Verification_Token` → `Security_Token`, `ENUM_OAuth_Provider` →
> `ENUM_Auth_Provider`, `Right` → `Permission`, `User_Right` →
> `User_Permission`, `Role_Right` → `Role_Permission`, `Log` → `User_Event`.
> **Current focus is login** (local email + OAuth); the rest follows in
> phases. RBAC seed finalization is deferred (see Foundations).

### Phase 1 — Login (current focus)

#### Wire the security middleware (installed, never imported)

- [x] `helmet` (tuned CSP), `express-session` + `User_Session` store
      (`src/modules/user-session-store.mjs`; memory fallback when DB is
      down), `express-rate-limit` on `POST /janus/login` — implemented,
      smoke-tested at boot (headers/cookie present)
- [x] CSRF protection — hand-rolled synchronizer token (`_csrf` hidden
      field in `login31.ejs`, validated on login/signup POSTs)
- Live test still pending: export `IHRMIS_SESSION_SECRET` +
      `IHRMIS_MYSQL_*`, run `db/verify-and-bootstrap.sql`, sign in

#### Implement login

- [x] **Email sign-in** — `argon2.verify` of `User.password_hash` joined via
      `Auth_Email`/`Email_Address` (verified addresses only); status +
      lockout (`failed_attempts`/`locked_until` per config) enforced;
      session regenerated and persisted to `User_Session`; remember-me
      persistence supported. Implemented; live test pending bootstrap
- [x] **OIDC** — Authorization Code + PKCE via `openid-client` (discovery,
      state/nonce, `hd` for Google, `tid` tenant check for MS365, ID-token
      validation via the library's JWKS). Implemented env-gated; blocked on
      IdP app registrations + MS365 tenant ID for the live test
- [x] **OAuth account handling** — `OAuth_Account` lookup by
      `(provider, subject)`, linking on verified institutional email
      (`linkOAuthAccount`), transactional first-sign-in creation
      (`Person`/`Email_Address`/`User`/`OAuth_Account`); provider ids from
      `ENUM_Auth_Provider` via `loadEnumMaps`
- [x] **Audit login events** — `User_Event` rows for `LOGIN_ATTEMPT`,
      `LOGIN_SUCCESS`, `LOGIN_FAILED`, `LOGOUT` (email + OAuth paths,
      incl. `OAUTH_LINKED`/`USER_CREATED`)

### Phase 2 — Account lifecycle and credentials

- [ ] **Signup / addUser / verifyUser** — `User` + `Auth_Email` +
      `Security_Token` (purpose via `ENUM_Security_Token_Purpose`); send the
      SMTP link
- [x] **Credentials** — `changePassword` (min. 8 chars, differs from current
      password; history checks deferred by owner decision), `addLogin`
      (max 3 alts, pending verification), `removeLogin`; account page at
      `/janus/account`. Implemented; live test pending WEBHOST restart
- [ ] **OAuth unlinking** — `requestUnlink`, `approveUnlink`
      (`Unlink_Request` + `ENUM_Unlink_Request_Status`)
- [ ] **Account lifecycle** — `setUserStatus` implemented (SYS_ADMIN-guarded
      route, session revocation); `mergeUsers` and `deleteUser` still open
- [ ] Add the missing `addDepEdUser`
- [ ] Replace the silent stubs with real errors

### Phase 3 — RBAC administration (after seed finalization)

- [ ] **RBAC** — `addRole`, `removeRole`, `assignRight` against `User_Role` /
      `User_Permission` (permission checks via `Role_Permission`)

### Fix the 3 known code nits

1. `approveUnlink` guard is vacuous — `UNLINK_STATUS.includes(approve ? 'approved' : 'rejected')` is always true
2. `verifyOAuthUser` double-gate rejects the `microsoft365` alias that `oAuthProviderId` accepts
3. `loadEnumMaps` derives a junk `not` → 0 key from `"Not specified"`

---

## P0 — Feature suites

The tables are in the finalized model (see **P0 — Foundations**); these are
the builds. Implementation specs: `.docsanddesign/Business Rules/`
(01 Business Rules, 02 Validation Rules, 03 Workflow Rules, 04 State
Transitions, 05 Permission Matrix, 06 Event Catalog).

- [ ] **SESHAT** (priority) — THOTH transport layer implemented (local
      driver live-tested; SMB + SSH `filehost-check-full` ops passed
      2026-12-16 on `@openinc/smb-client` / libsmbclient; empty-shard
      pruning done — opportunistic on delete + manual `filehost-prune
      [-dry]` REPL, live-verified; orphan-*file* reconciliation sweep
      deferred — see DevNotes 2026-12-16; SFTP full-exercise fixed
      2026-12-16 (shared-client disconnect on stream close)), 
      upload/download/update/delete API (E2E smoke passed
      2026-12-16), streaming `/res/:id`, cleanup worker over
      `Resource_Storage_Operation`, temporary test panel on the main
      view; document-request workflows last
- [ ] **Employee Records (EmRE)** (priority) — real employee data loader,
      search page, layouts bound to live DB rows *(2026-12-23: loader +
      search page + JSON API implemented (`emre-loader.mjs`, bound
      `emre.ejs`, `/emre/search` employees-only); verified against live
      DBHOST records and EJS render — pending HRMO live spot-check after
      app restart)*
      *(2026-12-25 owner spot-check: done — unknown empno → 404; search
      total 173 (23 rows at offset 150); Geo view edits in `emre.ejs`
      (height/weight units in values, Parents before Spouse, `-`/`present`
      placeholders) pending his commit; non-HRMO 403/sign-out check still
      pending a non-HRMO test account — see DevNotes 2026-12-25)*
  - [ ] **HIGH priority — date display format in the Employee Record view:**
        `dd/mm/yyyy` (CSC Form 212 format) everywhere except birthdate
        (`MMMM d, yyyy`) and Service Record dates (`mm/dd/yyyy`, current
        practice; policy may redefine later). Reformatting in the view, NOT
        the EmRE API — Geo handles this later himself
  - [ ] Medium: Identification section — enumerate ID types dynamically
        instead of hard-coded lines: CSC Form 212/PDS ID types first (blank
        placeholders for missing), then other available ID types — Geo
        handles later himself (ATTN: Geo in DevNotes 2026-12-25)
  - [ ] Medium: show a “No Data” message in Parents, Spouse, and Children
        when nothing was retrieved, instead of empty fields/tables — Geo
        handles later himself
  - [ ] Medium: Service Record salary movements — split `Incumbency` records
        so salary steps related to `Salary_Schedule` entries are recorded
  - [ ] Medium: demo data for empno 00000008 — add Job_Description duties for
        the Education Program Supervisor template (currently blank: dataset
        seeds duties only for Teacher I + AO I); concurrent designation TORs
        display alongside original-position duties, not instead of them
  - [ ] Medium: exclude designation incumbencies from the Service Record
        (loader currently includes them); designations belong in the
        Designation/TOR section only
  - [ ] Medium: link spouse (and parents/children) to `Person` records —
        spouse is a separate person; stop relying on `Person.spouse_name`
  - [ ] Low: COS/JO engagements are not appointments and must not appear in
        the Service Record; revisit COS/JO datasets accordingly
  - [ ] Low: fix empno 00000001 start-date inconsistency in the testdata
        bundles + live DB (Incumbency 2023-06-01 vs Work_Experience
        2023-06-05 = assumption date — generator artifact, see DevNotes
        2026-12-25)
  - [ ] Low: verify EmRE non-HRMO 403 + sign-out behaviour — needs a
        non-HRMO test account, to be added by Geo
- [x] **EmRE view guard** (HIGH priority) — `/ihrmis/emre/view/:empno`
      signed-out → Sign In with returnTo; non-HRMO/SYS_ADMIN → 403;
      fails closed (2026-12-17, `3391699`)
- [ ] **Test data — fictional personal/employee records** (HIGH priority)
      — create fictional person/employee dataset (with Copilot-Phyllis
      assistance); no real PII in the repo *(2026-12-18: brief at
      `db/for_review/EmRE-test-data-brief.md` reviewed with Phyllis —
      accepted as working spec: 15 employees + reference fixtures,
      deliverables 01-fixtures / 02-employees / 03-pds / 04-validation
      SQL + README; eligibility base codes seeded 2026-12-18
      (0/100/101/500/501/600/1000; profession-specific RA 1080 codes
      pending); open decisions: fictional salary fixtures, deferral
      of unsupported fields)*
- [ ] **Test data — organizational dataset** (HIGH priority) — compile
      actual test organizational data (org units, plantilla items,
      positions, stations, etc.) matching the fictional personal data
      *(2026-12-17: orgs/schools/positions/PPST/QS drafts cleaned +
      load-verified in `db/for_review/cleaned/` (consolidated
      `00-import-all.sql`) — see its README; 2026-12-18: imported into
      DBHOST via `00-import-all.sql` after backup, post-import counts
      verified — 39 orgs, 33 schools (4 IUs), 61 positions, 244 QS,
      PPST 7/37/148, no duplicates/orphans; plantilla/station data
      still to compile)*
- [ ] **Import test dataset into the database** (HIGH priority) — load
      both datasets into DBHOST via the model/insert tooling so EmRE
      loader/search can bind to live rows *(2026-12-18: organizational
      reference dataset imported; fictional personal/employee dataset
      pending its production)*
- [ ] **EmRE data standards** (HIGH priority) — define/standardize EmRE
      data entry conventions (formats, code lists, required fields)
      before real records are encoded
- [ ] **Time and Attendance** — module and views (lowered priority
      2026-12-14: Business Rules specs incomplete for HRM processes)
- [ ] **Workload Management** — module and views
- [ ] **Payroll** — module and views (compensation, billing, remittance,
      step increments)
- [ ] **Employee Discipline / Case Registry** — module and views
- [ ] **Proceedings** — module and views
- [ ] **Teams / Tags** — module and views (as needed by the suites above)
- [ ] Extend the Business Rules bundle to cover the HRM processes it does not
      yet cover (noted in `b21103e`)

### Module naming + portability (low priority — unless a stumbling block to
the main-view design pick)

- [ ] **Rename modules to the naming theme** — `server`, `lifecycle`,
      `user-session-store`, `config`, and `controller` modules → thematic
      names consistent with ARGUS/NABU/JANUS/SESHAT/THOTH
- [ ] **Make modules portable** (transferable to other projects without
      modification; may entail moving configuration/control variables into
      `config.mjs` and some code into `ihrmis`/`controller`):
  - [ ] **ARGUS** — logging
  - [ ] **SESHAT/THOTH** — digital resource manager (independent of NABU
        and other modules)
  - [ ] **NABU** — database manager (with SESHAT/THOTH as dependencies)
  - [ ] **JANUS** — shall eventually become a minimalistic OAuth provider
- [ ] **Linux/Windows web-host portability audit** — audit the codebase
      (paths, native deps, shell assumptions) so modules run on either OS
- [ ] **`tools/setup-dbhost.mjs`** — assist the system admin in setting up
      the database host machine (DBHOST counterpart to `setup-filehost.mjs`)

---

## P1 — Engineering hygiene

- [ ] A real test runner — the `test` script (`node ihrmis-server.mjs && exit 0`) can never fail
- [ ] Linter and formatter
- [ ] CI workflow
- [ ] `dotenv` + `.env.example` — configuration is export-only today
- [ ] Root `README.md` with setup instructions
- [x] Correct the stale counts in `db/README.md` — now **262 tables / 449 FKs /
      861 seed rows** (783 emitted to DDL)
- [ ] Sitemap for the `emre3` card deck: the card body scrolls internally, which is awkward for printing
- [ ] `emre3` spine labels are abbreviated ("Job", "Eligibility") to keep the vertical strips short
- [ ] Add warnings about using SSH as a fallback storage driver

---

## Backlog

- [ ] Low: archive the `emre1`/`emre2`/`emre3` reference views and their
      sample routes — reference code only, not to be developed further
      (owner decision 2026-12-25)
- [ ] Low: OAuth silent re-login confuses users after IHRMIS logout (IdP
      session persists, no prompt). Options: `prompt=select_account` on the
      authorization request, or an interstitial notice before redirect.
- [ ] Low: After an OAuth user signs out of IHRMIS, warn that they remain
      signed in at Google/Microsoft (with IdP sign-out links). Federated
      RP-initiated logout only if ever required.
- [ ] Convert the `ENUM_*` tables to native MySQL `ENUM` types (at minimum the
      three auth ones, possibly all)

---

## Completed (retained for reference)

- [x] Finalize the database model design — 262 tables / 450 FKs / 22 diagrams
      (`b21103e`), incl. Payroll, Tags, Teams, Case Registry, Proceedings,
      Workforce/Workload, auth/RBAC redesign, and system/user settings
- [x] Place `User_Event` + `ENUM_User_Event_Type` on the `Log and Audit Data`
      diagram; regenerate `db/schema.sql` (`fa2267e`)
- [x] Consolidate the color themes into a shared theme layer — `themes.css`
- [x] Add the dossier and card-deck employee record layouts
- [x] Wire the EmRE module to serve the layouts it owns
- [x] Unify the Role codes in code (`SEED_ROLES` + `TOP_MGMT`) with the model rows
- [x] Finish the EmRE tabbed view; browser-check `login31` and `emre1` at desktop and narrow widths
