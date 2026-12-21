# EmRE fictional personal/employee dataset — brief

Purpose: give the dataset collaborators a clear picture of what the fictional
personal/employee dataset needs to cover so that, once loaded, the EmRE
view (`/ihrmis/emre/view/:empno`) and the upcoming loader/search have
realistic, varied, schema-valid rows to bind to.

The organizational/position/PPST/QS reference bundle
(`db/for_review/cleaned/00-import-all.sql`) is already imported on DBHOST
(2026-12-18). This brief covers the *people* side plus the minimal
companion rows needed to make the employee view render completely.

---

## 1. What the data feeds (EmRE view tabs)

`src/views/emre.ejs` currently has these tabs/fields; the loader will bind
each to the tables listed:

| View area | Fields shown | Backing tables |
|---|---|---|
| Summary | Photo, Name, Position, Office/Unit, Employee No., SG & Step, Salary/Wage, Employment status + since, Designations | `Person`, `Employee`, `Incumbency` (+ `Plantilla_Item`, `Salary`, `Designation`) |
| Job Description | Position, Office/Unit, Description, Duties (KRA/Domain + duty), Designation + concurrent + Terms of Reference | `Position`, `Duty`, `Job_Description`, `KRA_Domain`, `Designation`, `Term_of_Reference` |
| Personal Data | Name, extension, age, birth date/place, sex, civil status, height, weight, blood type; UMID, Pag-IBIG, PhilHealth, PhilSys, TIN, School ID; spouse info; parents; children | `Person`, `Address`, `Identification`, plus `Phone_Number`, `Email_Address`, `Citizenship`, `Disability`, `Special_Skill`, `Hobby`, `Membership`, `Character_Reference` (PDS completeness) |
| Education | Level, school, degree/course, attendance from/to, highest level/units earned, year graduated, scholarship/honors | `Education` |
| Training | Title, inclusive dates, hours, L&D type, conducted/sponsored by | `Training` |
| Work Experience | Inclusive dates, position title, employer, appointment status, government service (Y/N) | `Work_Experience` |
| Eligibility | Eligibility type, rating, date/place conferred, license no./validity | `Eligibility` |
| Service Record | HR action history (appointments, promotions, separations) | `Incumbency` history |
| Awards | Award name, sponsor, type, date | `Award` |
| Voluntary Work | Organization/address, dates, hours, position/nature of work | `Voluntary_Work` |

---

## 2. Reference data already in DBHOST (anchor against this)

- **39 Organizations** (`Organization.orgId`):
  - 1 Department of Education (type 1, level 3)
  - 2 DepEd CALABARZON Regional Office IV-A (type 1, level 5)
  - 3 Schools Division Office of Sto. Tomas City (type 1, level 6)
  - 4 Office of the Schools Division Superintendent (OSDS) (type 2, level 6)
  - 5 School Governance and Operations Division (SGOD) (type 2, level 6)
  - 6 Curriculum Implementation Division (CID) (type 2, level 6)
  - 7–39: the 33 Sto. Tomas schools (type 4, level 8; `School` rows link
    each `School.schoolId` to its `Organization.orgId`). Four are
    implementing units (`School.implementing_unit = 1`: School IDs
    301141, 301143, 301146, 301147).
- **61 Position templates** (`Position.positionId`, `position_usage_type = 0`):
  - Category 1 Teaching (1–12): Teacher I–VII, Master Teacher I–V
  - Category 2 School Administration (13–16, 50–51): Principal I–IV,
    Assistant Schools Division Superintendent, Schools Division
    Superintendent
  - Category 3 Related-Teaching (17, 21–25): Public Schools District
    Supervisor, Education Program Specialist I–II, Senior EPS, Education
    Program Supervisor, Chief Education Supervisor
  - Category 4 Non-Teaching (Non-General Services) (18–20, 38–49, 52–61):
    Project Development Officer I–III, Administrative Officer I–V, Chief
    Administrative Officer, IT Officer I–III, Accountant I–III, Attorney
    I–V, Legal Assistant I–II, Planning Officer I–III
  - Category 5 Non-Teaching (General Services) (26–37): Administrative
    Aide I–VI, Administrative Assistant I–VI
- **PPST**: 7 domains, 37 strands, 148 indicators (available for `Duty`
  rows if duties reference PPST indicators).
- **Empty / not yet present on DBHOST** (needed for a full EmRE page):
  - `Person` has only 2 system seed accounts (do **not** reuse them as
    employees); `Employee`, `Incumbency`, `Education`, `Training`,
    `Work_Experience`, `Eligibility`, `Voluntary_Work`, `Award`,
    `Designation`, `Plantilla_Item`, `Job_Description`, `Duty`,
    `Term_of_Reference` are empty.
  - `Salary_Schedule` and `Salary` are empty — `Incumbency.salaryId` is
    NOT NULL, and Position templates currently have `salary_grade = NULL`.
  - `Location` is empty (1 seed `Address` row); `Address` and
    `Phone_Number`/`Email_Address` are essentially empty.
  - `ENUM_Eligibility_Type` seeds the range-base codes 0=None,
    100/101 (first-level), 500/501 (second-level), 600 (RA 1080 general),
    1000 (CES), with `dbm_abbrev` NULL (no DBM abbreviations established
    yet); profession-specific RA 1080 codes (LET, Bar, CPA, …) still to
    be allocated in 601–899 (see §7). `Eligibility.is_csepr` flags
    CSEPR-granted CSC eligibility.
  - `Position.salary_grade` is NULL for all 61 templates (plantilla/salary
    data pending).

Employee placements must use existing `Organization.orgId` values (and
`School.schoolId` where a school ID itself is meant), and existing
`Position` titles/IDs. No new positions/organizations should be invented
without flagging them; if external (non-DepEd) employers/sponsors/
volunteer organizations are needed, propose clearly fictional
`Organization` rows with `org_type = 0` (External) as a small companion
set, or use the already-imported orgs where appropriate.

---

## 3. Fictional-data rules (non-negotiable)

- **No real people.** No real employees, officials, or public figures; no
  names derived from or patterned on real individuals. No reuse of the
  existing seed `Person` rows.
- **No real PII.** IDs, phone numbers, emails, addresses must be
  unmistakably synthetic — e.g.:
  - government IDs as placeholder strings with a `FICT-` prefix (the `id`
    column is `VARCHAR(50)`), e.g. `FICT-UMID-0001`, `FICT-TIN-0001`;
  - emails on reserved documentation domains (`@example.com` /
    `@example.org`);
  - phone numbers using obviously dummy repeating patterns;
  - addresses in the Sto. Tomas, Batangas context may be generic/fictional
    (e.g. "Blk 0 Lot 0, Fictional Street, Barangay Test") — do not use
    identifiable real residences.
- **No real photos** (there is no photo column yet — see gaps in §7).
- **Deterministic keys** so rows can be cross-referenced and loaded
  cleanly:
  - `person_ref` (e.g. `P001`, `P002`, …) for `Person`;
  - `empno` for `Employee` — propose a clearly fictional convention such
    as `FICT-EMP-0001` … `FICT-EMP-0015` (column is `VARCHAR(50)`; note
    the schema comment reserves official employee numbers for the DepEd
    HRIS, so a FICT prefix is intentional);
  - reference other tables by stable keys (`person_ref`, `empno`,
    `org_name`/`orgId`, `position_title`/`positionId`).

---

## 4. Scope and variety needed (suggested: 12–16 employees)

Aim for **about 15 employees** that exercise every tab, all five position
categories, and the main EMP/enum cases:

**Positions / placement**
- Teaching: at least Teacher I, Teacher III, Master Teacher I, Master
  Teacher II at different schools (include at least one implementing-unit
  school).
- School Administration: Principal I and Principal III (one school).
- Related-Teaching: Public Schools District Supervisor, Education Program
  Supervisor (division office).
- Non-Teaching (Non-General Services): Administrative Officer I,
  Accountant I, Information Technology Officer I, Planning Officer II
  (or Attorney I/Legal Assistant I) — division office orgs 4–6.
- Non-Teaching (General Services): Administrative Aide I, Administrative
  Assistant II, Administrative Aide V — school or division office.

**Employment statuses / service record**
- Mostly active Permanent; include Provisional, Substitute, Coterminous,
  Contractual, Contract of Service (COS), Job Order (JO), and one
  GIP/OJT-type engagement if useful.
- At least one **separated** employee (ended `Incumbency` with
  `end_date` + `mode_of_separation`, e.g. resignation/retirement) so the
  view's "ACTIVE DUTY since" vs separated state is tested.
- At least one with a **multi-row service record** (e.g. Original
  Appointment → Promotion → Step Increment) to populate the Service
  Record tab and test history ordering.

**Personal data**
- Both sexes (`ENUM_Sex` 1/2); civil statuses 1–4 across the group
  (Single, Married, Divorced, Widow/Widower); ages spanning early 20s to
  60s; varied blood types including 0 (unknown); height/weight filled;
  some optional fields left NULL/empty to test empty states.
- 1–2 with a `Disability` row; citizenship via `Citizenship` (needs a
  country `Location` row — see gaps); present/permanent addresses (at
  least one employee with different present vs permanent, one with the
  same).
- `spouse_name` only for married employees.

**Identification**
- Rows for UMID (3), Pag-IBIG (8), PhilHealth (7), PhilSys/PSN (2), TIN
  (6) for most employees; leave at least one employee with some IDs
  missing. ("School ID" in the view has no matching `ENUM_ID_Type` code —
  see gaps.)

**Education**
- Every employee has at least one entry; cover `ENUM_Educ_Level` 6
  (Bachelor's), 7 (Master's), 8 (Doctorate), and some lower levels
  (4/5) for non-teaching; several employees with multiple entries
  (e.g. Bachelor's + Master's, or Bachelor's + Master's + Doctorate).
- At least one entry with **units earned but not graduated**
  (`level_completed` + `unit_earned`, `graduation_date` NULL) and one
  with honors/scholarship recorded in `remarks` (no dedicated column).
- Dates plausible: birth date < attendance/graduation < employment start.

**Training**
- 2–4 entries per employee across types 1–7 (Managerial, Supervisory,
  Technical, Curriculum, Pedagogy, Learning Area, Educational
  Supervision); `time_unit = 2` (hours) preferred, with `duration`;
  include one multi-day event and one single-day event; one with CPD
  units; one with `remarks` NULL.
- Provider (`training_providerId`) should be an existing organization
  (e.g. DepEd/Region/SDO/school) or a flagged fictional external org.

**Work Experience**
- 1–3 entries for most employees (a few with none to test empty state);
  mix government (DepEd/SDO/school) and private-sector experience;
  `employment_status` values from `ENUM_Emp_Status`; some ongoing
  (`end_date` NULL), dates before/overlapping appropriately.

**Eligibility**
- Cover the main kinds present in the QS data: RA 1080 (Teacher / LPT),
  RA 1080 (Bar) for legal roles, RA 1080 (CPA) for Accountant,
  Career Service (Professional) / Second Level, Career Service
  (Subprofessional) / First Level, CES/CESO eligible, and one "None
  required" case.
- Include rating where applicable, `date_conferred` and `place_conferred`
  (both NOT NULL), license number + expiration for RA 1080 cases, and at
  least one CSEPR-granted eligibility (`is_csepr = 1`; typically a
  long-service employee).
- **Eligibility codes:** base codes are seeded (0=None, 100 CS Sub-Pro,
  101 Barangay Official, 500 CS Pro, 501 Honor Graduate, 600 RA 1080,
  1000 CESE; `dbm_abbrev` NULL throughout); profession-specific RA 1080
  codes (e.g. LET, Bar, CPA) still need allocation in the
  professional-equivalent ranges (601–699 / 700–899) before those rows
  can load. The ranges are internal IHRMIS conventions (Business
  Rules §8), not official CSC codes.

**Voluntary Work, Awards, and optional PDS extras**
- 1–2 employees with `Voluntary_Work` entries (organization, dates,
  hours, nature of work); 1–2 with `Award` entries covering academic (1)
  and non-academic (2) types; optional `Special_Skill`, `Hobby`,
  `Membership` (needs orgId), `Character_Reference` (needs a second
  Person row — may be a non-employee reference person or another
  employee).

**Job Description / Designations**
- 1–2 employees with a `Designation` row (e.g. OIC, acting, concurrent;
  references an existing position template + a supervisor empno) and
  `Term_of_Reference` duty rows.
- A few `Job_Description` rows linking existing positions to `Duty`
  rows (duty text, optional KRA and PPST indicator) so the Job
  Description tab renders for at least two positions.

**Summary prerequisites (plantilla/salary)**
- To show Position/Office/Unit/SG-Step/Salary in the summary, each
  employee's `Incumbency` should reference either a `Plantilla_Item` or a
  `Position` (`positionId`); `Incumbency.salaryId` is NOT NULL, so a
  minimal **Salary_Schedule + Salary** fixture is required (decide
  whether to seed a small clearly-labelled fictional schedule or use
  official NBC figures for the grades used — the project already has a
  public salary-schedule workbook in `.docsanddesign/`). If plantilla
  items are included, they need fictional item numbers, an item lineage,
  `orgId`/`org_subunitId` from existing orgs, a position template, and a
  valid `supervisor_item_number` self-reference.
- Office/Unit in the summary presumably comes from the plantilla item's
  org (or `Position.orgId` for non-plantilla positions) — worth confirming
  in the dataset mapping.

---

## 5. Suggested deliverable format

- One CSV (UTF-8, header row, ISO `YYYY-MM-DD` dates, plain decimals) or
  one sheet per table in a single workbook, named after the target table
  (`Person`, `Employee`, `Address`, `Identification`, `Phone_Number`,
  `Email_Address`, `Citizenship`, `Education`, `Training`,
  `Work_Experience`, `Eligibility`, `Voluntary_Work`, `Award`,
  `Designation`, `Plantilla_Item`, `Plantilla_Item_Lineage`, `Salary`,
  `Salary_Schedule`, `Duty`, `Job_Description`, `Term_of_Reference`, plus
  any fictional `Organization` rows if needed).
- Include both the **code and readable label** for enum fields where
  helpful (e.g. `sex = 2 (Female)`), using the exact codes in
  `db/schema.sql`/live DB (key lists below).
- A short **data dictionary / README** mapping each column to the schema
  table-column and noting any synthetic/FICT markers; include a roster
  summary (person_ref, empno, position, org, status, which tabs are
  populated).
- Keep multi-valued PDS sections (education, training, work experience,
  eligibility, etc.) as separate rows keyed by `person_ref` — do not
  concatenate lists into one cell.

### Key enum codes (current DB)

- `ENUM_Sex`: 0 Not specified, 1 Male, 2 Female
- `ENUM_Civil_Status`: 0 Not specified, 1 Single, 2 Married, 3 Divorced,
  4 Widow/Widower
- `ENUM_Blood_Type`: 0 Unknown, 1 A+, 2 B+, 3 AB+, 4 O+, 5 A−, 6 B−,
  7 AB−, 8 O−
- `ENUM_Educ_Level`: 0 None Required, 1 Can Read/Write, 2 Elementary,
  3 Completed JHS, 4 SHS/HS Graduate, 5 Completed 2 yrs College,
  6 Bachelor's, 7 Master's, 8 Doctorate
- `ENUM_Year_Level_Completed`: 0 Not specified, 1–5 = 1st–5th year
- `ENUM_Training_Type`: 0 Other/Personal Dev, 1 Managerial, 2 Supervisory,
  3 Technical, 4 Curriculum, 5 Pedagogy, 6 Learning Area,
  7 Educational Supervision
- `ENUM_Time_Unit`: 0 Unknown, 1 minute, 2 hour, 3 day, 4 week, 5 half
  month, 6 month, 7 quarter, 8 trimester, 9 semester, 10 school year,
  11 year
- `ENUM_Emp_Status`: 0 Unknown, 1 Permanent, 2 Provisional, 3 Temporary,
  4 Substitute, 5 Coterminous, 6 Fixed Term, 7 Contractual, 8 Casual,
  9 Elective, 10 Presidential Appointment, 11 Designation,
  12 COS, 13 Job Order, 14 LSB-JO, 15 GIP, 16 Internship/OJT,
  17 Immersion (SHS)
- `ENUM_ID_Type`: 0 Unknown, 1 Internal, 2 PhilSys (PSN), 3 UMID,
  4 BP (GSIS), 5 SS (SSS), 6 TIN (BIR), 7 PIN (PhilHealth),
  8 Pag-IBIG/HDMF, 9 Voter's, 10 Postal, 11 NBI, 12 Police
- `ENUM_Location_Type`: 0 Not specified, 1 House/Floor/Building/Block/Lot,
  2 Street, 3 Phase, 4 Subdivision/Area, 5 Barangay,
  6 City/Municipality/Town, 7 State/Province, 8 Country
- `ENUM_Phone_Type`: 0 Mobile, 1 Landline, 2 Fax, 3 Other
- `ENUM_Disability_Type`: 0 None declared, 1 Disabled (not specified),
  2 Psychosocial, 3 Chronic Illness, 4 Learning, 5 Visual,
  6 Orthopedic/Physical, 7 Mental, 8 Hearing, 9 Speech/Language
- `ENUM_Award_Type`: 0 Not specified, 1 Academic, 2 Non-academic
- `ENUM_HR_Action`: 0 Unknown, 1 Original Appointment, 2 Promotion,
  3 Transfer, 4 Reemployment, 5 Reappointment, 6 Reinstatement
  (comparable), 7 Demotion (reorg/voluntary), 8 Reclassification,
  9 Change in Item Number, 10 Salary Adjustment, 11 Step Increment,
  12 Reinstatement (same), 13 Demotion (disciplinary), 14 CTI,
  15 Reassignment, 16 Detail, 17 Designation, 18 Secondment,
  19 Resignation, 20 Dismissal, 21 Dropped from Roll, 22 Termination,
  23 Expiration of Appointment, 24 Retirement, 25 Death,
  26 Invalidated Appointment, 27 Revocation of Office Order/Special Order
- `ENUM_Eligibility_Type`: 0=None, 100=CS Sub-Pro, 101=Barangay Official,
  500=CS Pro, 501=Honor Graduate, 600=RA 1080, 1000=CESE (profession-
  specific RA 1080 codes pending allocation in 601–899; see §4/§7).

---

## 6. Validation we will run before loading

- Every FK resolves to an existing row (orgs 1–39, positions 1–61,
  schools/`School.schoolId` where applicable, enums valid, parent
  references present).
- No duplicate `person_ref`/`empno`; no reused seed Person rows.
- Date sanity (start ≤ end; graduation after birth and before/around
  employment; license expiration after conferment where applicable).
- Required-field checks per schema (`Eligibility.date_conferred`/
  `place_conferred`, `Voluntary_Work.orgId`/`start_date`/`number_of_hours`,
  `Incumbency.salaryId`/`employment_status`, `Plantilla_Item` keys, etc.).
- Synthetic-value check: FICT markers present on IDs/empnos; emails on
  reserved documentation domains; no real-looking ID numbers or phone
  patterns; names checked as fictional.
- Idempotent re-load check on a throwaway DB copy before DBHOST; record
  expected row counts per table.

---

## 7. Current schema gaps (view shows them, model does not back them yet)

These are worth agreeing on with the data standards, but they should not
block the core employee dataset:

- **Family details in the Personal Data tab:** only `Person.spouse_name`
  exists. Parents' names, children (names/DOBs), and spouse
  occupation/employer/address/telephone have no columns/tables in the
  current model — capture separately or defer until the model is
  expanded.
- **Photo:** the view references `employee.photo_fpath`, but there is no
  photo path column on `Person`/`Employee` yet (SESHAT resource linkage
  later). Dataset need not supply photos.
- **School ID under Identification:** `emre.ejs` lists "School ID", but
  `ENUM_ID_Type` has no School ID code (possible use of `1 = Internal` or
  a future enum value — decide).
- **Government Service (Y/N) on Work Experience:** no dedicated column;
  derive from employer type/org or record in `remarks` by convention.
- **Eligibility types:** base codes are seeded (see §5), but
  profession-specific RA 1080 codes (LET, Bar, CPA, …) still need
  allocation in the professional-equivalent ranges 601–899 (internal
  IHRMIS range convention, Business Rules §8) before representative
  licensed-professional rows can load.
- **Location:** `Location` is empty, so `Citizenship.countryId` (and
  optional `Address.locationId`) needs at least a Philippines country row
  (and optionally region/province/city/barangay rows) or those links must
  be left NULL for now.
- **Salary/plantilla:** `Salary_Schedule`/`Salary` empty and
  `Position.salary_grade` NULL; `Incumbency.salaryId` NOT NULL. A small
  salary/plantilla fixture (or a decision to use the official NBC schedule
  for the grades used) is needed for the summary SG/step and wage fields.
  Plantilla items also need `Plantilla_Item_Lineage`, org/subunit orgs,
  and a valid supervisor item self-reference.

---

## 8. What not to include

- Real employee/personnel records from DBHOST/DepEd or any real person.
- Real ID/license numbers, real phone numbers/emails/addresses, real
  photos, or any secret/credential.
- Unmarked inventions that look like real official records — label
  fictional rows clearly (FICT-* keys, documentation domains, synthetic
  values).
