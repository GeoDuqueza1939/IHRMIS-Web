# IHRMIS
# Event Catalog

## Purpose

Defines User Event Types and their meanings.

---

# Authentication Events

| Event | Description |
|---------|-------------|
| LOGIN_SUCCESS | Successful login |
| LOGIN_FAILURE | Failed login |
| LOGOUT | User logout |
| PASSWORD_RESET_REQUEST | Password reset requested |
| PASSWORD_RESET_COMPLETE | Password reset completed |
| OAUTH_LINK | OAuth account linked |
| OAUTH_UNLINK | OAuth account unlinked |

---

# User Administration Events

| Event | Description |
|---------|-------------|
| USER_CREATED | User account created |
| USER_UPDATED | User account updated |
| USER_DISABLED | User disabled |
| USER_ENABLED | User enabled |

---

# RBAC Events

| Event | Description |
|---------|-------------|
| ROLE_ASSIGNED | Role assigned |
| ROLE_REMOVED | Role removed |
| PERMISSION_GRANTED | Direct permission granted |
| PERMISSION_REVOKED | Direct permission revoked |

---

# Scheduling Events

| Event | Description |
|---------|-------------|
| SCHEDULE_CREATED | Schedule created |
| SCHEDULE_ASSIGNED | Schedule assigned |
| SCHEDULE_REASSIGNED | Schedule reassigned |
| SCHEDULE_REQUEST_SUBMITTED | Request submitted |
| SCHEDULE_REQUEST_APPROVED | Request approved |
| SCHEDULE_REQUEST_REJECTED | Request rejected |

---

# Workload Events

| Event | Description |
|---------|-------------|
| WORKLOAD_CREATED | Workload created |
| WORKLOAD_ASSIGNED | Workload assigned |
| WORKLOAD_STARTED | Workload work started |
| WORKLOAD_UPDATED | Workload updated |
| WORKLOAD_FORWARDED | Workload transferred |
| WORKLOAD_COMPLETED | Workload completed |

---

# Payroll Events

| Event | Description |
|---------|-------------|
| PAYROLL_GENERATED | Payroll generated |
| PAYROLL_APPROVED | Payroll approved |
| PAYROLL_FINALIZED | Payroll finalized |
| PAYROLL_REOPENED | Payroll reopened |
| REMITTANCE_GENERATED | Remittance generated |

---

# Case Management Events

| Event | Description |
|---------|-------------|
| CASE_CREATED | Case created |
| CASE_UPDATED | Case updated |
| CASE_CLOSED | Case closed |
| CASE_REOPENED | Case reopened |