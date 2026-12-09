# IHRMIS
# Validation Rules Specification

## Purpose

Validation Rules determine whether submitted data is acceptable.

---

# 1. Identity Validation

## VR-ID-001
Age shall be greater than or equal to zero.

## VR-ID-002
Birthdate shall not be later than the current date.

## VR-ID-003
If Birthdate exists, Age shall be derived from Birthdate.

---

# 2. Email Validation

## VR-EMAIL-001
Exactly one of Person or Organization ownership shall exist.

## VR-EMAIL-002
Only one Primary Email Address may exist per owner.

## VR-EMAIL-003
Email addresses shall be unique system-wide.

---

# 3. Authentication Validation

## VR-AUTH-001
OAuth accounts using unauthorized domains shall be rejected.

## VR-AUTH-002
Authentication unlinking shall fail if no authentication methods remain.

## VR-AUTH-003
Expired tokens shall be rejected.

---

# 4. Schedule Validation

## VR-SCH-001
Cycle Length must be greater than zero.

## VR-SCH-002
Schedule Days must fall within Cycle Length.

## VR-SCH-003
Primary Schedule Assignments shall not overlap.

## VR-SCH-004
Override Assignments shall not overlap.

---

# 5. Attendance Validation

## VR-ATT-001
Attendance End Time shall not precede Start Time.

## VR-ATT-002
Attendance Assignment must reference an existing Schedule Assignment where applicable.

---

# 6. Workload Validation

## VR-WL-001
Every Workload Transaction requires a Start Time.

## VR-WL-002
End Time shall not precede Start Time.

## VR-WL-003
Output Values may be zero but shall not be negative.

---

# 7. Payroll Validation

## VR-PAY-001
Payroll shall contain at least one Payroll Payee.

## VR-PAY-002
Payroll Items shall reference valid Payroll Components.

## VR-PAY-003
Payroll amounts shall use decimal precision.

## VR-PAY-004
Approved Payrolls shall not permit modification.

---

# 8. Remittance Validation

## VR-REM-001
A Payroll and Remittance Entity combination shall only have one official Remittance Record.