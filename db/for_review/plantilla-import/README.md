# Plantilla fixtures — fictional items patterned on PSIPOP-2025 sample

Generated 2026-12-22. **Structure only** was taken from
`PSIPOP-2025-SAMPLE.xlsx` (1,240 plantilla rows, personal data redacted in
the source): item-number families, one salary grade per title, step
distribution (mostly step 1), and area-code modals. No actual item numbers
or incumbent data were carried over.

## Import (DBHOST, Workbench SQL Editor — Execute All)

**Preferred: `00-import-all.sql`** (lineage → items, one session).

| # | File | Contents | Expected result |
|---|------|----------|-----------------|
| 1 | `01-plantilla-lineage.sql` | 21 `Plantilla_Item_Lineage` rows | +21 lineage rows |
| 2 | `02-plantilla-items.sql` | 21 fictional `Plantilla_Item` rows + fail-fast preflight | +21 items |

Prerequisites: current schema with the cleaned reference bundle imported
(positions incl. School Principal titles; organizations 3–39); FK checks
enabled. Idempotent: lookup-or-insert by item number; the preflight aborts
if an item number already exists with a different position/org/supervisor.

## Item-number pattern

`FICT-DECSB-<family><rank>-<6-digit serial>-<year>` — the PSIPOP pattern
(`OSEC-DECSB-TCH1-######-YYYY`) with `OSEC-` replaced by `FICT-` per owner
instruction, so fictional numbers are unmistakable yet structurally
identical. Families follow the sample: TCH (Teacher), MTCHR (Master
Teacher), SP (School Principal), SDS/ASDS/CES/PSDS/EPSVR (division roles,
no rank digit), ADOF (Administrative Officer), A (Accountant), ITO
(IT Officer), PLO (Planning Officer), ADA (Administrative Aide),
ADAS (Administrative Assistant). The CAO family code is assumed
(absent from the sample).

## Roster (21 items)

Supervisor-only items (6): SDS root (self-supervised), ASDS, CES, CAO,
and two vacant School Principal I items heading the schools that host
employees without an employee-principal. Pioneer employee items (15)
carry their reserved Phase-3 employee numbers (8-character numeric).

| Item number | Position | Org (subunit) | Supervisor | Step | Future empno |
|---|---|---|---|---|---|
| FICT-DECSB-SDS-000101-2026 | Schools Division Superintendent | SDO (OSDS) | itself | 1 | — |
| FICT-DECSB-ASDS-000101-2026 | Assistant Schools Division Superintendent | SDO (OSDS) | SDS | 1 | — |
| FICT-DECSB-CES-000101-2026 | Chief Education Supervisor | SDO (CID) | ASDS | 1 | — |
| FICT-DECSB-CAO-000101-2026 | Chief Administrative Officer | SDO (SGOD) | ASDS | 1 | — |
| FICT-DECSB-SP1-000101-2026 | School Principal I (vacant) | Sto. Tomas South Central ES | ASDS | 1 | — |
| FICT-DECSB-SP1-000102-2026 | School Principal I (vacant) | San Roque ES | ASDS | 1 | — |
| FICT-DECSB-TCH1-000101-2026 | Teacher I | San Jose NHS | SP III item | 1 | 00000001 |
| FICT-DECSB-TCH3-000101-2026 | Teacher III | San Roque ES | vacant SP I | 2 | 00000002 |
| FICT-DECSB-MTCHR1-000101-2026 | Master Teacher I | Sto. Tomas North Central ES | SP I item | 1 | 00000003 |
| FICT-DECSB-MTCHR2-000101-2026 | Master Teacher II | Sto. Tomas South Central ES | vacant SP I | 1 | 00000004 |
| FICT-DECSB-SP1-000103-2026 | School Principal I | Sto. Tomas North Central ES | ASDS | 1 | 00000005 |
| FICT-DECSB-SP3-000101-2026 | School Principal III | San Jose NHS | ASDS | 2 | 00000006 |
| FICT-DECSB-PSDS-000101-2026 | Public Schools District Supervisor | SDO (SDO direct) | CES item | 1 | 00000007 |
| FICT-DECSB-EPSVR-000101-2026 | Education Program Supervisor | SDO (CID) | CES item | 1 | 00000008 |
| FICT-DECSB-ADOF1-000101-2026 | Administrative Officer I | SDO (SGOD) | CAO item | 1 | 00000009 |
| FICT-DECSB-A1-000101-2026 | Accountant I | SDO (SGOD) | CAO item | 1 | 00000010 |
| FICT-DECSB-ITO1-000101-2026 | Information Technology Officer I | SDO (SGOD) | CAO item | 1 | 00000011 |
| FICT-DECSB-PLO2-000101-2026 | Planning Officer II | SDO (OSDS) | ASDS item | 1 | 00000012 |
| FICT-DECSB-ADA1-000101-2026 | Administrative Aide I | Sto. Tomas North Central ES | SP I item | 1 | 00000013 |
| FICT-DECSB-ADA5-000101-2026 | Administrative Aide V | San Jose NHS | SP III item | 3 | 00000014 |
| FICT-DECSB-ADAS2-000101-2026 | Administrative Assistant II | SDO (SGOD) | CAO item | 2 | 00000015 |

Other fields: `item_status`=0 (Active), `cti`=0, `assigned_unitId`/
`parenthetical_templateId`/`tagsId` NULL, `dbm_pos_area_code`/
`dbm_pos_area_type`/`dbm_pos_level` from PSIPOP columns J/K/L modal values
by group — school items `1422/M/T`, division items `22/P/A`, SDS item
`22/P/K` (mirroring the sample's SDS row). Lineage rows: `created_on`
2026-01-01, remarks "Fictional test plantilla item (pioneer dataset)."

## Post-import validation queries

```sql
SELECT COUNT(*) FROM Plantilla_Item
 WHERE plantilla_item_number LIKE 'FICT-%';               -- expect 21
SELECT COUNT(*) FROM Plantilla_Item_Lineage
 WHERE original_item LIKE 'FICT-%';                       -- expect 21
SELECT COUNT(*) FROM Plantilla_Item p
 LEFT JOIN Plantilla_Item s
   ON s.plantilla_item_number = p.supervisor_item_number
 WHERE p.plantilla_item_number LIKE 'FICT-%'
   AND s.plantilla_item_number IS NULL;                    -- expect 0
SELECT supervisor_item_number, COUNT(*) FROM Plantilla_Item
 WHERE plantilla_item_number LIKE 'FICT-%'
 GROUP BY supervisor_item_number ORDER BY 2 DESC;
```

## Caveats / assumptions

- Supervisor chain is a plausible division hierarchy for test data
  (SDS root → ASDS → CES/CAO/principals; school heads supervise their
  school staff), not an official staffing order.
- PSIPOP groups most elementary items under division-level org codes;
  fictional items are instead assigned to the specific school
  organizations from the reference bundle (per the test-data brief).
- `dbm_pos_level` ← PSIPOP column L is an inference (owner specified
  J→area_code, K→area_type); CAO family code and Planning Officer under
  OSDS are likewise documented assumptions for review.
