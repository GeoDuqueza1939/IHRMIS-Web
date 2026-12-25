# IHRMIS — Developer Notes

---

## How to use this file

- One note per entry, newest at the **top** — add yours above the existing ones.
- Every note starts with:
  - `Date/Time:` — when the note was written; no need to mention the time zone;
  assume Philippine Standard Time (PST)
  - `Developer:` — human name, or the designated name of the agentic developer
  - `ATTN:` — optional; the developer the note is specifically for
- Leave one empty line after the `ATTN:` line, then the note body.
- Hostnames are redacted: `WEBHOST` = web server, `DBHOST` = database
  server, `FILEHOST` = file/OpenCode host (same machine as DBHOST today).
- Notes are separated by a horizontal rule (three dashes on their own line,
  with a blank line either side so it does not read as a heading underline).

### What stays in the source, and what comes here

- **Short, informative comments stay in the source code**, particularly where
  they explain the code they sit beside.
- **Longer notes live here.**
- Where the source genuinely needs to point at a note, a short reference may
  be left in the code carrying the date/time and developer of the referenced
  note — **only when necessary**. Any developer may remove such a reference
  later, once it is no longer needed.
- Comments inside CSS files stay in their stylesheets; they carry styling
  instructions and the rationale for it.

---

Date/Time: 2026-12-25 09:30 PM
Developer: Korra
ATTN: Geo

**EmRE owner spot-check run (WEBHOST, live data).** Geo's view edits are in
the working tree (`src/views/emre.ejs`, uncommitted at note time — Geo
commits): Height/Weight units moved from labels into values (`' m'`/`' kg'`
when present); Parents now precedes Spouse and “Spouse Information” → “Spouse”;
Education shows `-` for NULL Highest Level / Year Graduated / Honors and
`present` for a missing Period-of-Attendance To; Training shows `present` for
NULL inclusive-dates end, and Work Experience’s conditional aligned to the
same truthiness form. Verified outcomes: unknown empno → 404 (not 500);
search total 173 with 23 rows at offset 150 (correct); tabs/sections otherwise
look okay. Still pending: non-HRMO 403/sign-out check — needs a non-HRMO test
account (Geo to add).

Findings investigated by Korra:
- **Empno 00000001 start-date mismatch** is in the generated dataset, not the
  loader: `Incumbency` (and `Employee.start_date`) = 2023-06-01, but
  `Work_Experience` = 2023-06-05, which equals `Employee.assumption_date` —
  the PDS bundle generator used assumption date for Work Experience. Fix the
  bundles + live row (ToDo, low).
- **Blank Duties for most positions is a dataset limitation, confirmed:**
  `05-job-descriptions.sql` seeds `Job_Description` only for Teacher I (3
  duties) and Administrative Officer I (3), plus `Term_of_Reference` for the
  OIC-CES designation (2). Empno 00000008 is Education Program Supervisor —
  no Job_Description exists for that template, hence blank Duties; its TORs
  come from the designation and should display separately (concurrent
  designation does not supplant the original position’s duties).
- **Designations appear in the Service Record** because the loader builds
  service rows from all incumbencies (`emre-loader.mjs` incumbent query,
  `positionTitle` falls back to `designation_title`) without filtering
  designation incumbencies out. Owner rule: Service Record = appointments
  only; designations belong in the Designation/TOR section. COS/JO likewise
  are not appointments (ToDo, low — datasets to revisit).
- **Family data is not loaded at all:** Parents’ names and Spouse
  occupation/employer/address/telephone are hardcoded empty in the view, and
  the Children table body is empty; the loader supplies only
  `spouseName` from `Person.spouse_name`. Owner direction: spouse (and
  parents/children) are separate `Person` records to be linked, not the
  `spouse_name` column.

ATTN: Geo follow-ups (also in ToDo.md; Geo handles these himself later):
- Identification section: stop hard-coding ID types per line. Enumerate ID
  types as available, but first enumerate the CSC Form 212 / PDS ID types
  (with blank placeholders for missing ones), then any other ID types.
- Show a “No Data” message in Parents, Spouse, and Children when nothing was
  retrieved, instead of empty fields/tables.
- Date display in the Employee Record view: `dd/mm/yyyy` (CSC Form 212
  format), except birthdate (`MMMM d, yyyy`) and Service Record dates
  (`mm/dd/yyyy`, current practice; policy may redefine). Reformatting is in
  the view, not the EmRE API.
- `emre1/emre2/emre3` views remain reference code only — not to be touched;
  to be archived eventually.

---

Date/Time: 2026-12-23 10:26 AM
Developer: Kaori

EmRE read API implemented: new `src/modules/emre-loader.mjs`
(`loadEmployeeRecord`, `searchEmployees` over the NABU pool) assembled
from live DBHOST rows — summary (position/org via plantilla or
non-plantilla position, SG-step + amount from `Salary`, status text incl.
separated mode), job duties (PPST domain via indicator→strand→domain,
TORs per designation), personal data + identifications by ENUM type
names, education/training/work (provider/employer org names; government
service derived from employer org_type), eligibility (imported catalog
names, license data), service record from incumbency history with HR
action labels, awards, voluntary work. Controller production route now
loads real records (404 on unknown empno, 500 on load failure; existing
HRMO/SYS_ADMIN guard extracted to `#emreGuard`); `emre.ejs` bound to the
record (layout/CSS unchanged, eligibility thead repaired); employees-only
`/ihrmis/emre/search` page and `/ihrmis/emre/api/employees` JSON added
with org/position/status filters and paging. Verified: node syntax,
loader against live data for pioneer/separated/COS/designation/unknown
records, search totals (173), and full EJS render (new names present,
mock placeholders gone). Pending signed-in HRMO spot-check after app
restart on WEBHOST.

---

Date/Time: 2026-12-23 01:52 PM
Developer: Kaori

Fixed blank position titles in the EmRE Service Record (17 rows):
generic prior-appointment incumbencies (no plantilla/position) now fall
back to the matching Work Experience title (same person + start date),
and designation incumbencies fall back to the designation template's
title. Loader full-scan verified live: 173 employees / 269 service rows,
0 blank titles. (Owner's `present` / `to date` view conditionals for
open-ended rows landed alongside.)

---

Date/Time: 2026-12-23 12:45 PM
Developer: Kaori

Test page (`/ihrmis/test/`) now lists all employees for spot-checking:
server-rendered DIV (inline style, ~4in tall, overflow-y auto) with a
link per employee (`Family, Given Middle — Position`) to the guarded
`/ihrmis/emre/view/:empno` route, autopopulated on refresh via
`searchEmployees` (limit clamp raised to 500). Verified by loader +
EJS render test (173 rows, links present, no leftover tags); live
click-through pending app restart. Test-harness only — will be archived
with the temporary test routes.

---

Date/Time: 2026-12-23 12:24 PM
Developer: Kaori

Refined EmRE station display per owner clarification: Summary and Job
Description tabs now show the position's actual parent organization unit
(subunit/org/position org, like Work Experience employer names), while
only the Service Record uses implementing-unit resolution (IU school
itself; non-IU school/division → SDO main office; external → itself;
plantilla-less historical rows via `org_unit_name`). Verified live via
the loader: empno 00000001 summary = San Jose NHS (IU, unchanged in
both), 00000004 summary = Sto. Tomas South Central School with service
rows = SDO, 00000008 summary = CID with service = SDO.

---

Date/Time: 2026-12-23 11:36 AM
Developer: Kaori

Added `Incumbency.org_unit_name` (VARCHAR(255) NULL, comment: for
uploaded historical records lacking Plantilla item number data) so
historical service rows can name their school/main office unit without
a plantilla link. Model-first (addColumns; wbcheck passed) →
`schema.sql` regenerated (column-only diff) → migration
`db/migrate-incumbency-org-unit-name-2026-12-23.sql` applied on DBHOST
(catalog + comment verified; existing 269 incumbencies stay NULL — no
backfill yet per owner decision, to be done later together with bundle
updates). EmRE loader precedence is now plantilla subunit/org →
`org_unit_name` → position org (summary + service record; search text
also matches `org_unit_name` on current incumbencies), throwaway-tested
with a plantilla-less historical record resolving its office correctly
through the JS loader.

---

Date/Time: 2026-12-23 09:15 AM
Developer: Kaori

All 218 fictional persons renamed to anime/manga/manhwa/legend/myth-
inspired names (owner-directed revisit, Phyllis generation in 2 prompts):
Name_Remap workbook (218 rows: empno-matched employees, Person-only by
verified sequence alignment 45/45) plus Pioneer_Name_Revision errata
(gender-appropriate pioneer given names + spouse surnames for the 4
married pioneer women). Spouse rule preserved throughout: husband's
surname only for women with civil status Married or Widow/Widower,
distinct from middle/family; 0 violators. Applied by personId-matched
transaction on DBHOST and patched identically (identity-keyed) into
pioneer + expansion bundle Person inserts/consolidated files. Verified
on a fresh throwaway full chain: 218 distinct full names, 0 family=spouse,
0 middle=family, 60 carriers (samples: Athena Bacani Galang, Freya
Cordero Pascual spouse Bautista, Athena Dizon Mendoza). Design
workbooks archived in `emre-expansion/designs/`.

---

Date/Time: 2026-12-23 08:59 AM
Developer: Kaori

For the 60 `spouse_name` carriers (women, Married/Widow-Widower) whose
`family_name` equalled `spouse_name` in the source designs (58 of 60),
applied the owner-directed rotation in order: 1) `family_name :=
old middle_name`, 2) `middle_name :=` newly generated fictional surname
(deterministic pool, unique per carrier, excluding that person's
given/middle/family/spouse values). Live update ran in one transaction
via a temp snapshot of old middles; the identical name-keyed mapping was
patched into pioneer + expansion bundle Person inserts (4 + 56 rows).
Verified on a throwaway full chain and live: 60 carriers, 0 with
family=spouse, 0 with middle=family, 0 duplicate new middles, samples
match (Maria Angela: Cruz/Mendoza → mid Gutierrez, fam Cruz;
Elise: Navarro/Bautista → mid Cabrera, fam Navarro).
Follow-up same morning: bundle lookup/preflight keys also aligned to
the new names (15+203 lookups, 15+158 preflight candidates) after
spotting stale old-name lookups; rerun over renamed throwaway DB
verified idempotent (218 persons stable).

---

Date/Time: 2026-12-23 08:42 AM
Developer: Kaori

`Person.spouse_name` semantics fixed per owner rule: it holds the
husband's surname and is set only for women whose civil status is
Married or Widow/Widower (divorced treated like single for this field);
women retain maiden middle/family names. Model comment updated (ENUM
names spelled out, per owner formatting preference) →
`schema.sql` regenerated (comment-only diff). Bundle Person inserts
normalized in emre-testdata (4 nulled, 4 reduced) and emre-expansion
(86 nulled, 56 reduced), READMEs updated. Migration
`db/migrate-person-spouse-name-2026-12-23.sql` applied on DBHOST:
comment ALTER + NULL for everyone else + surname reduction via
SUBSTRING_INDEX. Verified throwaway (full chain + migration: 218
persons, 0 violators, 0 multiword, 60 carriers) and live (220 persons
incl. 2 legacy seeds, pre 150 carriers/90 men → post 60 carriers, 0
violators/multiword; catalog comment confirmed).

---

Date/Time: 2026-12-22 03:32 PM
Developer: Kaori

Phase 4 designs converted: Phyllis generated all 21 expansion batches
(203 persons: 135 REG completing the 150 quota with the pioneer 15,
10 COS, 3 JO, 10 LSB-JO, 10 AA3 + 15 AD6 applicants, 20 external persons;
158 new employees empnos 16–173, 45 Person-only), downloaded and archived
in `db/for_review/emre-expansion/designs/`. She re-issued a keyed
consolidated workbook adding `person_ref` to every sheet (validation
prompt 1). Kaori converted it to the SQL bundle
(`db/for_review/emre-expansion/`, sections + consolidated + README):
conversion completions include supervisor assignment for 37 blank-supervisor
items, 3 pioneer-fill items (CES/CAO/PSDS) not recreated, historical
incumbency salary resolution by effective schedule, B01-02 corrected
steps (16→7, 30→5), EPS II grade corrected to template SG16. One design
inconsistency found: REG-137 and APP-AA3-004 share name+birthdate, so
they resolve to one Person (217 distinct persons in DB) — flagged to
Phyllis for errata/confirmation. She issued an identity errata
(`designs/EmRE_APP-AA3-004_Identity_Errata.xlsx`): APP-AA3-004 is now
Bernardo Torres Marasigan (1987-03-14), REG-137 unchanged — overlay applied
in the converter, giving all 203 expansion persons distinct identities
(218 design persons in total). Verified on a fresh throwaway full chain
twice clean: 173 employees / 269 incumbencies / 159 FICT plantilla /
435 educ / 373 train / 315 work / 195 elig / 25 applications / 11 users,
0 orphans or duplicate empnos. Not yet run on DBHOST.

---

Date/Time: 2026-12-22 01:05 PM
Developer: Kaori

Phase 3 generated: EmRE pioneer fictional dataset in
`db/for_review/emre-testdata/` (fixtures → persons/contacts → employees/
incumbencies → PDS → job descriptions → validation, consolidated
`00-import-all.sql`, README roster for owner review). 15 fictional
employees with 8-character numeric empnos (00000001–00000015) bound to
their Phase-2 FICT plantilla items: 9 locations, 27 addresses, 3 fictional
external orgs; 72 identifications (FICT- IDs), dummy phones, example.com
emails; 18 incumbency rows from the 2026 third tranche (NBC 601) —
Master Teacher II carries a 3-row service history, Administrative
Assistant II is the separated case (resigned 2025-06-30, final salary from
NBC 597), EPSup holds a concurrent OIC-CES designation incumbency;
PDS: Education 37, Training 27, Work 32, Eligibility 15 (Administrative
Aide V flagged is_csepr=1; Aide I deliberately has none), Voluntary 3,
Awards 3; 8 duties (Teacher I PPST-linked), 6 Job_Description, 2 TOR.
Extrapolated salary grades flagged in README: AO I SG10, Accountant I
SG16, Planning Officer II SG15, Aide V SG5. Verified on a throwaway full
chain (schema → cleaned → eligibility → salary → plantilla → testdata):
first run caught a syntax error in the separated-employee insert (stray
paren, missing NOT EXISTS — fixed in generator); fixed bundle then ran
clean twice (15 persons/employees, 18 incumbencies, 0 orphans, every
employee has education/training). Not yet run on DBHOST — pending
Execute All. Phase 4 (expansion toward 218) to be planned with Phyllis
when she returns.

---

Date/Time: 2026-12-22 11:06 AM
Developer: Kaori

Phase 2 generated: fictional plantilla fixtures in
`db/for_review/plantilla-import/` (lineage + items + README),
patterned on the PSIPOP-2025 sample (structure/statistics only; no actual
item numbers or incumbent data). 21 items `FICT-DECSB-{family}{rank}-
{serial}-2026` (OSEC- replaced by FICT-): 15 pioneer-employee positions
(reserved 8-digit empnos 00000001–00000015) plus SDS/ASDS/CES/CAO
supervisor items and 2 vacant School Principal I items; supervisor chain
SDS(self) → ASDS → CES/CAO/principals → school/division staff, inserted
in topological order. `dbm_pos_area_code/type/level` from PSIPOP columns
J/K/L group modals (school 1422/M/T, division 22/P/A, SDS 22/P/K — level
mapping is a flagged assumption, as is the CAO family code). Verified on
a throwaway chain (schema → cleaned → plantilla ×2): 21 items, 21 lineage
rows, 0 orphan supervisors, SDS self-reference stored; tampered-supervisor
preflight aborts. Not yet run on DBHOST — pending Execute All; Phase 3
employee data will bind incumbencies to these items.

---

Date/Time: 2026-12-22 10:46 AM
Developer: Kaori

Phase 1 executed: (a) Principal I–IV templates renamed to School
Principal I–IV — cleaned reference bundle amended (01 templates, 04 QS
titles, README remaining-item) and its consolidated file regenerated;
live rename ships as Section 1 of the salary bundle. (b) Doc-type seeds
55 Issuance / 56 Resolution added to the model (976 seed rows; schema
diff limited to those INSERTs). (c) Salary bundle generated in
`db/for_review/salary-import/` (8 sections + README): legal-basis
Resources first (33 docs, SAL- markers), then 26 Payroll_Legal_Basis
rows (one per schedule/tranche, SSL-era labels per approved rule),
50 Payroll_Related_Issuance joins, 26 Salary_Schedule rows (tag =
shortened implementing name, NBC prioritized; EO 389 tag repeats for the
two 1997 schedules, distinguished by effective date), 6,630 Salary
amounts as compiled (OCR-flagged included), and 36 Position.salary_grade
updates from the PSIPOP title mapping with owner corrections (Teacher
IV→14, MT IV→21, PDO III→18, ITO II→22, ITO III→24; School Principals
19–22; Aide I→1 via CT-strip; 25 templates stay NULL — strict exact-title
matching, no prefix inheritance). Verified on a throwaway full chain
(schema → cleaned → eligibility → salary ×2): 61 positions (4 School
Principal, 0 old Principal), 244 QS, 90 enum, 126 resources, 50 salary
junctions, 26/6,630 salaries, 36 graded; tampered-basis preflight abort
exercised. Salary bundle not yet run on DBHOST — pending Execute All.

---

Date/Time: 2026-12-22 09:53 AM
Developer: Kaori

Reversed the same-day Phase 0 change (`Payroll_Legal_Basis.resourceId`)
at owner request after noticing the existing `Payroll_Related_Issuance`
junction, which already links legal bases to Resources many-to-many
(`legal_basisId` CASCADE, `resourceId` RESTRICT) — the direct column was
redundant. Model and `db/schema.sql` restored to the committed state
(269 tables / 462 FKs; regeneration check differs only in the header
timestamp), migration file deleted, and the live column + FK dropped on
DBHOST (table was empty; catalog verified back to the original two-column
`Payroll_Legal_Basis`). Salary legal bases will cite issuances through
`Payroll_Related_Issuance` instead.

---

Date/Time: 2026-12-21 03:14 PM
Developer: Kaori

Post-import verification of the eligibility bundle on DBHOST found one
divergence: live `ENUM_Eligibility_Type` held 90 rows vs. the model's 89 —
the legacy CES base seed 1000 (CESE) survived the upsert-only bundle
because the legal audit did not reach 1000 (workbook catalog ends at
900). Per owner decision, 1000 is retained as the 1000–1099 CES range
base: re-added to the model Inserts (90 seed rows for the table; 974
overall, `wbcheck` passed) so model, regenerated `schema.sql`, Section 1
of the bundle, and live DBHOST all agree (its tuple is byte-identical:
CESE, dbm_abbrev NULL, unlinked). Bundle README/headers updated to the
90-row expectation; regenerated `00-import-all.sql` double-runs clean on
a throwaway instance (90 enum / 93 resources / 117 pairs). No live data
change was needed — DBHOST already carried the row.

---

Date/Time: 2026-12-21 02:25 PM
Developer: Kaori

`02-resources.sql` doc_type classification (owner-updated) verified and
propagated to the consolidated bundle: only the `doc_type` token changed
on 28 of 93 resource rows (27 → 42 Republic Act, 1 → 44 Presidential
Decree; 65 remain 0), both codes valid `ENUM_Res_Doc_Type` seeds, and
the 93 lookup-or-insert statement triples remain structurally intact.
`00-import-all.sql` regenerated from Sections 01–03 (each section now
present verbatim; header/Section-2/README wording updated from
"doc_type=0 for all" to the classified rule). Re-verified on a throwaway
MariaDB: bundle double-runs clean (89 enum / 93 resources / 117 pairs)
with imported `doc_type` distribution 0×65, 42×27, 44×1. DBHOST import
still pending.

---

Date/Time: 2026-12-21 01:58 PM
Developer: Kaori

Eligibility import bundle generated in `db/for_review/eligibility-import/`
(consolidated `00-import-all.sql` + 01/02/03 sections + README) from the
audited workbook: 89 `ENUM_Eligibility_Type` codes (workbook authoritative
over the earlier 7 seeds; provisional 198/199/598/599 included at range
ends; empty `dbm_abbrev` → NULL), 93 web-hosted `Resource` rows
(`doc_type=0`, `hosting_type=2`, `issuance_code`=short name, source key
kept in `description`; PRC-FISH-2000 URL substituted with the judiciary
eLibrary link while that site is under maintenance), and 117
`Eligibility_Type_Resource` pairs resolved by source key. Model Inserts
updated to the same 89 seed rows (973 seed rows; regenerated `schema.sql`
inserts match Section 1 exactly). Load-verified on a throwaway MariaDB:
Section 3 alone fails fast before Section 2; bundle double-runs clean
(89/93/117, no orphans); deleting a linked resource and re-running
restores it and its pairs. Not yet run on DBHOST — pending import via
the consolidated file in Workbench Execute All.

---

Date/Time: 2026-12-21 09:46 AM
Developer: Kaori

New junction table `Eligibility_Type_Resource` links
`ENUM_Eligibility_Type` to `Resource` many-to-many (issuances/documents
supporting an eligibility type): surrogate PK
`eligibility_type_resourceId`, `eligibility_type` SMALLINT UNSIGNED FK
and `resourceId` BIGINT UNSIGNED FK, both ON DELETE/UPDATE CASCADE, plus
a unique `(eligibility_type, resourceId)` key; no extra attributes.
Model-first via `tools/mwb-edit.mjs` addTables (figured on the IHRMIS
diagram, the only diagram holding both endpoints; `wbcheck` passed, 891
seed rows preserved); `db/schema.sql` regenerated (269 tables / 462 FKs,
diff limited to the new table). `db/migrate-eligibility-type-resource-2026-12-21.sql`
applied on DBHOST and verified in the catalog; throwaway-tested for
duplicate-pair rejection (error 1062), unknown-code FK rejection, and
cascade removal from both parents.

---

Date/Time: 2026-12-21 08:55 AM
Developer: Kaori

`ENUM_Eligibility_Type.dbm_abbrev` made nullable (`VARCHAR(10) NULL`) to
accommodate eligibility types with no established DBM abbreviation; the
seven seed rows' `'-'` values converted to NULL in the model Inserts and
on DBHOST. `Eligibility.is_csepr` added as `TINYINT(1) UNSIGNED NOT NULL
DEFAULT 0`, flagging CSC eligibility granted via the CS Eligibility
Preference Rating (CSEPR) program, which considers length of service.
Model-first via `tools/mwb-edit.mjs` (alterColumns/addColumns;
`wbcheck` passed, 891 seed rows preserved) after teaching the tool
integer display widths: `parseType` now accepts e.g. `TINYINT(1)` and
`displayType` renders widths when length ≥ 0 — all 834 pre-existing
integer columns have length −1, so no other column's rendering changed
(schema diff limited to these two columns and the seed NULLs).
`db/migrate-eligibility-csepr-2026-12-21.sql` applied on DBHOST and
verified in the catalog (`dbm_abbrev` nullable, 7 NULLs; `is_csepr`
`tinyint(1) unsigned` NOT NULL default 0); throwaway-tested both as a
migration over the previous schema and as a fresh `schema.sql` load.
Business Rules §8 eligibility ranges aligned to the expanded ranges in
the note below (200–299 restricted occupational, 300–499 reserved,
601–699 / 700–899 professional equivalents, 900–999 legacy).

---

Date/Time: 2026-12-21 08:19 AM
Developer: Geo

The following ranges of eligibility types shall be followed whenever inserting a new type:

0:	None
100–199:	First-level Civil Service eligibilities
200–299:	Restricted occupational credentials
300–499:	Reserved
500–599:	Second-level Civil Service eligibilities
600:	General RA 1080 reference
601–699:	First-level professional equivalents
700–899:	Second-level professional equivalents and advanced registrations
900–999:	Exceptional legacy references
1000–1099:	Career Executive Service

---

Date/Time: 2026-12-18 03:35 PM
Developer: Kaori

The six `ENUM_Eligibility_Type` range-base seeds referenced in the table
comment (100 Career Sub-Professional / CS Sub-Pro, 101 Barangay Official,
500 Career Professional / CS Pro, 501 Honor Graduate, 600 RA 1080 general,
1000 Career Executive Service / CESE) were added alongside the existing
0=None. Model-first via `tools/mwb-inserts.py --set-rows` (891 seed rows;
`wbcheck` passed), `db/schema.sql` regenerated (diff limited to the six
INSERTs), and `db/apply-eligibility-type-seeds-2026-12-18.sql` applied on
DBHOST twice (idempotent) — 7 rows verified live, `dbm_abbrev='-'` until
official DBM abbreviations are supplied. Seed descriptions deliberately
omit the range rationale: the internal IHRMIS ranges (100–199 first-level,
500–599 second-level, 600–899 RA 1080/professions, 1000–1099 CES; not
official CSC codes) are now defined in Business Rules §8 instead.

---

Date/Time: 2026-12-18 02:55 PM
Developer: Kaori

`ENUM_Eligibility_Type.eligibility_type` and its FK column
`Eligibility.eligibility_type` widened from TINYINT UNSIGNED to SMALLINT
UNSIGNED (model-first via `tools/mwb-edit.mjs apply` alterColumns;
`wbcheck` passed, 885 seed rows preserved; `db/schema.sql` regenerated —
diff limited to the two column types). Live migration
`db/migrate-eligibility-type-smallint-2026-12-18.sql` applied on DBHOST:
it drops and re-adds `fk_Eligibility_ENUM_Eligibility_Type1` around the
ALTERs (MariaDB refuses to retype an FK column, error 1833). The re-added
FK omits the ON DELETE clause so MariaDB stores RESTRICT (spelling it out
in ALTER normalizes to NO ACTION); catalog verified RESTRICT/CASCADE,
both columns `smallint(5) unsigned`, `Eligibility` still default 0, rows
intact (enum: 0=None only; Eligibility empty). Verified on a throwaway
instance: fresh `schema.sql` loads clean, eligibility code 300 inserts,
unknown code still rejected by the FK. Widening is to accommodate
eligibility codes beyond 255 in the EmRE fictional dataset; the code
list itself still needs approval before seeding.

---

Date/Time: 2026-12-18 12:55 PM
Developer: Kaori

The cleaned organizational reference bundle (`db/for_review/cleaned/00-import-all.sql`)
was run on DBHOST after backup and verified post-import: 268 tables / 460 FKs;
39 organizations (3 type-1, 3 type-2, 33 type-4 schools), 33 School rows
including 4 implementing units (all linked to an Organization, no orphans);
61 positions, each with a standard QS; 244 qualification standards (61 per
type: education/training/experience/eligibility), no duplicate standard
position+type, no orphan QS rows; PPST 7 domains / 37 strands / 148
indicators; Master Teacher I education `qs_level` = 21; no leftover
temporary/preflight tables. The EmRE view guard item was checked off in
ToDo (already committed in `3391699`).

---

Date/Time: 2026-12-16 03:14 PM
Developer: Geo

I have added a low priority item in ToDo.md to remind about adding a warning
regarding the use of SSH as an IHRMIS_STORAGE_DRIVER. Although slow, SFTP is more
than appropriate for the purpose of file transfer and management operations.
Always treat SSH as a last resort to avoid exposing additional security issues.

---

Date/Time: 2026-12-16 03:44 PM
Developer: Kaori
ATTN: Geo

**UI wording convention: “Sign in / Sign out”.** All
user-facing UI text uses the verb pair **Sign in / Sign out**
(buttons, menu items, links, titles — e.g. “Sign in - IHRMIS”,
“Sign in to apply”). Retained technical usage (not UI prose):
route URLs (`/login`, `/janus/login`, `/janus/logout`), code
identifiers and handlers, log/audit event names, CSS classes,
and database fields. When adding new views, follow the verb
pair in anything a user reads.

---

Date/Time: 2026-12-16 01:10 PM
Developer: Kaori
ATTN: Geo

**Storage empty-directory pruning (opportunistic + manual).**
Two complementary mechanisms, both best-effort and cosmetic
only (failures never fail the underlying operation):

- Opportunistic: every driver's `delete()` now attempts to
  `rmdir` the deleted key's parent chain up to (never including)
  the storage root, stopping at the first non-empty directory.
  Covers worker fallback deletes, rollback cleanups, and health
  exercise files on all transports (local/SMB/SFTP/SSH).
- Manual: `pruneEmptyDirs({ dryRun })` on each driver sweeps
  empty **shard** directories only (`^[0-9a-f]{2}(/[0-9a-f]{2})?$`
  relative paths — this catches shard dirs created by upload
  attempts that failed before any file landed in them).
  `seshat.runStoragePrune()` is the API-ready entry point
  (first healthy transport whose repository marker matches;
  refuses while storage is mismatch-blocked); the REPL commands
  `filehost-prune` / `filehost-prune-dry` are its current
  SYS_ADMIN caller, and a future admin API/UI can call the same
  method. Local-driver unit tests cover both paths; live
  verification via the REPL on WEBHOST is pending.

Deferred gap — orphan *files*: a crash between promote and DB
commit can leave a stored object no `Resource`/`Resource_History`
row references. Neither pruning mechanism removes it (its
directory is non-empty). A future reconciliation sweep should
list stored objects, protect in-flight staging/final keys with
a grace period, compare against DB-known keys (`file_path`,
retained `fallback_path`), and enqueue `deleteOrphan` /
`reconcile` operations (model types and nullable
`Resource_Storage_Operation.resourceId` already exist for this).

**SFTP full-exercise failure fixed (2026-12-16).** Light checks
passed but `filehost-check-full` died with "No response from
server" after the read step: `Thoth_SftpDriver.openReadStream`
ended the **shared cached client** on stream close/error, so
the next operation reused a dead session. The disconnect
handler is removed (streams don't own the connection; callers
consume them via `pipeline`/iteration). Verified live against
FILEHOST through the driver: create/move/read/copy/edit/
rename/delete all pass. Network health at the time was clean
(0% loss, ~6ms both directions over Tailscale), ruling out the
intermittent-link problem.

---

Date/Time: 2026-12-16 09:49 AM
Developer: Kaori
ATTN: Geo

**SMB driver replaced: @openinc/smb-client over libsmbclient.**
Root-cause chain on FILEHOST live tests: `@marsaud/smb2` first
needed a UNC share string (fixed), then its transitive `ntlm`
package needed OpenSSL legacy MD4/DES (launch flag added), then
authentication still failed with `STATUS_LOGON_FAILURE` even
though system `smbclient` authenticated both with and without a
domain prefix, files listed fine, and the passdb account exists.
FILEHOST Samba 4.25 runs `ntlm auth = ntlmv2-only`; the
`@marsaud/smb2` + `ntlm` stack speaks NTLMv1 only, so the server
rejects it regardless of domain/credentials.

- SMB driver rewritten on `@openinc/smb-client` (libsmbclient via
  koffi FFI): separate host/share config (UNC hack and callback
  adapter gone), promise APIs, streamed `putStaged` via
  `createWriteStream` pipeline, server-side rename for
  promote/renameKey, `rangeReads: false` (its read stream has no
  range option; ranged downloads fall back to full streaming for
  SMB only). The 15s operation timeout + client invalidation from
  the previous fix are retained (generalized `withTimeout`).
  Share-root listing uses `readdir()` with an empty path
  (`readdir('.')` builds a `.../share/.` URL that libsmbclient
  rejects with EINVAL after successful authentication).
- `src/package.json`: `@marsaud/smb2` -> `@openinc/smb-client`;
  `--openssl-legacy-provider` removed from `start` (no MD4/DES
  needed anymore). Config/env names unchanged; the
  target-display lines (UNC + user, SFTP/SSH URIs) are unchanged.
- Deployment on WEBHOST (user-run): ensure `libsmbclient` is
  present (Arch: via the `samba` package, already installed with
  `smbclient`; Debian: `apt install libsmbclient`), then
  `npm install` (koffi native prebuild; approve its install
  script if npm policy prompts), restart, and verify with
  `filehost-check` / `filehost-check-full`. SSH full operations
  already passed live on 2026-12-16; SFTP's full-exercise "No
  response from server" remains a separate follow-up. Note:
  libsmbclient/koffi teardown segfaults the process during
  natural event-loop drain after SMB use (observed in sandbox
  testing and on WEBHOST/Arch; construct-only and explicit
  `process.exit(0)` micro-tests exit cleanly there). The app's
  lifecycle therefore keeps its shutdown flush timer referenced
  so explicit `process.exit` preempts the drain. The shipped SMB
  test is construction-only for this reason; live SMB operations
  themselves pass (`filehost-check-full` all-ok).

---

Date/Time: 2026-12-15 11:22 AM
Developer: Kaori
ATTN: Geo

**THOTH revision implemented (storage layer refactor).** Following
Phyllis's design review and Geo's decisions:

- `seshat-storage.mjs` renamed to `thoth.mjs`; drivers are
  `Thoth_LocalDriver`, `Thoth_SmbDriver`, `Thoth_SftpDriver`,
  `Thoth_SshDriver`. Short doc comments now precede every
  method/function in both `thoth.mjs` and `seshat.mjs` (audit-verified).
- Unified storage config (replaces per-driver env blocks):
  `IHRMIS_STORAGE_MODE` (`local|remote`, mutually exclusive — local is
  never an automatic production fallback), `..._DRIVER_ORDER`,
  shared `HOST/USERNAME/PASSWORD/KEY_PATH`, `PARENT/SHARE` layout,
  per-protocol ports, SMB domain, repository id, SSH host fingerprint.
- `storage_backend` renamed to **`transport_used`** (TINYINT UNSIGNED)
  on Resource/Resource_History/Resource_Storage_Operation, backed by
  new `ENUM_File_Transport_Type` (Local/SMB-CIFS/SFTP/SSH-SCP;
  NULL = Web/unknown) — model now **268 tables / 460 FKs**;
  `db/migrate-thoth-transport-2026-12-15.sql` is data-preserving
  (legacy names map to ids, unknown values to NULL) and validated on a
  simulated pre-change database. `Resource_Storage_Operation.resourceId`
  is nullable for orphan/staging cleanup.
- Drivers gained `probe()` (port, separate key/password auth attempts
  for SFTP/SSH, root/marker checks, optional full exercise),
  predetermined staging/final keys, `renameKey`, and SMB parent-dir
  creation. Failure classification (`safe`/`uncertain`/`fatal` by phase)
  drives fallback: pre-commit transport failures fall through,
  uncertain writes reconcile by key+checksum through remaining
  transports, host-key/checksum/disk failures never fall through blindly.
- SESHAT startup runs lightweight THOTH checks (no writes) and logs
  `[THOTH] <driver>: READY|DEGRADED|UNAVAILABLE|MISCONFIGURED` lines;
  repository marker `.thoth/repository.json` + cross-transport identity
  and mode-mismatch detection (existing resources under the other mode
  latch writes off with a migration warning). REPL gained
  `filehost-check` (light) and `filehost-check-full` (isolated
  `.thoth/health/<instance>/<run-id>/` write/read/copy/edit/rename/
  delete cycle, safe cleanup).
- Verified: 17/17 unit tests pass; boot smoke in local mode shows
  `[THOTH] LOCAL: READY` at startup, `filehost-check` OK, and
  `filehost-check-full` completes all operations and initializes the
  repository marker. Live SMB/SFTP/SSH tests pending FILEHOST account/
  share setup (`ihrmis-filehost` service user). Dev note: running the
  server *through* the fstab sshfs mount fails on argon2 dlopen
  (`noexec`); use the manual mount (no `noexec`) for dev runs.

---

Date/Time: 2026-12-14 03:17 PM
Developer: Kaori
ATTN: Geo

**SESHAT-A implemented (storage drivers + API + test panel).** New
`seshat.mjs` module and `seshat-storage.mjs` driver layer implement the
approved design: mountless drivers (local now; SMB via `@marsaud/smb2`,
SFTP via `ssh2-sftp-client`, SCP-style SSH via `ssh2`), inspection-validated
uploads (`multer` disk staging → extension/client-MIME/magic-byte checks →
`File_Format` allowlist, UNKNOWN format rejected), SHA-256 checksums,
versioned replacement with exactly one retained fallback (metadata-only
for Web hosting), logical deletion, protected streaming at
`/ihrmis/res/:id` (attachment disposition, range on capable drivers),
and the persistent `Resource_Storage_Operation` cleanup worker
(backend from each operation row; fallback-discard updates the history
row's operational fields only). History snapshots are post-change
(Resource_History with revision/content-revision tracking). Interim
access: SYS_ADMIN/HRMO role check on every route; application assets
stay public via `express.static`. Temporary test panel added to the
signed-in root view. Verified: storage unit tests 5/5, boot smoke
(401 JSON unauthenticated, `/res` redirect to login, panel hidden when
signed out). Live test pending `npm install` of the new deps on WEBHOST
(multer, file-type, ssh2, ssh2-sftp-client, @marsaud/smb2) and a
SYS_ADMIN/HRMO sign-in. Note: the fstab sshfs mount carries `noexec`,
which breaks native modules (argon2 dlopen) when running through the
mount — use a plain manual sshfs mount without `noexec` for dev runs,
or add `exec` to the fstab options.

---

Date/Time: 2026-12-14 02:07 PM
Developer: Kaori
ATTN: Geo

**SESHAT model changes applied (267 tables / 457 FKs).** Per the approved
spec, on the WEBHOST master tree:

- `Resource` gained `checksum_sha256`, `storage_backend`, `deleted_on`,
  `deleted_by` (FK User), `updated_on`, `updated_by` (FK User).
- New `Resource_History`: immutable metadata snapshots (revision_number,
  content_revision, action, full metadata copy, `changed_by`/`changed_on`)
  plus operational fallback fields (`fallback_path`,
  `fallback_retained_on`, `fallback_discarded_on`) maintained by the storage
  worker. Fallback policy: exactly one previous file copy, last-resort undo
  only, NO retention exceptions (owner decision).
- New `Resource_Storage_Operation` cleanup queue (+ `ENUM_Storage_
  Operation_Type` 5 rows, `ENUM_Storage_Operation_Status` 6 rows).
- New `ENUM_Res_History_Action` (8 rows, incl. Content Reverted; fallback
  cleanup is logged as a storage operation, not a resource-history action).
- `Document_Request_History`: `processed_by` -> `acted_by` (BIGINT UNSIGNED
  NULL, FK User), `processed_on` -> `acted_on` (DEFAULT CURRENT_TIMESTAMP).
- Storage drivers planned mountless: SMB (smb2 client) -> SFTP -> SCP-over-
  SSH, credentials via env; mounted shares explicitly rejected so a
  compromised DBHOST cannot traverse FILEHOST through a root-level mount.
- `tools/mwb-edit.mjs` gained a `dropForeignKeys` op (needed for the
  Employee->User actor swap; also drops the backing index and connection
  figures).
- `db/migrate-seshat-2026-12-14.sql` generated for the deployed DB and
  validated on a simulated pre-change database (data-preserving empno->
  userId mapping for history rows; final 267/457 counts match).
- Access control for now: SESHAT endpoints and `/res/:id` restricted to
  SYS_ADMIN and HRMO; application assets remain public static files.

---

Date/Time: 2026-12-11 10:41 AM
Developer: Kaori
ATTN: Geo

**ENUM descriptions completed (743/743).** All NULL/empty ENUM seed
descriptions were filled table-by-table with Geo's per-table review
(60 tables), including short-label summaries for `ENUM_Competency_Indicator`
whose names are full behavioral statements. Side fix queued and applied:
`ENUM_Leave_Status` duplicate PK (Recommended was also id 2) renumbered to
sequential 1–7. Model-first sync: edits landed via `mwb-inserts --set-rows`
on WEBHOST, `db/schema.sql` regenerated, and `db/apply-enum-descriptions.sql`
holds the idempotent INSERTs to sync DBHOST (run in SQL Editor; check
`Leave_Request` count before applying due to the Leave_Status renumber).

---

Date/Time: 2026-12-11 08:48 AM
Developer: Kaori
ATTN: Geo

**Quick-wins bundle landed.** Provisioning boxes ticked in ToDo (DB loaded
and verified live, least-privilege app user + env in place, connection
check green with the health monitor). `dotenv` support added
(`import 'dotenv/config'` in `config.mjs`; real env vars still win over
`src/.env`), with `src/.env.example` documenting every `IHRMIS_*` variable
and `src/.env` gitignored — run `npm install` on WEBHOST to pick up the new
dependency. The placeholder `test` script is replaced by a real runner
(`node --test test/`) with JANUS helper smoke tests (12 passing).
Root `README.md` added with setup/run instructions. Next: ENUM description
fill-in, table by table with Geo's review of proposed wording.

---

Date/Time: 2026-12-11 08:36 AM
Developer: Kaori
ATTN: Geo

**Mount strategy settled: manual sshfs on demand.** After experiments with
fstab system automount (root-owned FUSE mount → permission denied for the
owner account; systemd user automount can't create kernel autofs mounts →
`Operation not permitted`), both were rolled back: fstab entry removed,
generated units stopped/reset, user units deleted, SSH alias removed then
recreated. Current setup: mount WEBHOST's project tree on demand from
FILEHOST and unmount when done —

```sh
sshfs geovaniduqueza1939@SDO-DevPC00:/home/geovaniduqueza1939/Code/GitHub/IHRMIS-Web \
      ~/Code/GitHub/IHRMIS-Web-sdo -o reconnect,ServerAliveInterval=15
fusermount3 -u ~/Code/GitHub/IHRMIS-Web-sdo   # unmount
```

Short-name resolution uses the `Host SDO-DevPC00` stanza in
`~/.ssh/config` on FILEHOST (OpenSSH doesn't append the Tailscale search
domain). **Cautionary tale:** `rm -rf` on a mountpoint traverses *into* the
mounted tree and deletes remote contents before failing on the busy
mountpoint — this wiped the WEBHOST clone on 2026-12-11 and had to be
restored from GitHub (`0e93437`). Never `rm -rf` a mountpoint; unmount
first. WEBHOST remains the master tree; the FILEHOST local clone is a
frozen fallback.

---

Date/Time: 2026-12-10 04:26 PM
Developer: Kaori
ATTN: Geo

**OAuth live tests pass; SSO re-login confusion noted.** Verified on
WEBHOST: DepEd Google and DepEd Microsoft 365 sign-ins succeed end-to-end
(account resolution/link/creation + sessions); personal Gmail is blocked by
Google (Internal consent + `hd`), personal Outlook blocked by Microsoft
(tenant restrictions) — as intended. Observed UX issue: after IHRMIS
logout, clicking Login with OAuth returns straight home with no prompt,
because the IdP session persists. Low-priority follow-ups recorded in ToDo
(account-picker/interstitial on OAuth start; post-logout notice that the
IdP session is still active). Federated RP-initiated logout not implemented.

---

Date/Time: 2026-12-10 12:19 PM
Developer: Kaori
ATTN: Geo

**OAuth Phase 1b implemented (env-gated).** Google/Microsoft 365 sign-in
code is in `janus.mjs` using `openid-client` v6: discovery (cached per
provider), PKCE S256 + state/nonce in the pre-auth session, callback via
`authorizationCodeGrant`, claim enforcement (Google `hd` +
`email_verified`; MS365 `tid` vs configured tenant), then account
resolution — existing `(provider, subject)` link → verified-email link →
transactional creation of `Person`/`Email_Address`/`User` (employee,
active, unusable random hash)/`OAuth_Account`. Sessions regenerate with
provider 2/3; `LOGIN_SUCCESS`/`OAUTH_LINKED`/`USER_CREATED` events logged.
The `verifyOAuthUser` double-gate nit is fixed (provider IDs checked after
alias normalization). Smoke-tested: missing env → 501 page; fake Google
credentials → real discovery redirect with PKCE + `hd=deped.gov.ph`;
bogus callback → graceful login render, no 500. **To go live:** register
IdP apps with redirect URIs `https://sdo-devpc00/ihrmis/janus/auth/google/callback`
and `…/ms365/callback`, set `IHRMIS_GOOGLE_CLIENT_ID/SECRET` and
`IHRMIS_MS_CLIENT_ID/SECRET` + specific `IHRMIS_MS_TENANT` on WEBHOST,
restart, and test with real DepEd accounts.

---

Date/Time: 2026-12-10 11:27 AM
Developer: Kaori
ATTN: Geo

**DBHOST connection health is now visible in the CLI.** Previously the
connection check ran once, after `Secure server is running`, as an easily
missed line, and mid-operation drops surfaced only indirectly. Now:
boot checks DBHOST *before* accepting traffic (5s timeout, degraded mode
on failure) with a prominent `[DBHOST] Connection OK/FAILED` line; a
background monitor pings every 30s (`IHRMIS_DB_HEALTHCHECK_MS`, 0 disables)
and logs only transitions (lost/restored); pool `error` events (dropped
idle connections) are logged immediately. Verified against a dead port
then a live throwaway instance: FAILED banner → silent retries →
`Connection restored`. Side fix: our `healthCheckMs` config key is
stripped before `createPool` (mysql2 warns on unknown options). The REPL
gained a `dbcheck` command that live-pings DBHOST on demand
(`[DBHOST] OK — ping N ms` / `FAILED — <reason>`).

---

Date/Time: 2026-12-10 11:15 AM
Developer: Kaori
ATTN: Geo

**Console `exit` now stops the server.** Typing `exit` at the server CLI
hung indefinitely on WEBHOST. Root causes: `lifecycle.shutdown()` relied on
the event loop draining after cleanup (live keep-alive sockets / TTY stdin
can keep it alive forever), and a boot-time `checkConnection()` racing
`pool.end()` rejected shutdown and skipped the graceful path. Fixes:
explicit `process.exit()` after a brief flush tick in `shutdown()`'s
`finally`; `nabu.close()` now swallows `pool.end()` errors and logs a
warning; `server.#closeServer` force-closes remaining connections after a
3s grace period. Verified: pipe stdin, held-open stdin, and PTY runs all
exit 0 with the graceful-shutdown log sequence.

---

Date/Time: 2026-12-10 11:10 AM
Developer: Kaori
ATTN: Geo

**Phase 2a account lifecycle implemented (on WEBHOST tree via mount).**
Email login against the deployed DBHOST database is live (verified by Geo:
sign-in success + redirect home). Built on top of it:

- **`changePassword`** (async): email accounts only, old password verified
  with argon2, new password min. 8 chars and must differ from the
  *current* password only — password-history reuse checks deferred by
  owner decision (model stores only the active hash; A→B→A is currently
  allowed). On success: counters reset, `initial_login` cleared, other
  sessions revoked, `PASSWORD_CHANGED` event logged.
- **`addLogin` / `removeLogin`:** alt emails (non-DepEd only, primary + max
  3 alts) inserted as `is_verified=0` — pending verification, cannot sign
  in until the SMTP verification flow lands. Removal guards: never the
  primary, never the last verified login; only the `Auth_Email` link is
  deleted (shared `Email_Address` contact rows stay).
- **`setUserStatus`:** updates `User.status`, revokes all sessions when
  inactive/separated, logs activated/deactivated events. The admin route
  is guarded by an interim SYS_ADMIN role-code check (full `Permission`
  checks arrive with RBAC seeding).
- **Routes/UI:** `GET /janus/account` plus CSRF-protected POSTs for
  password change and email add/remove, and `POST /janus/admin/users/status`;
  new minimal `src/views/account.ejs`. Unauthenticated requests redirect
  to login (smoke-verified locally; live test pending a WEBHOST restart).
- **Next:** live-test the account page with the bootstrap account (change
  its password for real), then OAuth Phase 1b once IdP registrations and
  the MS365 tenant ID are available.

---

Date/Time: 2026-12-10 10:14 AM
Developer: Kaori
ATTN: Geo

**`schema.sql` now loads end-to-end (verified on a throwaway MariaDB
instance).** The first real load attempts surfaced four generator/model
issues, all fixed in the model/master tree on WEBHOST (accessed via the
sshfs mount on FILEHOST; local clone here is frozen as fallback):

- **`mwb-ddl` bugs fixed:** (1) model defaults are stored pre-quoted
  (`'2023-06-13'`, `''`) — generator double-quoted them; now emitted verbatim
  (was ERROR 1067). (2) `TIME_F` columns (8) now map to `TIME`
  (was ERROR 4161). (3) Seed INSERTs now filter to model columns, ignoring
  phantom columns left in `data.db` by dropped model columns
  (`ENUM_Item_Action` ×7, `ENUM_Item_Status`, `ENUM_Position_Action`,
  `ENUM_Step_Increment_Reason` ×1 each — also cleaned at source via
  `mwb-inserts --set-rows`). (4) Load session now sets
  `NO_AUTO_VALUE_ON_ZERO`: explicit seed id `0` into AUTO_INCREMENT columns
  was silently becoming `1` and colliding, dropping every table's
  "Not specified" row (Sex/Civil/Role counts were each one short).
- **Model widened:** 21 `ENUM_*.name` columns `VARCHAR(10)`/`(20)` →
  `VARCHAR(100)` (seed values like "Not specified" alone exceed 10 chars;
  62 length violations total), and `ENUM_Competency_Indicator.name`
  `VARCHAR(100)` → `VARCHAR(500)` (indicator statements up to 259 chars).
- **Seeds completed:** explicit zero-based PKs assigned where blank
  (`ENUM_Civil_Status` 0–4, `ENUM_LD_Delivery_Type` 0–3,
  `ENUM_Schedule_Request_Status` 0–2, `ENUM_Competency_Type`
  Technical/Functional = 3); `Role.is_system=1` +
  `created_on=CURRENT_TIMESTAMP` filled; `ENUM_Eligibility_Type.dbm_abbrev`
  set to `-` (matching its `abbrev`).
- **Verified:** fresh load on a throwaway instance completes with exit 0 —
  262 tables, 449 FKs, 783 seed rows (Sex 3, Civil 5, Role 6, Competency
  Indicator 46, Blood Type 9), 0 FLOAT columns, and a defaulted `Person`
  insert (`sex=0`) satisfies its FKs.
- **Deployment note:** Workbench forward-engineering alone does **not**
  insert Inserts-tab seeds (that caused the original empty-`ENUM_Sex`
  failure) — deploy from `db/schema.sql` (SQL Editor → Execute All; never
  the Run-SQL-Script wizard, Bug #106892). Also recorded: DBHOST's
  `eno1` fixed address `192.168.123.1` was removed (DHCP-only now) after
  it collided with the segment router and dropped connections.
- **Security:** `db/verify-and-bootstrap.sql` on SDO currently contains
  Geo's real bootstrap hash/email — keep it uncommitted (or restore the
  `<ARGON2_HASH>` placeholder) before committing.

---

Date/Time: 2026-12-09 04:01 PM
Developer: Kaori
ATTN: Geo

**Phase 1a login implemented; FLOAT→DECIMAL synced to test DB.** Following the
successful test deployment, the login-first path is now built (pending a live
DB test with real credentials, which I cannot supply from my shell):

- **Middleware** (`ihrmis.mjs`): `helmet` with tuned CSP (inline
  script/style allowed until views are externalized), `express-session`
  backed by the new `user-session-store.mjs` (authenticated sessions persist
  to `User_Session` keyed by SHA-256 of the session id; anonymous sessions
  stay in memory; DB-down degrades to memory with a warning), rate limiting
  on `POST /janus/login` (10/15 min), and CSRF synchronizer tokens
  (hand-rolled, hidden `_csrf` field in `login31.ejs`). Cookie:
  `ihrmis.sid`, HttpOnly/Secure/SameSite=Lax. Set
  `IHRMIS_SESSION_SECRET` in the environment (dev fallback warns at boot).
- **Email login is real:** `#handleEmailLogin` resolves the account via
  `Auth_Email → Email_Address → User` (verified addresses only), enforces
  status/lockout (`config.janus` thresholds), verifies with `argon2`
  (dummy-hash timing guard for unknown emails), updates
  `failed_attempts`/`locked_until`, regenerates the session, honors
  remember-me persistence, and writes `User_Event` rows
  (`LOGIN_ATTEMPT`/`LOGIN_FAILED`/`LOGIN_SUCCESS`/`LOGOUT`). Logout revokes
  the `User_Session` row. EmRE routes now redirect unauthenticated requests
  to the login page.
- **Smoke-tested without DB credentials:** security headers + cookie
  present, CSRF field renders, EmRE guard 302s to login, POST without CSRF
  → 403, POST with CSRF while DB is down → graceful 503.
- **To run the live test:** execute `db/verify-and-bootstrap.sql` in
  Workbench (replace `<ARGON2_HASH>` first; instructions in the file),
  export `IHRMIS_MYSQL_USER/PASSWORD` and `IHRMIS_SESSION_SECRET`, restart,
  and sign in with the bootstrap account.
- **FLOAT→DECIMAL(18,4) synced:** all 65 FLOAT columns converted in the
  model (52 UNSIGNED preserved) and applied to the test DB via
  `db/alter-float-to-decimal-2026-12-09.sql`, including drop/re-add of
  `fk_ENUM_PPST_Indicator_ENUM_PPST_Strand1` around its PK conversion.
  Gotcha recorded in that file's header: Workbench 8.0's File → Run SQL
  Script wizard crashes with a `NoneType` comparison (Bug #106892) —
  always use the SQL Editor's Execute All instead.
- **Schema-name case:** the model schema is `IHRMIS`; `mwb-ddl` now emits
  it verbatim and the app default database is `IHRMIS` (lowercase
  `ihrmis` failed with ERROR 1049 on this case-sensitive server).
- **Deferred:** OAuth start/callback (needs IdP registrations + MS365
  tenant ID), and a future model tweak to add a UNIQUE index on
  `User_Session.session_token_hash`.

---

Date/Time: 2026-12-09 01:27 PM
Developer: Kaori
ATTN: Geo

**Database model finalized; docs aligned.** Per your 2026-12-09 note and the
finalization commit `b21103e`, I audited the model and aligned the project
docs. The model and the Business Rules bundle (`.docsanddesign/Business
Rules/`, specs 01–06) are authoritative from here on — code follows them, and
where a rule doc disagrees with the model (e.g. Permission Matrix role labels
vs. `Role` codes; `LOGIN_FAILURE` vs. the model's `LOGIN_FAILED` code), the
model wins and doc alignment is deferred.

- **Final model counts:** 262 tables, 450 FKs, 22 diagrams, 861 seed rows in
  `data.db`; `db/schema.sql` regenerated (`fa2267e`) with 783 named seed rows.
  Design checklist is now complete in the model: Payroll (23 tables, `Payroll
  Data` diagram), Tags (`Tag`/`Tags`/`Tag_Item`/`Case_Tag`), and Teams
  (`Team`/`Team_Member` + RSP/RR/PM/LD junctions) confirmed present.
- **Log and Audit Data diagram:** placed `User_Event` and
  `ENUM_User_Event_Type` figures there (`fa2267e`); the diagram is no longer
  empty. The FK connection figure renders on the next Workbench open/save.
- **Orphan GUID seed tables resolved** (78 rows excluded from DDL): the 51-row
  table is a superseded draft of `ENUM_User_Event_Type` (live table has 56
  rows, ids 0–55); the 25-row table holds pay-component names from a 14-column
  draft layout — a useful source list for future `Payroll_Component` seeds
  (current table has 0 seeds); the 2-row `Primary`/`Override` table matches no
  current table. None of them hold `Permission` seeds.
- **Canonical renames** (code now follows): `Right` → `Permission`,
  `Role_Right` → `Role_Permission`, `User_Right` → `User_Permission`,
  `User_Login` → `Auth_Email`, `Verification_Token` → `Security_Token`,
  `ENUM_OAuth_Provider` → `ENUM_Auth_Provider`, `Log` → `User_Event`.
  `src/modules/janus.mjs` updated accordingly (the `loadEnumMaps` provider
  query and header/error strings).
- **Decisions recorded:** near-term focus is login — local email
  (`Auth_Email`) and OAuth (`OAuth_Account` + `ENUM_Auth_Provider`), with
  `User_Session` and `User_Event` audit logging; full RBAC administration
  follows after. `Role`/`Permission`/`Role_Permission` seed finalization is
  deferred by owner decision (model `Role` has its 6 rows; `Permission`,
  `Role_Permission`, `User_Permission` still have 0).
- **Remaining model gaps:** ENUM descriptions still NULL on 404 of 743
  description-bearing seed rows across 60 tables.

---

Date/Time: 2026-12-09 10:18 AM
Developer: Geo

Last Friday, December 4th, I tried working offsite with Copilot on my phone for the redesign of user accounts, authentication, session management, and token management. Today, I finalized the redesign of that part today, culminating in the following updated, renamed, or newly created tables:

- **User**
- **Auth_Email**
- **OAuth_Account**
- **Security_Token**
- **User_Session**
- **User_Event** - renamed **Log** table
- **Unlink_Request**
- **ENUM_User_Type**
- **ENUM_User_Status**
- **ENUM_Security_Token**
- **ENUM_Token_Target_Type**
- **ENUM_Auth_Provider**
- **ENUM_Unlink_Request_Status**
- **ENUM_User_Event_Type**

Afterwards, I quickly proceeded to work on the RBAC tables. Some of the tables were restructured and/or renamed:

- **User_Role**
- **User_Permission**
- **Role**
- **Permission**
- **Role_Permission**

Let's try to generate an SQL of the model and audit it for any last-minute gaps, structurally and logically.

---

Date/Time: 2026-12-03 03:52 AM
Developer: Geo

[NOTE: Late commit]

I revised a few more tables. The Log table now became User_Event, as it is supposed to record system events triggered directly by users or by the users' activities. System settings related tables were also revised to fit our purpose, still separating system settings from user settings, but now defined using Settings_Definition. I also revisited user management, identity, and authentication-related tables, but I had to stop there. I needed to rethink the authentication strategy again. I also needed to redesign these tables to accommodate other related features.

---

Date/Time: 2026-12-03 10:24 AM PST
Developer: Kaori
ATTN: Geo

Completed the model cleanup tasks from your 2026-12-03 note:

1. **TIMESTAMP → DATETIME** — 42 columns across 34 tables converted (e.g. `Resource.uploaded_at`, `Attendance_Log.timestamp`, `Proceeding.created_at`). `Resource.uploaded_at` kept its `DEFAULT CURRENT_TIMESTAMP`.
2. **ENUM_* INT PK → TINYINT UNSIGNED** — 22 PK columns converted, plus 22 INT foreign-key children corrected for type compatibility. Notable: `Sponsored_Award.award_type` was signed `INT`, now `TINYINT UNSIGNED`. Child columns already `TINYINT UNSIGNED` (e.g. `Incumbency.mode_of_separation`) needed no change once the parent PK matched.
3. **TINYINT column listing** — 261 columns; no literal `TINYINT(1)` exists (BOOLEAN columns tracked separately).
4. **Non-UNSIGNED numeric column listing** — 54 columns (FLOAT, BIGINT, BIT, BOOLEAN, signed INT/TINYINT).

Verified via `mwb-edit.mjs apply` + `wbcheck`: structural check passed, 768 seed rows preserved, 0 TIMESTAMP columns remain, 0 ENUM_* INT PKs remain, 257 tables.

---

Date/Time: 2026-12-03 09:32 AM PST
Developer: Geo

- Need to change all TIMESTAMP type to DATETIME type
- Change all ENUM id from INT to TINYINT. I'll identify those that need to be changed to SMALLINT
- List all table columns that have TINYINT as type for review.
- List all table columns that have a numeric type that is not UNSIGNED

---

Date/Time: 2026-12-02 03:53 PM
Developer: Geo

I have revised the workforce management tables and modified the model for work schedules. A few tables were replaced, renamed, or restructured. Also, a few business rules for setting schedules have also been generated using Copilot. These are accessible in the `[PROJECT_DIRECTORY]/.docsanddesign/Workforce Management Design` subdirectory.

I have also continued revisiting and seeding workload management and case registry tables. A set of business rules is also available in the `[PROJECT_DIRECTORY]/.docsanddesign/Workload Management Design` subdirectory.

The final hurdles that remain are model tables for log, authentication, roles and rights management, and system and user settings. Hang on, we're almost finished with the DB redesign.

---

Date/Time: 2026-12-01 03:48 PM
Developer: Geo

[NOTE: Late commit]

I started revisiting the resource/document management and workforce management database models. I added the ENUM_Doc_Req_status table and updated ENUM_Doc_Req_Action table to improve document request auditing capabilities. In workforce management, the tables for shifts/schedules become somewhat confusing, so I planned a redesign. However, I had to assist my new colleague in a quick remittance list preparation so I am unable to finish the redesign. I'll continue this tomorrow.

---

Date/Time: 2026-11-27 01:59 PM
Developer: Geo

[NOTE: Late commit]

Nothing much during this WFH. I just revisited the R&R tables and seeded some default values. Afterwards, I did some maintenance on the model for a bit and rearranged or recolored a few tables.

---

Date/Time: 2026-11-26 03:56 PM
Developer: Geo

I reviewed the workflows documentation and, from the meager documentation I've put up regarding L&D, I could gather that, despite a lack of clear-cut scheduled cycles and triggers unlike PM and RSP, L&D could be planned in some way. The documentation, itself, identifies an agency annual plan, which could probably include many L&D programs. However, some L&D programs could still be setup or carried out even if not included in the agency's annual training plan. Also, L&D Programs could also be designed to have several 'legs', batches, or cohorts, catering to more recipients even when available venues are with limited capacity. As such, I am making the following changes:

- Added the following tables:
  - **LD_Plan** - annual plans and smaller scale plans may be recorded here
  - **LD_Plan_History** - keeps an auditable log of changes in the LD_Plan records
  - **LD_Program_Proceeding** - split from LD_Program to accommodate multiple legs of trainings under the same program and other L&D-related proceedings, such as planning conferences, deliberations, etc.
  - **ENUM_LD_Plan_Action**
  - **ENUM_LD_Plan_Status**

I also added a few more L&D tables to allow planning of activities and teams.

Also, something I noticed in the current model as I am working, an LD program is modelled to come after an HR development need is recognized. I hope this model holds for future situations.

I might focus on other tables tomorrow or resume with coding. I really hope I could restart coding already, as I am starting to get bored with the redesign.

---

Date/Time: 2026-11-25 04:23 PM
Developer: Geo

I have finished revisiting the PM tables, also adding the RSP_Issuance and PM_Issuances to hold references to issuances related to both RSP and PM. I have also though of adding history tables related to both RSP_Cycle and PM_Cycle, but I refrained from doing so, as the data regarding phases, proceedings, and other records could already account for most actions related to these pillars. If there will be other tracking data needed, we could probably add them later.

Afterwards, I started revisiting the Learning and Development-related tables. Honestly, this feature set is the most incomplete part, probably due to my meager knowledge of the process back in the initial design. There are only two tables, LD_Program and LD_Recipient, the names for which are pretty self-explanatory. However, the current model doesn't quite show the connection between PM and L&D, as, ideally they should be connected and most of the L&D Plans should be prepared according the results of PM. As such, I added:

- **LD_Need** - a junction table that collects the development needs identified and action plans formulated after a PM cycle into a summary for HRD Committee consumption.
- **Org_Development_Need** - a free-styled report of an organizational unit stating their unit's HR development needs.
- **LD_Org_Need** - a junction table that collects units' HRD needs into a summary for HRD Committee consumption.
- **LD_Needs_Summary** - the summary collects all personal and organizational HRD needs, which may then be referenced when planning a training/L&D program to address those needs. This may also reference a PM Cycle if these needs are gathered from the end of that PM Cycle. An issuance offers, announces, or mandates an L&D Program, it may also be referenced, as well.
- **LD_Needs_Program** - a junction table for LD_Needs_Summary and LD_Program.
- **LD_Program** - records all L&D programs initiated or managed by the organizational unit.

I'll continue revisiting/revising L&D tomorrow.

---

Date/Time: 2026-11-24 03:59 PM
Developer: Geo

Today's a bit hectic, but not for my own work. I had to attend a demonstration of a document tracking system, which was quite enlightening indeed, while analyzing the discrepancies in a prepared HDMF remittance list on the side. I tried to continue revisiting the Performance Management tables, though I am only able to cover a few. I did try insert seeds in the ENUM_Competency_* tables, basing them from the IPCRF.

I hope I can focus on my work tomorrow...

---

Date/Time: 2026-11-23 01:12 PM
Developer: Geo

I have revisited the RSP tables in the model. Aside from filling in seed values and specifying, I merely added an IER_Qualification_Snapshot to store a snapshot of a job applicant's qualifications before Comparative Assessments, as there had been times when the CAR is wildly different from the precedent IER.

I also started revisiting the PM (performance management) model. It went smoothly until I got to the PM roles. The PMT is composed of members with roles similar to the HRMPSB and/or its subcommittees. However, it also has three special roles: ratee, rater, and approver. Not much issues can be seen in the approver role, however, there are employees that function as both rater and ratee. Likewise, the roles rater and ratee have a relationship that is unlike the roles already defined in ENUM_Team_Role. To address this issue, I reduced the ENUM_PM_Role into just the three performance management roles (ratee, rater, approver) and generalized the PMT roles in the Team-related tables, instead.

---

Date/Time: 2026-11-20 01:52 PM
Developer: Geo

Today is mostly maintenance of the model, just rearranging some stuff. We had a power outage at home, but I managed to find another place with electric power for my WFH. Although, I kept things light and will resume the revisiting of the tables on Monday.

---

Date/Time: 2026-11-19 02:44 PM
Developer: Geo

I continued revisiting and reworking the RSP tables and made the following significant changes:

- Renamed Item_Publication to Vacancy_Publication to reflect the intent better.
- Deleted ENUM_RSP_Level and reused ENUM_Org_Level, as they share a similar hierarchy, although some of the organization levels might not be usable for RSP (recruitment, selection, and placement) usage.
- Populated ENUM table values wherever applicable.

---

Date/Time: 2026-11-19 02:20 PM
Developer: Geo

It took me a long time before updating DevNotes. I had been stuck up since Friday, November 13th, as I had been revisiting the Payroll tables after I finished revisiting the Plantilla and Position management tables. The payroll database model had changed significantly and, through continuous brainstorming sessions with Copilot, a few business rules for the payroll subsystem design and workflow had been established. The suggested database model and the said business rules are described in the files located in the following subdirectory path of the project directory:

> ```[PROJECT_DIRECTORY]/.docsanddesign/Payroll Design/```

The database model described is not the exact payroll feature layer database model, but most of it served as the basis of the redesigned payroll model. Meanwhile, the business rules will serve as a guide to both system engineers and Payroll personnel in the implementation and use of the system in payroll procedures. These business rules for payroll shall also form part of the official documentation once the system is fully functional.

---

Date/Time: 2026-11-12 09:48 AM
Developer: Geo

I finalized the Plantilla tables and continued with the Position-related and Designation-related tables. The following tables are now in the model:

- Plantilla_Item
- Plantilla_Item_History
- Plantilla_Item_Lineage
- Position
- Position_History
- Position_Lineage
- ENUM_Item_Status
- ENUM_Item_Action
- ENUM_Position_Usage_Type
- ENUM_Position_Status
- ENUM_Position_Action

While going through the tables, the following rules were established and should be included in any future documentation of the system with respect to Plantilla Item, Position, and Designation Management:

- A new item number always creates a new Plantilla_Item record.
- Lineage groups related records.
- History records explain why records are related.
- Ownership determines jurisdiction.
- States describe current condition.
- Actions describe what happened.

---

Date/Time: 2026-11-12 06:42 AM
Developer: Geo

[This is a late update]

Yesterday, I resumed with revisiting the tables in the database model. However, I hit some snag in the Plantilla item and Position management tables. It became clear quickly that the current model for Plantilla and positions management is somehow weak in the history recording and auditing departments, as it can't possibly record the evolution of positions and Plantilla items, not to mention track the lifetime of Plantilla items. So I started some painstaking revamp of this part of the model. I came up with the following tables (excluding ENUM tables):

- Position
- Plantilla_Item
- Plantilla_Item_History
- Plantilla_Item_Lineage

I will continue working on this today, so the above tables might still change.

---

Date/Time: 2026-11-10 03:54 AM
Developer: Geo

Today, I set out to update the ToDo list. I updated a few items that need updating due to changes in the design and added a few more. Employee Discipline is now just the Case Registry, as I realized that implementing a complete feature set for discipline and grievance need more planning than anticipated, so I decided to push its full design and implementation to the subsequent development cycles. Then, I realized that proceedings are still not implemented and teams are still underdeveloped. I decided to convert case proceedings to a more general proceedings entity so it can be used not just in case proceedings, but even in RSP evaluations or regular meetings of HRM committees.

The following tables were added into a Proceedings Data diagram in the database model:

- Proceeding - use to setup various proceedings such as meetings, seminars, deliberations, etc. A team is assigned to handle each proceeding
- Proceeding_Participant - an employee that attends or participates in the proceedings via the system
- Participant_Log - records participant check-ins and messages. May be used for online chat messages
- Proceeding_Minutes - records minutes of the proceedings; May record multiple minutes
- Proceeding_Document - attached generated or uploaded documents
- ENUM_Proceeding_Type

I also began revisiting the diagrams in the model, inserting/updating seed rows and adding relationships to the Tags table along the way. I also discovered that some ENUM tables had been inadvertently renamed, likely due to the duplication of tables. I'll be checking for all that had been affected.

I encountered the incomplete seed list in ENUM_Eligibility_Type, which I decided to defer the completion of for now.

I also hit a snag in the Plantilla_Item table, something related to the evolution, replacement, or abolition of either or both an item and a position. I will need to quickly redesign this very soon with minimal changes to the design of the other modelled tables. Just to clarify, a position can be created, filled, vacated, upgraded, retitled, replaced, frozen, or abolished, and a Plantilla item can be created, filled, vacated, reclassified, retitled, renumbered, converted, frozen, marked as coterminous to the incumbent, or abolished. I should find a middle ground between the two status sets and redesign the two tables to have a historical or succession record. There are also suggestions to store events rather than statuses.

Another thing: we should add a function to update ages when birthdays are available, as age cannot be flagged as generated, since birthday data is not always available for reference.

I still have a long road ahead...

---

Date/Time: 2026-11-09 03:44 PM
Developer: Geo

I renamed Allowance to Compensation_Entitlement, so it can cover more types of benefits and compensation. I also renamed Loan_Deduction to Deduction_Code, as deduction codes is its only significant content. From here on, I will need the input of the Payroll Officer to proceed with the payroll tables design.

I also proceeded to design tables related to employee discipline, grievance, and the like. I went to create the following tables:

- Case
- Case_Party
- Case_History
- Case_Document
- Case_Tag
- ENUM_Case_Type
- ENUM_Case_Category
- ENUM_Case_Status
- ENUM_Confidentiality_Level
- ENUM_Case_Role

Finally, I have added the single Log table to record all user operations. I have also added a Tag table to the model and combined both Tag and Case_Tag under the Tag Data diagrams. Then, I hit a snag: how do I connect multiple types of data to one or more tags? Case_Tag was easy, as it directly connects tags with cases. Nevertheless, I came up with a not-so-elegant solution: a data tag that any type of data can refer to which connects the data to the actual tags. I cycled through many other solutions, eventually settling on the tables Tag, Tag_Item, and Tags. Tags will be the junction table that will connect all tag data to all other tables.

The database model is now 98%-99% complete. What's left is to add tags references to concerned tables, consult the Payroll Officer regarding payroll data design, enter all seed entries, and finalize the database model before deploying it for testing. I don't have enough time to add these to the ToDo and I don't have any other helper, so I guess I would just refer to the DevNotes, instead, for now.

---

Date/Time: 2026-11-09 10:01 AM
Developer: Geo

I added the following payroll-related tables to the model:

- Billing - will contain the data of employees' loan payment schedule from billers/public lending institutions (PLIs)
- Loan_Deduction - will group billing data according to PLIs and deduction codes
- Allowance - specifically assigned allowances/compensations that are regularly credited
- Payee - added to ensure that each payroll has a specific list of employee-payees; may be used to facilitate the indirect grouping of compensation and deduction entries according to payee

The definition of the Allowance almost duplicates the core structure of the ENUM_Compensation_Type table, but it is retained as such to allow for specific (non-generalized) assignments of these allowances.

Payroll tables are mostly done. However, I need direct inputs from the Payroll Officer before finalizing things.

---

Date/Time: 2026-11-06 02:56 PM
Developer: Geo

I mainly just modified the layout of some ERD in the model. No big changes, just tried to make some of the recent diagrams more readable, specifically Employee data and Payroll data diagrams. However, the most significant change is renaming the Agency_Contribution table to Employer_Contribution. What remains to be done for the payroll data diagrams is to add the tables related to billing and allowances. Billing is assigned by PLIs/biller organizations to the employee. I am thinking of something similar for the allowances, but implicitly understood as assigned by the employer and has effective and end dates. These tables will facilitate the computation of compensation and deduction entries in the payroll.

---

Date/Time: 2026-11-05 07:16 AM
Developer: Geo

Here are the things that the system (and the Payroll Officer) will do whenever a regular payroll is prepared for a period (default is for a whole month):

1. Employees and employee information updates for payroll integration
2. Uploading of billing data according to date of receipt and workflow procedure.
3. Trigger creation of payroll for specified period.
4. Create compensation items for basic salary/wage
5. Create compensation items for overtime pay (if applicable)
6. Create deduction items for mandatory government contributions (GSIS, PhilHealth, Pag-IBIG/HDMF)
7. Create compensation items for taxable incentives and allowances
8. Create deduction items for withholding tax (if applicable)
9. Create compensation items for PERA and other allowances and incentives (non-taxable and with annual tax threshold)
10. Create deduction items for voluntary contributions
11. Create deduction items for all loan payments.
12. Add prepared salary adjustment compensation/deduction items, if required.
13. Add tax adjustment compensation/deduction items, if required.
14. Generate PDF version of the payroll (for printing, e-signing, or wet signature).
15. Print payroll.
16. Print payslips (no PDF versions of payslips will be generated).

Here are the things that the system will ask whenever a supplemental payroll is prepared, although some of these may be prepared even before a payroll is prepared.

1. Specific employees to be included as payee
2. Compensation and deduction item types to include per employee-payee
3. Whether to recompute tax based on compensation entries (except for salary adjustment and tax adjustment items)

The net pay for each payee in the payroll will not be recorded but will be aggregated from the recorded compensation and deductions.

I have also compiled a salary table from all the salary schedules that I could find covering the years 1989 to 2027. It is currently for OCR and visual re-auditing to ensure accuracy. Please see the file Philippine_Civilian_Government_Salary_Schedules_1989_2027.xlsx.

---

Date/Time: 2026-11-04 04:58 PM
Developer: Geo

Me pondering on the way home: maybe we should now also add the tables that will serve as queues for recipients of monetary incentives and step increments. I am thinking of covering not just loyalty incentive but of other monetary incentives as well. These may be put in the R&R data diagram, but payroll processing will refer to these, whenever necessary.

Speaking of queues, we might also need to plan queues for different categories, such as soon-to-retire employees (captured/filtered according to age). Business logic or manual filtering may be used for these queues/categories. This shall have a very low priority, for now, although it might prove to be useful in the long run, as it could potentially make the system more flexible in profiling/categorizing people for various purposes within the bounds of law and policy.

---

Date/Time: 2026-11-04 04:03 PM
Developer: Geo

While pondering about the design of the payroll-related tables, I've gotten into thinking about the usual payrolls processed. I've determined them to be the following:

- Regular Payroll - This is the monthly payroll where compensation is computed for each employee-payee integrated into the payroll. Standard payroll items will be automatically included in the computation of this payroll.
- Supplementary Payroll - This is the payroll prepared in cases where employee-payees cannot be directly integrated into the regular payroll, particularly in the case of new hires. This may also be prepared if waiting for the regular payroll processing cycle will cause considerable delays in crediting the compensation of employee-payees. Payroll items may be specified and prepared beforehand (e.g., selected from a queue). Taxation and other deductions may or may not be included, depending on the payroll items included.

Other payroll-related tables may be created later after consultation with the Payroll Officer. After payroll, will be employee discipline and proceedings (all types).

---

Date/Time: 2026-11-03 12:22 AM
Developer: Geo

Inserted several payroll related tables in the model in the Payroll Data diagram. Payroll table will define the payroll type and period. Payroll_History table will record actions done on the Payroll as it is processed. Compensation will hold the compensation data of each employee for the payroll period. 3 ENUM tables were also added.

Deductions, such as for mandatory and voluntary government contributions, taxation, insurance premiums, and loan payments are still not yet modelled.

---

Date/Time: 2026-10-30 4:45 PM
Developer: Geo

Workload management tables have been inserted in the model in the Workload Management Data diagram. Corresponding item in ToDo has been added and updated. To describe the changes, __Workload__ is transacted either from an employee's set of duties or from a set of tasks assigned by a supervisor (dutyId is optional in this case), whereas Workload_Transaction carries relevant time and status data. ENUM_Workload_Status has been seeded with pre-defined statuses. If the dutyId is not defined, the task will be considered as 'Other Tasks'.

---

Date/Time: 2026-10-29 6:00 PM
Developer: Geo

The database model, DB-ERD.mwb, has been updated with new tables for tracking attendance and leaves. Tables for holding data on documentary requests and RSP applicant checklists have been likewise created. The biggest part that remains to be modelled for the database are the following:

- Payroll (Compensation, Benefits, Taxation) - This group might now become a priority feature ever since PRIME-HRM has been replaced by PRIME-ESG.
- Workload management - already started with Workload table related to Duty table. This will record data similar to what business process/workload tracking software handle. In such software, the employee transacts a process/task when beginning work on that process/task and, upon completion, records quantified results of the task (e.g., number of documents processed, number of subject classes handled). Low priority feature, but great for task and performance monitoring, tracking, and auditing. Since I consider this low priority anyway, I wont be incorporating a feature to upload snapshots/screenshots and other MOVs for now, as, if necessary, these things have to be verified face-to-face and manually, anyway.
- Policies and employee discipline
- Loyalty incentive and step increment recipients tracking - These might be better created after the Payroll-related tables had been created.
- Tag table - Connect different pieces of data; very useful for searching, filtering, and relating data to each other.
- Log table - Very important system feature, especially for digital governance.

All these tables and table groups are very important so they have to be modelled before the database can finally be deployed. But then again, I may have to revisit each table again to ensure that entity relationships are properly setup...

Regarding initial setup of the system, particularly during initial deployment, there is a need to ensure that configuration are properly captured into config.mjs and the databases with inserts are properly deployed so that the system is in a usable state right after setup. We need to verify that these are implemented:

- Initialization of the database(s); in cases of reinitialization/refreshing of the system, database backup flows should be incorporated.
- Setting up of initial database and system users.
- Capturing and recording of system and database settings.

Do note that some of these are not yet in the ToDo.md file. These will have to be added as well and included in the prioritization of tasks.

---

Date/Time: 2026-10-22 03:50 PM
Developer: Geo

_This note is last edited: _2026-10-28 08:15 PM.__

Let us fine tune the design first according to actual requirements in operations. However, call me out if you see gaps in the design.

Now, let's talk about attendance. In current/manual workflows, the attendance is currently tracked per working day either via biometrics or via time cards marked manually or using bundy clocks. This is due to the lack of attendance-capturing equipment in some units/schools. Upon deployment of the system, attendance status will therefore be considered either tracked or untracked. Some employees may have their attendance specified as tracked beforehand, specifically those in the Schools Division Office which has a biometric attendance scanner installed. Likewise, if their attendance data is automatically recorded via biometrics or manually uploaded to the system using a specific file format, their attendance shall also be considered as tracked. The attendance status may also be updated if they are covered by specific approved documents, such as leave forms, travel orders, travel authority, official issuances, or legal decrees. Once an employee clocks in via biometrics or their attendance data is uploaded to the system, their attendance status is then recomputed to fit into the following statuses:

- Present - employee clocks in on time or within the applicable grace period (if any); will change to either Half Day or Undertime if employee clocks out too early; the Present status will override any preset statuses but will not override the effects of the coverage of approved documents.
- Absent - no time ins or time outs were recorded; no coverage of approved documents; no attendance record during an employee's official time; may become AWOL if no leaves are filed within thresholds.
- Late - employee clocks in after the start of their official time or after the applicable grace period (if any); also called as 'Tardy'.
- Half Day - clocks in and clocks out within specified thresholds for half day.
- Excused - any absence, tardiness, undertime, or half day not covered by approved documents may be excused through the discretion of authorized parties, such as both the HRMO and top management.

The following statuses may be preset, depending on employee requests and other considerations. As such, these statuses may only be set once the required documents are either approved electronically or a scan of the required approved document is uploaded. Once set, they may only be manually reset to another value by a user with sufficient privilege. As such, changes to the attendance status shall be recorded. Setting of these statuses may be done individually or en masse, when an HRMO or an authorized HRM staff either uploads the approved document or reviews an electronically approved document. (Note: This has a consequence of requiring the review of approved documents by the HRMO or by authorized HRM staff. Likewise, when a document type is defined, its scope shall also be identified as either Individual, Group, or All, where a Group scope will allow the selection of more than one applicable employee or unit/school).

- On Leave - requires an approved leave form
- On Travel - requires the issuance of either a travel order or a travel authority
- On Remote Work - requires an official issuance
- Half Day - requires an approved leave form or an issuance if to be set in advance; Present status

Thresholds for grace periods will be added to the data of shifts/schedules and the system settings. Thresholds for early clock ins and for determining half days and undertimes will also be added to the system settings.

An attendance record could be automatic through biometrics capture or manually uploaded or encoded into the system. The following modifies an existing attendance record or creates a new one:

- clock in (start of shift)
- clock out (lunch; optional)
- clock in (lunch; optional)
- clock out (end of shift)
- the approval of leaves
- the issuance of a memorandum, authority, or order
- the excuse of an absence by appropriate authorities

Being both late and undertime will not necessarily be considered as half day. This means that both anomalies should also be tracked in the attendance record. Likewise, what will be considered as half day will largely be defined by policy which could consider any or any combination of the following factors:

- number of hours worked
- clock in time
- clock out time
- approval of authorized parties (similar to excused)

---

Date/Time: 2026-10-22
Developer: OC
ATTN: Geo

**Source notes and TODOs consolidated.** The 17 inline `TODO` comments in
`src/modules/janus.mjs` and the `TODO:` blocks carried in the commit messages
have been consolidated into `.docsanddesign/ToDo.md`. The long auth-model note
and the commented-out tab implementation have been moved into this file;
short comments that explain the code beside them were left in the source, as
were all CSS comments. No source file now carries a `TODO` marker.

Migrated entries are listed below, each with a blank `Date/Time` line to mark
it as an original rather than a new note. They are ordered as they were found
in the source, with the first found at the bottom.

Items that were already done, or that duplicated other entries, were dropped
from the list rather than carried forward.

---

Date/Time:
Developer: Geo

Commented-out tab implementation, superseded by the external
`src/public/js/tab.js` (`TabControl`). Kept here for reference; the
`tabbed-display` / `tabbed-data` markup it targets no longer exists in
`emre1.ejs`.

```javascript
(function () {
  var root = document.querySelector('.tabbed-display');
  if (!root) return;
  var bar = root.querySelector('.tabs');
  var panels = Array.prototype.slice.call(
    root.querySelectorAll(':scope > section[role="tabpanel"]'));
  if (!bar || !panels.length) return;
  root.classList.add('js-tabs');

  function labelOf(panel) {
    var h = panel.querySelector('h2.tab');
    return h ? { text: h.textContent.trim(), title: h.getAttribute('title') || '' }
             : { text: panel.id || 'Section', title: '' };
  }

  var buttons = panels.map(function (panel, i) {
    var lab = labelOf(panel);
    var btn = document.createElement('button');
    btn.type = 'button';
    btn.id = 'tabbtn-' + panel.id.replace(/^tab-/, '');
    btn.setAttribute('role', 'tab');
    btn.setAttribute('aria-controls', panel.id);
    btn.textContent = lab.text;
    if (lab.title) btn.title = lab.title;
    btn.addEventListener('click', function () { activate(i, true); });
    bar.appendChild(btn);
    panel.setAttribute('aria-labelledby', btn.id);
    return btn;
  });

  function activate(i, pushHash) {
    buttons.forEach(function (b, j) {
      var on = i === j;
      b.classList.toggle('active', on);
      b.setAttribute('aria-selected', on ? 'true' : 'false');
      b.tabIndex = on ? 0 : -1;
      panels[j].classList.toggle('active', on);
    });
    if (pushHash && panels[i].id) {
      try { history.replaceState(null, '', '#' + panels[i].id); } catch (e) {}
    }
  }

  bar.addEventListener('keydown', function (e) {
    var cur = buttons.indexOf(document.activeElement);
    if (cur < 0) return;
    var next = null;
    if (e.key === 'ArrowRight') next = (cur + 1) % buttons.length;
    else if (e.key === 'ArrowLeft') next = (cur - 1 + buttons.length) % buttons.length;
    else if (e.key === 'Home') next = 0;
    else if (e.key === 'End') next = buttons.length - 1;
    if (next !== null) {
      e.preventDefault();
      buttons[next].focus();
      activate(next, true);
    }
  });

  var start = 0;
  if (location.hash) {
    var at = panels.findIndex(function (p) { return '#' + p.id === location.hash; });
    if (at >= 0) start = at;
  }
  activate(start, false);
})();
```

*(moved from `src/views/emre1.ejs`, lines 228–296)*

---

Date/Time:
Developer: Geo

KAORI-DB-NOTE — auth model as implemented in `.docsanddesign/DB-ERD.mwb`
(schema IHRMIS, `User Data` diagram). Applied 2026-10-02 via
`tools/mwb-edit.mjs apply --spec /tmp/opencode/auth-spec.json`
(new `alterColumns` op); `wbcheck` structural + type checks passed and
MySQL Workbench 8.0.47 opens the model cleanly (126 tables, 13 diagrams).
----------------------------------------------------------------------------
DELTAS vs the original handoff (per owner decisions):
- `User.username` widened VARCHAR(100) -> VARCHAR(250): signup/login take
  emails (`User_Login.email` is 250), so 100 would truncate long addresses.
- `User.status` / `User_Login.provider` / `OAuth_Account.provider` are
  TINYINT UNSIGNED FKs to retained ENUM tables (NOT native MySQL ENUMs),
  so future statuses/providers need data rows, not DDL:
    ENUM_User_Status(status): 0: Not specified, 1: Active, 2: Inactive,
      3: Separated. `User.status` DEFAULT 1, RESTRICT on delete.
    ENUM_OAuth_Provider(provider): 0: Not specified, 1: Local, 2: Google,
      3: Microsoft 365. `User_Login.provider` DEFAULT 1, RESTRICT.
    ENUM_User_Type(user_type): 0: Not specified, 1: External, 2: Employee.
      `User.user_type` DEFAULT 1, RESTRICT. (Tabled for future user types.)
  `User.user_type` native ENUM dropped; `Verification_Token.purpose` stays
  native ENUM('signup','verify_alt','reset','link') (a purpose, not a ref).
- `User.password_hash` VARCHAR(255) NN (argon2); + `failed_attempts`,
  `locked_until`, `created_at` (DEFAULT CURRENT_TIMESTAMP), `updated_at`
  (DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP — folded into the
  default expression: GRT has no column-level ON UPDATE key, Workbench
  forward-engineers `DEFAULT <value>` verbatim so the SQL stays valid).
- `Verification_Token` gains lookup index `idx_Verification_Token_hash`
  (verifyUser looks tokens up by hash); `loginId`/`granted_by`/`decided_by`
  intentionally carry NO FK (insert-ordering); table/column names match this
  file's queries exactly. All user-owned rows CASCADE from User; shared
  refs (Role, Right, ENUMs) are RESTRICT. Junctions use composite PKs.
----------------------------------------------------------------------------
NOTES: keep `Email_Address` (Person contact) separate from `User_Login`
(auth identity). DepEd users MAY keep non-DepEd alt local emails; they just
may never use a @deped.gov.ph address in the email-login path. PM_Role and
ENUM_PM_Role are performance-cycle roles — DO NOT reuse for system RBAC.

*(moved from `src/modules/janus.mjs` — the ACTION ITEMS and BACKLOG sections
of the original have been split out into `ToDo.md`)*
