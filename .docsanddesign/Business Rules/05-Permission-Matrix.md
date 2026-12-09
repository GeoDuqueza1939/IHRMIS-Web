# IHRMIS
# Permission Matrix

## Purpose

Defines which Roles receive which Permissions.

| Permission | Employee | Supervisor | HR Officer | Payroll Officer | IT Officer | System Administrator |
|------------|-----------|------------|-------------|------------------|-------------|---------------------|
| VIEW_SELF_PROFILE | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| VIEW_EMPLOYEE | ❌ | ✅ | ✅ | ✅ | ✅ | ✅ |
| EDIT_EMPLOYEE | ❌ | ❌ | ✅ | ❌ | ✅ | ✅ |
| ASSIGN_SCHEDULE | ❌ | ✅ | ✅ | ❌ | ❌ | ✅ |
| APPROVE_SCHEDULE | ❌ | ✅ | ✅ | ❌ | ❌ | ✅ |
| CREATE_WORKLOAD | ✅ | ✅ | ✅ | ❌ | ❌ | ✅ |
| ASSIGN_WORKLOAD | ❌ | ✅ | ✅ | ❌ | ❌ | ✅ |
| PROCESS_PAYROLL | ❌ | ❌ | ❌ | ✅ | ❌ | ✅ |
| APPROVE_PAYROLL | ❌ | ❌ | ✅ | ✅ | ❌ | ✅ |
| MANAGE_USERS | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ |
| MANAGE_ROLES | ❌ | ❌ | ❌ | ❌ | ✅ | ✅ |
| VIEW_AUDIT_LOGS | ❌ | ❌ | ✅ | ✅ | ✅ | ✅ |

Note:
Actual permissions shall be maintained in Role, Permission, Role_Permission, and User_Permission tables.
This document serves as policy documentation only.