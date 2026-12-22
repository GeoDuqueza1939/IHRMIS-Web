# Cleaned import bundle — organizational / position / PPST / QS reference data

Cleaned 2026-12-17 from the drafts in `db/for_review/` (originals
untouched). Audited against the current model
(`.docsanddesign/DB-ERD.mwb` → `db/schema.sql`, 268 tables / 460 FKs),
independently reviewed, and load-tested end-to-end on a throwaway
MariaDB instance seeded from `schema.sql` — the consolidated file below
runs clean **and** a second time (idempotent). See “Verification” and
“Post-review patch” below.

## Import (DBHOST, Workbench SQL Editor — Execute All)

**Preferred: `00-import-all.sql`** — the four scripts below concatenated
in order (01 → 02 → 03 → 04) with a single `USE`. Import in one go.

| # | File | Contents | Expected result |
|---|------|----------|-----------------|
| 1 | `01.sql` | DepEd → Region IV-A → SDO structure, SDO address/contacts, PPST domains/strands, 61 Position templates (`position_usage_type=0`) | 6 orgs, 7 domains, 37 strands, 61 positions |
| 2 | `02.sql` | 33 Sto. Tomas schools (+ their Organization rows) linked via `School` | 33 schools, 4 implementing units |
| 3 | `03.sql` | PPST career stages + 148 indicators (7 domains / 37 strands / 4 stages) | 148 indicators (37 per stage) |
| 4 | `04.sql` | 244 Qualification Standards (4 per template: Education/Training/Experience/Eligibility) | 244 QS rows, 4 per position |

Prerequisites: current schema (incl. `School` conversion and nullable
`Duty.ppst_indicator`) plus the model ENUM seeds. Total after import:
39 organizations, 33 schools, 61 positions, 244 QS, 7/37/148 PPST.

## Cleanup decisions (material changes)

1. **01.sql strand IDs normalized** `1.1000 → 1.1`, `2.1000 → 2.1`, … to match
   03.sql and the `DECIMAL(18,4)` strand key (importing both files as-is
   would have created **74** strand rows — the same strand twice — and the
   indicators would have bound to the 03.sql copies only).
2. **Eight 01-only templates excluded** (per project decision): Information
   Technology Officer IV–V, Legal Officer I–III, Project Officer I–III
   (the latter reportedly replaced by Planning Officer I–III).
3. **Ten missing templates added** as category-4 (Non-Teaching,
   Non-General Services) templates — Attorney I–V, Legal Assistant I–II,
   Planning Officer I–III — because 04.sql QS references them; without
   them the QS inserts silently no-op. Bundles now agree exactly:
   **61 templates = 61 QS titles, 4 QS each**.
4. **04.sql wording fixes:** “1 years” → “1 year of” (×2); removed the
   self-referential “education increment code 1 is provisional…” sentence;
   “confirm parenthetical assignment” → “parenthetical assignment to
   confirm”; dropped the leftover “SUBJECT TO VALIDATION” shouting in
   citations; vacancy labels in QS citations normalized to plain source
   labels (URL kept).
5. **02.sql:** header updated to current `School` schema; otherwise
   unchanged — its preflight procedure, conflict checks, and
   do-not-overwrite semantics were already sound.
6. **01.sql ⇄ 03.sql overlap is safe:** domains/strands are byte-identical
   after normalization (03.sql is the fuller file); both use
   `ON DUPLICATE KEY UPDATE`, so running both converges with no duplicates.

## Audit findings against `schema.sql` (no schema changes required)

- All referenced ENUM codes exist in the model seeds: org levels
  (DepEd 3, Region 5, Division 6, School 8), org types (1/2/4),
  Location type 0, Phone type 1 (Landline) — note the scripts’ `(02)/(043)`
  numbers correctly use 1, not 0 (Mobile), Position categories 1–5,
  engagement 1 (Appointment), fund source 0 (None), salary period 6
  (month), status 0 (Active, `reference_use=1`), usage 0 (Template),
  QS types 1–4, career stages 1–4.
- No unique constraints exist on natural keys (`org_name`, phone/email,
  position title) — the scripts’ `NOT EXISTS` guards are therefore
  load-bearing; keep them.
- Length limits respected (position titles ≤ 100 chars; QS descriptions
  are `LONGTEXT`).
- **Remaining review items (data semantics, not structure):**
  - `04.sql` header still flags review-before-scoring: some QS rows cite
    “second draft” profiles and one Administrative Aide rows still say
    “parenthetical assignment to confirm.” These were left as-is (source
    truth questions for project review, not cleanup).
  - `qs_level` semantics follow the model comment (education increment /
    training hours-code / experience years-code / eligibility unmapped=0);
    type-4 rows use 0 = unmapped, per the file header. Scoring logic must
    not treat 0 as a failing score.
  - Principal I–IV templates renamed to School Principal I–IV
    (approved migration 2026-12-22; this bundle amended accordingly —
    QS rows link by positionId and are unaffected).
  - `02.sql` school `level` values (ELEM/JHS/SHS) land in
    `org_description` text only; consider a structured column later if
    reporting needs it.

## Post-review patch (2026-12-17, independent audit B1–B5 + re-audit)

- **Master’s = 21 confirmed by design:** education `qs_level` is an
  increment-scale code (per `RSP_Increment_Level` semantics), not an
  `ENUM_Educ_Level` id — the scale weighs earned Master’s/Doctor’s units,
  so 21 is intentionally *not* Bachelor’s (6) + 1. Training/experience
  likewise use periodic-time increment bands. Header documentation now
  states this explicitly; values unchanged.
- **B3 completed:** the conflict *report* was replaced by a candidate-aware
  fail-fast preflight (`_qs_conflict_preflight` over an embedded
  `_qs_candidates` temp table built from the 244 inserts): it aborts if an
  existing standard QS differs from its candidate in **wording or numeric
  level** (NULL-safe comparison), or if multiple standards already exist
  for one position+type. Exact matches pass (re-runs unaffected);
  nothing is overwritten. (Level comparison added after the second
  independent review; tampering only `qs_level` now aborts, verified.)
- **B5 completed:** prerequisite assertions now use count-distinct
  comparisons per required group and additionally cover
  `ENUM_Org_Level` 8 / `ENUM_Org_Type` 4 (Section 2), `ENUM_QS_Type`
  1–4 (Section 4), and `ENUM_Teacher_Career_Stage` 1–4 (Section 3).

## Earlier post-review patch (2026-12-17, B1–B5 first pass)

- **B1 education levels corrected** to the `ENUM_Educ_Level` scale:
  Aide I=1 (Read/Write), Aide II=2, Assistant IV=2 (Elementary Graduate),
  Aide V=5 (2 Years in College), Aide III/IV/VI + Assistant I/II/III/V/VI=4
  (lowest OR-pathway = SHS/HS Graduate; full text preserved in
  `qs_description`). The leftover “provisional increment code” sentence
  in Aide II was also removed. Bachelor’s=6 / Master’s=21 rows were
  already consistent with the file’s baseline-code convention and are
  unchanged (type-2/3 codes likewise untouched).
- **B2 school ambiguity:** 02.sql preflight now also rejects duplicate
  organization names for a school and any existing `School` row with
  NULL `orgId`; the link insert no longer uses `MIN(orgId)` (at most one
  org per name can pass preflight).
- **B3 QS collision handling unified:** all 244 guards now use
  exact-description matching (previously 128 exact-desc + 116
  any-standard). Differently-worded existing standards are therefore
  **skipped, not duplicated** — run the conflict report in 04.sql before
  importing into a non-empty database and resolve wording differences
  deliberately.
- **B4 fail-fast preflights:** 04.sql aborts (SIGNAL) unless exactly one
  template exists per expected title with `position_usage_type=0`
  (missing or duplicate → stop); 01.sql asserts the required ENUM seeds
  before inserting.
- **B5 prerequisites enforced** in 01.sql (ENUM_Org_Level/Type,
  Location/Phone types, Position category/usage/engagement/fund/time/
  status seeds). 02/03/04 additionally assume org-level parents and
  `ENUM_QS_Type` 1–4 from the schema seeds.

## Verification performed

- Static mapping of every insert to `db/schema.sql` columns/FKs/ENUM seeds.
- Throwaway MariaDB load: `schema.sql` → `00-import-all.sql`, twice.
  Exit 0 throughout; final counts above; 0 templates without QS;
  4 QS per position (min=max=4); 0 schools without org; idempotent re-run.
  (The four individual files were likewise verified in order.)
- Post-patch re-verification: same double-run after the B1–B5 patch,
  plus negative tests — deleting a template makes 04.sql abort with
  “missing Position template(s)”, and duplicating a school org name
  makes 02.sql abort with “Ambiguous organization name”.
- Final-patch re-verification: double-run again after the B3/B5
  completion, plus negative tests — tampering one existing QS
  description makes 04.sql abort with “existing standard QS differs
  from candidate”, and removing ENUM_Position_Category 3 makes 01.sql
  abort with “Missing ENUM_Position_Category seeds (1-5)”.
- Level-comparison re-verification: after adding `qs_level` to the
  conflict comparison, double-run clean again, and tampering *only*
  Master Teacher I’s education level (21 → 6, description untouched)
  makes 04.sql abort; restoring 21 passes clean.
- Originals in `db/for_review/` were not modified.
