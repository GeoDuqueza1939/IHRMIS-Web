# Integrated Human Resource Management Information System (IHRMIS)
# Business Rules Specification
Version 1.0 Draft

## Purpose

Business Rules define truths and policies that must always hold within the HRMIS regardless of implementation.

---

# 1. General Principles

## BR-GEN-001
Historical business snapshots shall be preserved and treated as authoritative records of the state of the system at the time they were created.

## BR-GEN-002
Historical records should be closed and superseded rather than modified whenever practical.

---

# 2. Identity and Person Management

BR-ID-001 through BR-ID-008

---

# 3. Authentication and Account Management

BR-UA-001 through BR-UA-003

BR-AUTH-001 through BR-AUTH-008

---

# 4. Session and Token Management

BR-SES-001 through BR-SES-004

BR-TOKEN-001 through BR-TOKEN-005

---

# 5. Email Ownership

BR-EMAIL-001 through BR-EMAIL-003

---

# 6. RBAC Principles

BR-RBAC-001 through BR-RBAC-014

---

# 7. Organization Management

BR-ORG-001 through BR-ORG-003

---

# 8. Employment and Plantilla

BR-EMP-001 through BR-EMP-005

Eligibility-type codes (`ENUM_Eligibility_Type.eligibility_type`, SMALLINT
UNSIGNED) follow internal IHRMIS ranges — these are project conventions,
not official CSC classification codes:

| Range | Classification |
|---|---|
| 0 | None |
| 100–199 | First-level Civil Service eligibilities |
| 200–299 | Restricted occupational credentials |
| 300–499 | Reserved |
| 500–599 | Second-level Civil Service eligibilities |
| 600 | General RA 1080 reference |
| 601–699 | First-level professional equivalents |
| 700–899 | Second-level professional equivalents and advanced registrations |
| 900–999 | Exceptional legacy references |
| 1000–1099 | Career Executive Service eligibilities |

Seeded base codes: 0 None, 100 Career Sub-Professional, 101 Barangay
Official, 500 Career Professional, 501 Honor Graduate, 600 RA 1080
(general), 1000 Career Executive Service. New eligibility codes are
allocated inside the matching range; the range convention lives here,
not in the seed-row descriptions. `dbm_abbrev` is NULL where no DBM
abbreviation has been established (e.g. RA 1080). `Eligibility.is_csepr`
flags CSC eligibility granted via the CS Eligibility Preference Rating
(CSEPR) program, which considers length of service.

---

# 9. Recruitment and Selection

BR-REC-001 through BR-REC-004

---

# 10. Scheduling Principles

BR-SCH-001
BR-SCH-004
BR-SCH-005
BR-SCH-006
BR-SCH-016

Only principle-level scheduling rules belong here.

---

# 11. Attendance Principles

BR-ATT-001
BR-ATT-004
BR-ATT-005

---

# 12. Workload Principles

BR-WL-001
BR-WL-002
BR-WL-003
BR-WL-004
BR-WL-019
BR-WL-020

---

# 13. Payroll Principles

BR-PAY-001 through BR-PAY-009

---

# 14. Billing Principles

BR-BILL-001 through BR-BILL-006

---

# 15. Remittance Principles

BR-REM-001 through BR-REM-004

---

# 16. Learning and Development

BR-LD-001 through BR-LD-003

---

# 17. Performance Management

BR-PERF-001 through BR-PERF-003

---

# 18. Case Management

BR-CASE-001 through BR-CASE-004

---

# 19. User Event Logging

BR-LOG-001 through BR-LOG-004

---

# 20. Security and Data Integrity

BR-DI-001 through BR-DI-005

BR-SEC-001 through BR-SEC-005