# EmRE expansion dataset — 203 additional fictional persons (Phyllis batch designs)

Generated 2026-12-22 by converting Phyllis's batch design workbooks
(`designs/`, keyed consolidated file `EmRE_Expansion_All_Batches_PersonRef_Keyed.xlsx`)
into schema-resolved SQL. Designs: 21 batches in pairs, audited per batch
against the schema by Kaori with feedback to Phyllis between batches.
With the pioneer 15 this completes the planned **218-person** population.
One design inconsistency (REG-137 and APP-AA3-004 shared name + birth
date) was flagged to Phyllis and fixed via her identity errata
(`designs/EmRE_APP-AA3-004_Identity_Errata.xlsx`): APP-AA3-004 is now
**Bernardo Torres Marasigan, 1987-03-14** (REG-137 unchanged).

## Import (DBHOST, Workbench SQL Editor — Execute All)

**Preferred: `00-import-all.sql`** (sections 01 → 07, one session):

| # | File | Contents | Expected new rows |
|---|------|----------|-------------------|
| 1 | `01-fixtures.sql` | Locations + addresses (lookup-or-insert) | addresses by text |
| 2 | `02-persons.sql` | 203 design persons (all distinct after errata), identifications, phones, emails, citizenship | +203 persons |
| 3 | `03-plantilla-positions.sql` | 141 lineage lookups, 138 new plantilla items (+3 pioneer fills), 23 non-plantilla Positions, 2 Vacancies | +138 items |
| 4 | `04-employees-incumbency.sql` | 158 employees, 251 incumbencies (historical salaries resolved) | +158 / +251 |
| 5 | `05-pds.sql` | Education 398, Training 346, Work 283, Eligibility 180 | as listed |
| 6 | `06-applications-accounts.sql` | 25 Job_Applications, 11 external Users | as listed |
| 7 | `07-validation.sql` | Read-only count SELECTs | — |

Prerequisites: schema + cleaned + eligibility + salary + plantilla +
pioneer bundles imported; FK checks enabled. Idempotent throughout
(lookup-or-insert by natural keys; employee + plantilla preflights).
Load-verified 2026-12-22 on a fresh throwaway full chain, twice clean:
218 design persons / 173 employees / 269 incumbencies / 159 FICT plantilla items
in DB totals (incl. pioneer), 0 orphan salaries/supervisors, 0 duplicate
empnos. (First conversion run caught and fixed, in the generator:
blank-supervisor plantilla items, a stray parenthesis in the separated
row pattern, missing `remarks` columns on Vacancy/Job_Application,
one blank work-status, one blank `checked_by`, and a license-expiry
year bug — all covered by the clean re-runs.)

## Composition (design refs → DB)

| Category | New persons | Employees | Notes |
|---|---:|---:|---|
| REG expansion (teachers non-IU 67, IU 29, other 39) | 135 | 135 | empnos 16–150 |
| COS | 10 | 10 | empnos 151–160, non-plantilla positions, 1 renewal case |
| DepEd JO | 3 | 3 | empnos 161–163 |
| LSB JO | 10 | 10 | empnos 164–173 |
| AA III applicants | 10 | 0 | Job_Application vs AA3 vacancy |
| AD6 applicants | 15 | 0 | Job_Application vs AD6 vacancy |
| External persons | 20 | 0 | 11 with test User accounts |
| **Total new** | **203 persons** | **158** | + pioneer 15 = 218 persons |

## Conversion rules applied by Kaori (design completions)

- **Supervisor assignment:** 37 design plantilla items had blank
  supervisors; assigned by org — school items → ASDS pioneer item,
  CID (org 6) → CES pioneer item, SGOD (org 5) → CAO pioneer item,
  OSDS (org 4) → ASDS, SDO-direct (org 3) → SDS. Three items
  (CES/CAO/PSDS `…-000101-2026`) are incumbents filling the pioneer
  supervisor items — not recreated.
- **`spouse_name` normalization (owner rule, 2026-12-23):** husband's
  surname only, set solely for women with civil status Married or
  Widow/Widower (86 design values nulled, 56 reduced to surname);
  women retain maiden middle/family names. Same rule in the pioneer
  bundle and the live migration. Follow-up rotation the same day:
  `family_name := old middle_name`, `middle_name :=` newly assigned
  fictional surname (unique per carrier) — eliminates the
  family=spouse duplication in the source designs.
- **Historical incumbency salaries:** latest schedule effective on/before
  the incumbency start, grade from the historical position title, step 1.
- **Person names replaced 2026-12-23** per Phyllis's Name_Remap +
  Pioneer_Name_Revision workbooks (archived in `designs/`): anime/manga/
  manhwa/legend/myth-inspired given names for all 218 design persons;
  middles/families from the remap; `spouse_name` only for women with
  civil status Married or Widow/Widower (husband's surname, distinct
  from her middle/family names). Applied live by personId-matched
  transaction and patched into both bundles' Person inserts.
- **Corrected steps** from `B01-02_Person_Completions` override salary
  step + plantilla authorized step (empno 16: 1→7; empno 30: →5).
  **EPS II salary grade 16** (template value) overrides the design's 15.
  Accountant II SG16 / AO III SG14 kept as documented extrapolations.
- **Review placeholders resolved:** Position `fund_source` (COS/JO→MOOE 1,
  LSB→SEF 3), `salary_period`=6; User `user_type`=1 (External),
  `status`=2 (Active) with the designs' non-usable FICT password hashes;
  blank `checked_by` → pioneer EPSup empno `00000008`; blank work
  `employment_status` → 0 (Unknown); blank LET/CPA license expirations
  → conferment +5 years.
- **Dates** converted from Excel serials; **blood types** in completions
  mapped from text (`O+`→4 etc.); **addresses** first-listed = present,
  second = permanent, birthplace = present address; locations parsed
  from the designs' location strings (lookup-or-insert).
- `Vacancy`/`Job_Application` have no `remarks` column in the schema —
  design remarks for those rows are not stored (edge-case flags remain
  in the design workbooks + roster).

## Post-import validation queries

```sql
SELECT COUNT(*) FROM Employee WHERE LENGTH(empno) = 8;                 -- 173
SELECT COUNT(*) FROM Person;                                            -- 220 (218 design + 2 legacy seed accounts)
SELECT COUNT(*) FROM Plantilla_Item WHERE plantilla_item_number LIKE 'FICT-%';  -- 159
SELECT COUNT(*) FROM Job_Application;                                   -- 25
SELECT COUNT(*) FROM User WHERE user_type = 1;                          -- 11
SELECT COUNT(*) FROM Eligibility WHERE is_csepr = 1;                    -- 1 (pioneer Aide V)
SELECT COUNT(*) FROM Incumbency i LEFT JOIN Salary s ON s.salaryId = i.salaryId
 WHERE s.salaryId IS NULL;                                             -- 0
```

## Source designs

`designs/` contains Phyllis's batch workbooks as downloaded (Batch 1
draft superseded by the 01–02 REVISED file, plus the keyed consolidated
workbook used for conversion). Category/edge-case intent (QS exceeders,
missing-qualification and incomplete-documentation applicants, the
HRMO-interpretation case, renewed COS engagements, externally-accounted
users without applications) is documented per batch in those files'
README/Roster sheets.
