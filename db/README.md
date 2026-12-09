# IHRMIS database — schema + seeds

## Source of truth

`.docsanddesign/DB-ERD.mwb` (MySQL Workbench model) is the **only** source of
truth for schema **and** seed rows:

- Schema (tables, columns, indexes, FKs, diagrams) lives in `document.mwb.xml`.
- Seed rows (entered via the Table Editor's **Inserts** tab) live in
  `@db/data.db` inside the same archive. `tools/mwb-edit.mjs` preserves that
  entry byte-for-byte on every write and reports row counts in
  `digest`/`wbcheck`; `apply` refuses to write output that lost seed rows.

Never hand-edit the SQL below — regenerate it.

Seed INSERTs are idempotent (`ON DUPLICATE KEY UPDATE`). The former
`src/tools/seed-janus.mjs` deploy seeder was retired 2026-10-13 (reference:
`tools/backups/seed-janus.mjs`); model rows are the only writer.
`Role_Permission` grant rows are intentionally NOT emitted here until
Permission seeding is finalized in the model — grants remain a manual deploy
step for now.

## Files

- `schema.sql` — full schema (262 tables, 450 FKs) + seed `INSERT`s, generated
  by `tools/mwb-ddl.mjs`. Self-contained: creates database `ihrmis`
  (utf8/utf8_general_ci), disables `FOREIGN_KEY_CHECKS` for the load.
- `README.md` — this file.

## Regenerate

```sh
node tools/mwb-ddl.mjs --mwb .docsanddesign/DB-ERD.mwb --out db/schema.sql
```

## Load (needs DB-admin credentials)

```sh
mysql -u root -p < db/schema.sql
```

Verify afterwards (expected values in parentheses):

```sql
SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA='ihrmis'; -- 262
SELECT COUNT(*) FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS WHERE CONSTRAINT_SCHEMA='ihrmis'; -- 450
SELECT * FROM ENUM_User_Status;      -- 7 rows
SELECT * FROM ENUM_User_Type;        -- 3 rows
SELECT * FROM ENUM_Auth_Provider;    -- 4 rows
```

Then create the least-privilege app user and export the `IHRMIS_MYSQL_*`
variables the app (`src/modules/config.mjs` mysql block) reads.

## Tool homes (do not merge)

- `tools/` (repo root) — zero-dependency model tooling: `mwb-edit.mjs`,
  `mwb-ddl.mjs`, `mwb-inserts.py` (needs only python3 stdlib).
- `src/tools/` — runtime-adjacent scripts needing `src/node_modules`.
  (Currently empty; the retired seeder used to live here.)

## Seed direction (agreed 2026-10-13 — seeder retired)

Model rows are canonical AND the only writer. `src/tools/seed-janus.mjs`
was retired and removed (reference copy: `tools/backups/seed-janus.mjs`);
the `seed:janus` npm script was removed with it.

- Enter ALL seed rows in the Workbench Inserts tab, **with explicit stable
  ids** (ENUMs already use 0-based ids; give Role/Permission explicit ids too,
  e.g. 1-5 — never leave AI PKs blank on seed rows, or reloads can't
  converge).
- `Role_Permission` grant rows can then also live in the model (they reference
  the fixed Role/Permission ids). Until they do, grants remain a manual step.
- `mwb-ddl` emits seed INSERTs idempotently (`ON DUPLICATE KEY UPDATE`),
  omitting blank AI-PK cells (auto-assign).

## Known approximations

- `DATETIME_F` model columns render as plain `DATETIME` (fractional
  precision is not tracked distinctly enough to emit `(fsp)`).
- `ON UPDATE CURRENT_TIMESTAMP` is folded into the column's default
  expression (GRT has no column-level ON UPDATE key); the emitted
  `DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP` is valid SQL.
