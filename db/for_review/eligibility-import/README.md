# Eligibility import bundle — ENUM_Eligibility_Type / Resource / Eligibility_Type_Resource

Generated 2026-12-21 from `ihrmis_eligibility_final_preimport_audit.xlsx`
(Eligibility Catalog, Resource Audit, Association Audit sheets).
The workbook is treated as authoritative over the earlier 7-row seeds.

## Import (DBHOST, Workbench SQL Editor — Execute All)

**Preferred: `00-import-all.sql`** — sections 01 → 02 → 03 concatenated
with a single `USE`, in one session.

| # | File | Contents | Expected result |
|---|------|----------|-----------------|
| 1 | `01-enum-eligibility-type.sql` | 90 eligibility codes (89 workbook codes, existing seeds aligned; empty `dbm_abbrev` → NULL; plus retained CES base 1000) | `ENUM_Eligibility_Type` = 90 rows |
| 2 | `02-resources.sql` | 93 web-hosted legal resources (issuances/documents), matched-or-inserted on `(title, web_url)` | `Resource` grows by 93 |
| 3 | `03-eligibility-type-resource.sql` | 117 type↔resource pairs, resolved via the source-key marker in `Resource.description` | `Eligibility_Type_Resource` = 117 rows |

Prerequisites: current schema (269 tables incl. `Eligibility_Type_Resource`;
`ENUM_Eligibility_Type.dbm_abbrev` nullable; `Eligibility.is_csepr` present),
FK checks enabled. The bundle is idempotent — safe to re-run (upserts by
natural keys; resources are looked up before insert; junction pairs use the
unique key). Load-verified 2026-12-21 on a throwaway MariaDB seeded from
`db/schema.sql`: Section 3 alone fails fast (NULL `resourceId`) before
Section 2; the consolidated bundle runs clean twice (90 enum / 93 resources
/ 117 pairs, 0 orphans both times); deleting a linked resource and
re-running restores it and its pairs exactly.

## Decisions applied

1. **All 89 catalog codes included**, plus retained base code **1000**
   (CESE) from the earlier seeding — the legal audit did not reach 1000,
   so it serves as the 1000–1099 CES range base (unlinked for now).
   Provisional historical codes **198, 199, 598, 599** (identity
   unresolved; no associations) are likewise included.
   They sit at the ends of their ranges (100–199 / 500–599), so they can
   be removed later (delete the seed row) without renumbering anything.
2. **Workbook authoritative** over the Dec 18 seeds: overlapping codes
   (0, 100, 101, 500, 501, 600) take workbook name/description/
   abbrev/dbm_abbrev (e.g. 100 = CSSE/CSSP, 101 = BOE with the RA 7160 /
   CSC Resolution 1200865 description). The model Inserts were updated to
   the same 90 rows (89 workbook + retained 1000), so `schema.sql` seed
   inserts match Section 1 exactly.
3. **`doc_type` classified by instrument** where the short name identifies
   it — 42 (Republic Act) ×27, 44 (Presidential Decree) ×1 — and 0 (Not
   specified) elsewhere (65 rows whose source type the workbook does not
   consistently classify: IRRs, circulars, directories, examination
   announcements). The short name (e.g. “RA 8550”) is preserved in
   `issuance_code` either way.
4. **PRC-FISH-2000 URL substituted**: the workbook left it blank (blocker);
   per instruction it uses the judiciary eLibrary link
   `https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/10/40231`
   while elibrary is under maintenance. Replace later with the official
   PRC URL when available (one-row `UPDATE` on `web_url`).
5. **All 93 resources imported**, including 7 with no associations
   (index-only entries); no junction pairs invented for them.
   Duplicate URLs across distinct source keys (e.g.
   `prc.gov.ph/node/7575` ×3; Fisheries exam PDF ×2) are distinct rows —
   matching is on `(title, web_url)`, associations resolve per source key.
6. **Traceability**: `Resource.description` = `Source key: <key>. Imported
   from ihrmis_eligibility_final_preimport_audit.xlsx (2026-12-21).`
   Section 3 resolves `resourceId` through that marker, so it also runs
   standalone after Section 2 in any session (and fails fast with a NULL
   if Section 2 has not run).

## Field mapping

- `ENUM_Eligibility_Type`: workbook columns verbatim; `''` dbm → `NULL`
  (81 workbook rows + retained 1000 = 82 NULLs); 8 non-empty dbm values kept (0 NONE, 100 CSSP, 500 CSP,
  501 PD907, 600 RA1080, 700 PBET, 701 LET, 900 RA4670).
- `Resource`: `title`=Title, `web_url`=URL, `issuance_code`=Short name,
  `hosting_type`=2 (Web), `doc_type` per decision 3 above,
  `description`=source-key marker;
  `issuing_authority`, `date_issued`, `file_path`, `file_size`,
  `checksum_sha256` NULL (not asserted by the audit); `uploaded_by` NULL,
  `uploaded_at` defaults to import time.
- `Eligibility_Type_Resource`: `(eligibility_type, resourceId)` pairs from
  the Association Audit (117). Eligibility codes with no association:
  0, 198, 199, 598, 599, 1000 (retained CES base; audit did not reach it).

## Post-import validation queries

```sql
SELECT COUNT(*) FROM ENUM_Eligibility_Type;            -- expect 90
SELECT COUNT(*) FROM Eligibility_Type_Resource;        -- expect 117
SELECT COUNT(*) FROM Resource r
 WHERE r.description LIKE 'Source key: %';             -- expect 93
SELECT eligibility_type FROM ENUM_Eligibility_Type
 WHERE eligibility_type IN (198,199,598,599);          -- provisional set
SELECT COUNT(*) FROM Eligibility_Type_Resource etr
 LEFT JOIN Resource r ON r.resourceId = etr.resourceId
 WHERE r.resourceId IS NULL;                           -- expect 0
```

## Caveats carried from the audit

- URLs were syntax-checked offline by the audit; live HTTP response and
  legal scope/citation were not exhaustively verified.
- Association sheet status is uniformly “Proposed; legal scope not fully
  verified” — treat pairs as the auditor's proposed linkage, review before
  operational reliance (e.g. eligibility screening).
- Codes 203/204/748 carry CSC-equivalency caveats in their descriptions;
  608 carries a source-heading caution; 900 (RA 4670) is a legacy PSIPOP
  reference, not a conferred eligibility — do not auto-match it.
- To drop a provisional code later: delete its seed row from the model
  Inserts (regenerate `schema.sql`) and `DELETE`/`UPDATE` the live row;
  its range-end placement means nothing renumbers.
