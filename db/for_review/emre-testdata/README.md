# EmRE pioneer fictional dataset — 15 employees

Generated 2026-12-22. **All personal data is fictional**: invented name
combinations, `FICT-`-prefixed government IDs, dummy `555` phone numbers,
`@example.com` emails, and dummy street addresses in Sto. Tomas City.
Employee numbers are **8-character numeric** (`00000001`…`00000015`),
distinct from real 7-character numbers (owner decision, superseding the
brief's earlier `FICT-EMP-` suggestion).

## Import (DBHOST, Workbench SQL Editor — Execute All)

**Preferred: `00-import-all.sql`** (sections 01 → 06, one session):

| # | File | Contents | Expected new rows |
|---|------|----------|-------------------|
| 1 | `01-fixtures.sql` | 9 locations, 27 addresses, 3 fictional external orgs | +9 / +27 / +3 |
| 2 | `02-persons-contacts.sql` | 15 persons, 72 identifications, phones/emails, citizenship, 1 disability, 5 skills, 3 hobbies, 3 character references | +15 persons |
| 3 | `03-employees-incumbency.sql` | 15 employees, 18 incumbency rows (14 current + MT II history ×2 + 1 separated + 1 OIC-designation), 1 designation | +15 / +18 |
| 4 | `04-pds.sql` | Education 37, Training 27, Work Experience 32, Eligibility 15 (1 CSEPR), Voluntary Work 3, Awards 3 | as listed |
| 5 | `05-job-descriptions.sql` | 8 duties, 6 Job_Description links, 2 Terms of Reference | as listed |
| 6 | `06-validation.sql` | Read-only count SELECTs | — |

Prerequisites: current schema with cleaned reference, eligibility, salary,
and plantilla bundles already imported (this dataset binds to their
organizations, positions incl. School Principal titles, eligibility codes,
2026-T3 salaries — `NBC 601` — and the 21 `FICT-` plantilla items);
FK checks enabled. Idempotent lookup-or-insert throughout, with an
employee preflight (aborts if an empno already belongs to a different
person). Load-verified 2026-12-22 on a throwaway full chain, twice clean.

## Roster (for owner review)

Salary grade/step = incumbency salary lookup in the 2026 third tranche
(`NBC 601`); `*` = extrapolated grade where the template is still
SG-NULL (pattern-based, flagged): AO I→10, Accountant I→16,
Planning Officer II→15, Administrative Aide V→5.

| Empno | Name (fictional) | Position @ station | Planilla item | Status | Salary SG/step |
|---|---|---|---|---|---|
| 00000001 | Villanueva, Ana Marie D. | Teacher I @ San Jose NHS | …TCH1-000101 | Permanent | 11/1 |
| 00000002 | Santos, Jose Miguel R. | Teacher III @ San Roque ES | …TCH3-000101 | Permanent | 13/2 |
| 00000003 | Mendoza, Maria Angela C. | Master Teacher I @ North Central ES | …MTCHR1-000101 | Permanent | 18/1 |
| 00000004 | Garcia, Roberto D. | Master Teacher II @ South Central ES | …MTCHR2-000101 | Permanent | 19/1 |
| 00000005 | Torres, Evelyn R. | School Principal I @ North Central ES | …SP1-000103 | Permanent | 19/1 |
| 00000006 | Fernandez, Ricardo M. | School Principal III @ San Jose NHS | …SP3-000101 | Permanent | 21/2 |
| 00000007 | Ramos, Antonio L. | PSDS @ SDO | …PSDS-000101 | Permanent | 22/1 |
| 00000008 | Lim, Grace A. | Education Program Supervisor @ SDO-CID (+ OIC CES) | …EPSVR-000101 | Permanent (+Designation) | 22/1 |
| 00000009 | Aquino, Carlo J. | Administrative Officer I @ SDO-SGOD | …ADOF1-000101 | Permanent | 10/1* |
| 00000010 | Sy, Kristine P. | Accountant I @ SDO-SGOD | …A1-000101 | Permanent | 16/1* |
| 00000011 | Dela Peña, Marco V. | Information Technology Officer I @ SDO-SGOD | …ITO1-000101 | Permanent | 19/1 |
| 00000012 | Cruz, Jennifer L. | Planning Officer II @ SDO-OSDS | …PLO2-000101 | Permanent | 15/1* |
| 00000013 | Bautista, Rodel T. | Administrative Aide I @ North Central ES | …ADA1-000101 | Casual | 1/1 |
| 00000014 | Mendoza, Gloria S. | Administrative Aide V @ San Jose NHS | …ADA5-000101 | Permanent **(CSEPR eligibility)** | 5/3* |
| 00000015 | Corpuz, Danilo F. Jr. | Administrative Assistant II @ SDO-SGOD | …ADAS2-000101 | **Separated (resigned 2025-06-30)** | 8/2 |

Service-record highlights: Master Teacher II carries a 3-row history
(Teacher I 2010 → Teacher III 2016 → MT II 2022, older schedules for
historical salaries); the separated employee's final incumbency uses the
2025 tranche (`NBC 597`). EPSup additionally holds an OIC-CES designation
incumbency (concurrent) with Terms of Reference duties — modeled as a
second incumbency row because `Designation` has no employee column of
its own. Eligibility exceptions by design: Administrative Aide I has **no
eligibility row** ("none required" case); Administrative Aide V's
Sub-Professional eligibility is the CSEPR-flagged one (`is_csepr=1`).

## Modelling notes / deferred fields (per test-data brief §7)

- Fictional external organizations (org_type 0): *Northgate Learning
  Center, Inc.*, *Harborline Systems, Inc.*, *Batangas Community Readers
  Guild* — used for private-sector work history and voluntary work so
  employer names resolve instead of dangling text.
- Not yet backed by the schema (deferred, not invented): parents' names,
  children's details, spouse occupation/employer/contacts (only
  `spouse_name` exists — husband's surname, set only for women whose
  civil status is Married or Widow/Widower; women retain maiden
  middle/family names), employee photo, a School-ID identification code,
  and a dedicated government-service flag on Work Experience (derivable
  from employer organization today).
- Married/widowed women's names were rotated 2026-12-23 to remove the
  family=spouse duplication in the source designs:
  `family_name := old middle_name`, `middle_name :=` newly assigned
  fictional surname (same mapping in the expansion bundle).
- Job duties: Teacher I duties carry PPST indicators (1.1.2, 1.2.2,
  5.1.2); AO/OIC duties are PPST-free. `KRA_Domain` is left NULL — no
  MFO/KRA reference rows exist yet.
- Ages are stored as of the 2026-12-22 import date.
- **Names replaced 2026-12-23** with anime/manga/manhwa/legend/myth-inspired
  given names (Phyllis remap, archived in
  `db/for_review/emre-expansion/designs/`); middles/families and the
  `spouse_name` rule above were preserved/recomputed accordingly.

## Post-import validation queries

```sql
SELECT COUNT(*) FROM Employee WHERE LENGTH(empno) = 8 AND empno LIKE '000000%';  -- 15
SELECT COUNT(*) FROM Incumbency WHERE empno LIKE '000000%' AND end_date IS NULL;   -- 15 (14 + 1 designation)
SELECT COUNT(*) FROM Eligibility WHERE is_csepr = 1
 AND personId IN (SELECT personId FROM Employee WHERE empno LIKE '000000%');       -- 1
SELECT COUNT(*) FROM Person p LEFT JOIN Employee e ON e.personId = p.personId
 WHERE e.empno LIKE '000000%' AND NOT EXISTS
   (SELECT 1 FROM Education ed WHERE ed.personId = p.personId);                   -- 0
SELECT COUNT(*) FROM Incumbency i LEFT JOIN Salary s ON s.salaryId = i.salaryId
 WHERE i.empno LIKE '000000%' AND s.salaryId IS NULL;                             -- 0
```
