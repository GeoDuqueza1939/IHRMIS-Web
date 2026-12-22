# Salary import bundle — schedules, legal bases, resources, position grades

Generated 2026-12-22 from
`Philippine_Civilian_Government_Salary_Schedules_1989_2027.xlsx`
(Salary_Rates + Issuance_Index; **authoritative for this bundle**) with
position salary grades patterned on `PSIPOP-2025-SAMPLE.xlsx` plantilla data.

## Import (DBHOST, Workbench SQL Editor — Execute All)

**Preferred: `00-import-all.sql`** — sections 01 → 08 in one session:

| # | File | Contents | Expected result |
|---|------|----------|-----------------|
| 1 | `01-rename-school-principal.sql` | Principal I–IV → School Principal I–IV (no-op on fresh installs) | titles renamed |
| 2 | `02-doc-types.sql` | `ENUM_Res_Doc_Type` seeds 55 Issuance, 56 Resolution | +2 doc types |
| 3 | `03-legal-resources.sql` | 33 legal-basis documents (authority + implementing issuances, deduped) | +33 Resources |
| 4 | `04-payroll-legal-bases.sql` | 26 `Payroll_Legal_Basis` rows (one per schedule/tranche) | +26 bases |
| 5 | `05-related-issuances.sql` | 50 basis↔resource joins | +50 junction rows |
| 6 | `06-salary-schedules.sql` | 26 `Salary_Schedule` rows + fail-fast preflight | +26 schedules |
| 7 | `07-salaries.sql` | 6,630 grade/step amounts (monthly) | +6,630 salaries |
| 8 | `08-position-salary-grade.sql` | `salary_grade` set on 36 of 61 templates (25 stay NULL) | 36 graded |

Prerequisites: current schema (269 tables) with the reference-data and
eligibility bundles already imported; FK checks enabled. Idempotent —
safe to re-run (lookup-or-insert/upsert by natural keys; the schedule
preflight aborts if a tag+date already sits under a different legal
basis). Load-verified 2026-12-22 on a throwaway MariaDB over the full
chain (schema → cleaned → eligibility → salary, twice): counts below,
plus the preflight abort exercised by tampering one basis label.

## Insertion order (per schedule)

1. **Resource(s)** for the legal authority and the implementing issuance
   are inserted first (lookup-or-insert on `(title, web_url)`; the
   `SAL-…` source key is kept in `description`, same convention as the
   eligibility bundle).
2. **One `Payroll_Legal_Basis` per schedule/tranche**, labelled:
   `SSL {First|Second|Third|Fourth} Tranche ({year})` for 2009–2027;
   `Salary Schedule effective {Month D, YYYY}` for 1994–1997;
   `Salary Schedule {year}` for 1989/2000/2001/2007/2008 adjustments.
3. **`Payroll_Related_Issuance`** joins the basis to its authority and
   implementing resources (50 pairs; deduped where they coincide).
4. **`Salary_Schedule`**: `salary_tag` = shortened implementing-resource
   name, NBC prioritized (e.g. `NBC 601` for SSL Third Tranche (2026);
   `EO No. 64, s. 2024` for SSL Fourth Tranche (2027), no NBC yet).
   The EO No. 389 (s. 1996) tag legitimately repeats for the two 1997
   schedules — distinguished by `effective_date` everywhere here.
5. **`Salary` amounts** from `Salary_Rates` (all 6,630 rows, including
   the workbook's ~60 OCR-flagged amounts, treated as verified for now).

## Position salary grades (Section 8)

From the PSIPOP sample (each title carries exactly one grade there),
with owner corrections: Teacher IV→14, Master Teacher IV→21, PDO III→18,
ITO II→22, ITO III→24 (ITO I→19 confirmed). School Principal I–IV take
PSIPOP's School Principal grades 19–22 after the rename; Administrative
Aide I takes SG 1 from PSIPOP's "Administrative Aide I (CT)" (CT =
coterminous, stripped). **36 templates graded; 25 stay NULL** —
Teacher V–VII, Master Teacher III/V, EPS I, Administrative Aide II/III/V,
Administrative Assistant IV/V/VI, Administrative Officer I/III, Chief
Administrative Officer, Accountant I/II, Attorney I/II/IV/V, Legal
Assistant I/II, Planning Officer I/II (absent from the sample; note
strict title matching — "Assistant IV" does not inherit "Assistant I").

## Post-import validation queries

```sql
SELECT COUNT(*) FROM Payroll_Legal_Basis;                    -- expect 26
SELECT COUNT(*) FROM Salary_Schedule;                        -- expect 26
SELECT COUNT(*) FROM Salary;                                 -- expect 6630
SELECT COUNT(*) FROM Payroll_Related_Issuance
 WHERE legal_basisId IN (SELECT legal_basisId FROM Payroll_Legal_Basis);  -- expect 50
SELECT COUNT(*) FROM Resource
 WHERE description LIKE 'Source key: SAL-%';                 -- expect 33
SELECT COUNT(*) FROM Position WHERE salary_grade IS NOT NULL; -- expect 36
SELECT position_title FROM Position
 WHERE position_title LIKE 'Principal %';                    -- expect 0 rows
SELECT s.salary_tag, s.effective_date, b.legal_basis_label
  FROM Salary_Schedule s JOIN Payroll_Legal_Basis b
    ON b.legal_basisId = s.legal_basisId ORDER BY s.effective_date;
```

## Caveats

- The salary workbook's own audit sheets flag ~60 amounts as OCR/review
  candidates (46 high priority). Included as compiled per owner decision;
  revisit during later validation.
- NBC numbering differs between workbooks (PSIPOP Salary_Table:
  592/595/TBR for 2024–2026; salary workbook: 594/597/601). This bundle
  follows the salary workbook throughout.
- Resource URLs come from the Issuance Index "Official Source" column
  (shared by the authority and implementing documents of a schedule);
  `issuing_authority`/`date_issued` left NULL — not asserted by the audit.
- `Position.salary_grade` is a per-template data value; the cleaned
  reference bundle's inserts do not carry it — this bundle's Section 8 is
  the update of record (fresh full-chain installs converge to the same
  state).
