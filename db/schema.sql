-- Schema generated from /home/geovaniduqueza1939/Code/GitHub/IHRMIS-Web-sdo/.docsanddesign/DB-ERD.mwb
-- by tools/mwb-ddl.mjs on 2026-12-23T03:34:45.858Z
-- DO NOT hand-edit: the .mwb model is the source of truth; regenerate.

CREATE DATABASE IF NOT EXISTS `IHRMIS` CHARACTER SET utf8 COLLATE utf8_general_ci;
USE `IHRMIS`;
SET FOREIGN_KEY_CHECKS=0;
SET SESSION sql_mode = CONCAT(@@SESSION.sql_mode, ',NO_AUTO_VALUE_ON_ZERO');

CREATE TABLE `Classroom_Observation` (
  `classroom_observationId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `participant_name` VARCHAR(255) NOT NULL COMMENT 'This is provided to identify the person being observed. The actual empno or application_code is identified in the appropriate table.',
  `observer_empno` VARCHAR(50) NULL,
  `conducted_on` DATE NULL,
  `concurred_on` DATE NULL,
  `observer_remarks` LONGTEXT NULL,
  PRIMARY KEY (`classroom_observationId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Amount_Strategy` (
  `amount_strategy` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`amount_strategy`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Fixed
1: Rate
2: Formula
3: Table
4: Manual
5: Ceiling';

CREATE TABLE `ENUM_Attendance_Source` (
  `source` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`source`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Source of attendance record: Not specified, Biometric, Manual Upload, Self-Reported, System Computed';

CREATE TABLE `ENUM_Attendance_Status` (
  `status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Attendance status values: Not specified, Present, Absent, Late/Tardy, Undertime, Half Day, Excused, On Leave, On Travel, On Remote Work';

CREATE TABLE `ENUM_Auth_Provider` (
  `provider` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `code` VARCHAR(50) NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`provider`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Unknown
1: Local
2: Google-DepEd
3: Microsoft 365-DepEd';

CREATE TABLE `ENUM_Base_Amount_Source` (
  `base_amount_source` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`base_amount_source`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Specified amount
1: Salary/Wage
2: Gross pay
3: Taxable Income
4: Net Pay (Pre-tax)
5: Net Pay
6: Annual Salary/Wage';

CREATE TABLE `ENUM_Billing_Status` (
  `billing_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(20) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`billing_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Imported
1: Processed
2: Cancelled';

CREATE TABLE `ENUM_Blood_Type` (
  `blood_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`blood_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Unknown/Not specified
1: A+
2: B+
3: AB+
4: O+
5: A-
6: B-
7: AB-
8: O-';

CREATE TABLE `ENUM_Case_Category` (
  `case_category` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`case_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Other
1: Attendance
2: Conduct
3: Payroll
4: Benefits
5: Leave
6: Promotion
7: Selection
8: Designation
9: Performance
10: Workplace Relations';

CREATE TABLE `ENUM_Case_Role` (
  `case_role` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`case_role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='1: Subject
2: Complainant
3: Respondent
4: Grievant
5: Appellant
6: Witness
7: Concerned Official
8: Reporting Officer';

CREATE TABLE `ENUM_Case_Status` (
  `case_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`case_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='1: Registered
2: Active
3: On Hold
4: Resolved
5: Closed
6: Archived';

CREATE TABLE `ENUM_Case_Type` (
  `case_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`case_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='1: Administrative
2: Grievance
3: Complaint
4: Appeal
5: Other';

CREATE TABLE `ENUM_Civil_Status` (
  `civil_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`civil_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not specified
1: Single
2: Married
3: Divorced
4: Widow/Widower';

CREATE TABLE `ENUM_Coaching_Mechanism` (
  `coaching_mechanism` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`coaching_mechanism`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values:
0: Others
1: Meeting (One-on-One)
2: Meeting (Group)
3: Learning Action Cell Session
4: Walk-through Observation
5: Workshop

"Others" should always be displayed at the end of the list.';

CREATE TABLE `ENUM_Competency_Type` (
  `competency_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`competency_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values for DepEd:
0: Unknown
1: Core
2: Leadership
...';

CREATE TABLE `ENUM_Confidentiality_Level` (
  `confidentiality_level` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`confidentiality_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Public
1: Internal
2: Confidential
3: Strictly Confidential';

CREATE TABLE `ENUM_Criterion_Type` (
  `criterion_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`criterion_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Raw
1: Weighted
2: Cumulative
3: Selection
4: Incremental';

CREATE TABLE `ENUM_Data_Type` (
  `data_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(20) NOT NULL,
  `code` VARCHAR(20) NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`data_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Day_Type` (
  `day_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`day_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Day type: Not specified, Regular Workday, Rest Day, Special Non-Working Day, Regular Holiday, School Break';

CREATE TABLE `ENUM_Deduction_Category` (
  `deduction_category` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`deduction_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not specified
1: Mandatory Contribution
2: Voluntary Contribution
3: Loan
4: Insurance
5: Cooperative
6: Savings
7: Adjustment
8: Tax';

CREATE TABLE `ENUM_Disability_Type` (
  `disability_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`disability_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: No declared disability
1: Disabled (not specified)
2: Psychosocial Disability
3: Chronic Illness
4: Learning Disability
5: Visual Disability
6: Orthopedic/Physical Disability
7: Mental Disability
8: Hearing Disability
9: Speech and Language Impairment';

CREATE TABLE `ENUM_Disbursement_Status` (
  `disbursement_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`disbursement_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not Specified
1: Prepared
2: For Processing
3: Partially Disbursed
4: Disbursed
5: Failed
6: Returned
7: Cancelled';

CREATE TABLE `ENUM_Doc_Req_Action` (
  `document_request_action` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`document_request_action`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Doc_Req_Status` (
  `document_request_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`document_request_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Educ_Level` (
  `educ_level` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`educ_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested based on DepEd Order 7, s 2023:
0: None Required
1: Can Read and Write
2: Elementary Graduate
3: Completed Junior High School (K to 12)
4: Senior High School Graduate (K to 12)/High School Graduate (Old Curriculum)
5: Completed 2 years in College
6: Bachelor''s Degree
7: Master''s Degree
8: Doctorate';

CREATE TABLE `ENUM_Eligibility_Type` (
  `eligibility_type` SMALLINT UNSIGNED NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  `abbrev` VARCHAR(50) NOT NULL,
  `dbm_abbrev` VARCHAR(10) NULL COMMENT 'For use in DBM PSIPOP (RA 1080 has no field)',
  PRIMARY KEY (`eligibility_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: None
...
100: Career Sub-Professional Eligibility
101: Barangay Oﬀicial Eligibility (CSC MC No. 13, s. 2012)
...
500: Career Professional Eligibility
501: Honor Graduate Eligibility
...
600: RA 1080
...
1000: Career Executive Service Eligibility';

CREATE TABLE `ENUM_Emp_Status` (
  `employment_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`employment_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values for DepEd:
0: Unknown
1: Permanent
2: Provisional
3: Temporary
4: Substitute
5: Coterminous
6: Fixed Term
7: Contractual
8: Casual
9: Elective
10: Presidential Appointment
11: Designation
12: Contract of Service (COS)
13: Job Order (JO)
14: Local School Board - Job Order (LSB)
15: Government Internship Program (GIP)
16: Internship/On-the-Job Training (OJT)
17: Immersion (SHS)';

CREATE TABLE `ENUM_Engagement_Term` (
  `engagement_term` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`engagement_term`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values for DepEd:
0: Unknown
1: Appointment
2: Contract
3: Contract of Service
4: Job Order
5: Government Internship Program (GIP)
6: College Internship/On-the-Job Training (OJT)
7: Workplace/Industry Immersion (SHS)';

CREATE TABLE `ENUM_File_Transport_Type` (
  `file_transport_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`file_transport_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Fund_Source` (
  `position_classification` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`position_classification`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values for DepEd:
0: None
1: MOOE
2: Sub-ARO
3: Special Education Fund (SEF)
4: Government Internship Program (GIP)';

CREATE TABLE `ENUM_HR_Action` (
  `hr_action` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  `appointment` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `notice` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `office_order` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `moa` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `service_record` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Include the HR action in an employee''s service record',
  `separation` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Mode of separation',
  `request` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Can be requested by employees',
  PRIMARY KEY (`hr_action`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Unknown
# Nature of Appointment:
1: Original Appointment
2: Promotion
3: Transfer
4: Reemployment
5: Reappointment
6: Reinstatement to Comparable Position/Item
7: Demotion (Reorganization/Voluntary)
8: Reclassification
# Adjustments or Movements of Human Resource Without Need of Issuance of an Appointment
9 - Change in Item Number
10 - Salary Adjustment
11 - Step Increment
12 - Reinstatement to the Same Position/Item
13 - Demotion (Disciplinary Action)
14 - CTI
# Other Human Resource Actions
15 - Reassignment
16 - Detail
17 - Designation
# other legal bases
18 - Secondment
# Modes of separation
19: Resignation
20: Dismissal
21: Dropped from the Roll
22: Termination
23: Expiration of Appointment
24: Retirement
25: Death
26: Invalidated Appointment
27: Revocation of Office Order/Special Order';

CREATE TABLE `ENUM_Half_Day_Type` (
  `half_day_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`half_day_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_ID_Type` (
  `id_type` SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`id_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Unknown
1: Internal
2: PhilSys Number (PSN)
3: UMID ID No.
4: BP Number (GSIS)
5: SS Number (SSS)
6: TIN (BIR)
7: PIN (PhilHealth)
8: Pag-IBIG/HDMF ID No.
9: Voter''s ID
10: Postal ID
11: NBI Clearance
12: Police Clearance';

CREATE TABLE `ENUM_Item_Action` (
  `item_action` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`item_action`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Vacated
1: Filled
2: Created
3: Opened
4: Frozen
5: Split
6: Merged
7: Transferred
8: Closed
9: Abolished
10: Pre-existed
11: Retitled
12: Reclassified
13: Replaced
14: Upgraded
15: Downgraded
16: Converted
17: Renumbered
';

CREATE TABLE `ENUM_Item_Status` (
  `item_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`item_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Active
1: Frozen
2: Closed
3: Terminated
';

CREATE TABLE `ENUM_LD_Delivery_Type` (
  `delivery_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`delivery_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_LD_Plan_Action` (
  `ld_plan_action` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`ld_plan_action`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not Specified
1: Prepared
2: Submitted for Review
3: Returned for Rework
4: Submitted for Approval
5: Approved
6: Disapproved
7: Canceled
8: Completed';

CREATE TABLE `ENUM_LD_Plan_Status` (
  `ld_plan_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  `is_terminal` TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (`ld_plan_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not Specified
1: Draft
2: For Review
3: For Approval
4: Approved
5: Disapproved
6: Canceled
7: Completed';

CREATE TABLE `ENUM_Leave_Status` (
  `leave_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`leave_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Leave request status: Not specified, Requested, Recommended, Approved, Disapproved, Cancelled, Withdrawn';

CREATE TABLE `ENUM_Leave_Transaction` (
  `transaction` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`transaction`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Leave ledger transaction type: Not specified, Earned, Deducted, Adjusted, Converted, Cancelled, Restored';

CREATE TABLE `ENUM_Location_Type` (
  `location_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`location_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='A Location signifies components of an Address
0: Not specified
1: House Number/Floor/Building/Block/Lot
2: Street
3: Phase
4: Subdivision/Area
5: Barangay
6: City/Municipality/Town
7: State/Province
8: Country';

CREATE TABLE `ENUM_Org_Level` (
  `org_level` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`org_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Internal organization level; May depend on agency/organizational hierarchy; for DepEd, refer to the following:
0: Unknown
1: International
2: National
3: Department of Education
4: Bureau
5: Regional Office
6: Division Office
7: District/Cluster Office
8: School
...';

CREATE TABLE `ENUM_Org_Type` (
  `org_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`org_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values for DepEd:
0: External
1: Head Office
2: Functional Division/Office Unit
3: Office Unit
4: School
5: School Department

Suggested values for LGU:
0: Not specified
1: Province
2: City
3: Municipality';

CREATE TABLE `ENUM_PM_Action` (
  `pm_action` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`pm_action`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values:
0: Not specified
1: Drafted
2: Agreed
3: Received Coaching
4: Provided Coaching
5: Redrafted/Edited
6: Replaced
7: Self-Reviewed
8: Reviewed
9: Approved
10: Rater Replaced
11: Approver Replaced';

CREATE TABLE `ENUM_PM_Indicator_Type` (
  `pm_indicator_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`pm_indicator_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Unspecified
1: Quality
2: Efficiency
3: Timeliness';

CREATE TABLE `ENUM_PM_Phase` (
  `pm_phase` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`pm_phase`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_PM_Role` (
  `pm_role` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`pm_role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values for DepEd:
0: Ratee
1: Rater
2: Approver

NOTE: This does not include PMT roles, which are generalized in ENUM_Team_Roles, instead.';

CREATE TABLE `ENUM_PPST_Domain` (
  `ppst_domain` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`ppst_domain`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Payroll_Action` (
  `payroll_action` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`payroll_action`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not specified	
1: Prepared
2: Edited
3: Submitted for Audit
4: Returned for Rework
5: Reworked
6: Audited
7: Certified
8: Submitted for Approval
9: Approved
10: Disapproved
11: Cancelled
12: Disbursement Generated
13: Payment Partially Disbursed
14: Payment Fully Disbursed
15: Remittances Generated
16: Remittance Partially Disbursed
17: Remittance Fully Disbursed
18: Completed
19: Reopened
20: Adjusted';

CREATE TABLE `ENUM_Payroll_Attendance_Basis` (
  `attendance_basis` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`attendance_basis`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Payroll_Component_Type` (
  `component_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `code` VARCHAR(5) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`component_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not specified
1: Earning
2: Deduction
3: Employer Contribution';

CREATE TABLE `ENUM_Payroll_Disbursement_Type` (
  `disbursement_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`disbursement_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Other
1: Salary
2: Remittance
3: Refund
4: Adjustment
5: Reversal
';

CREATE TABLE `ENUM_Payroll_Status` (
  `payroll_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`payroll_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not specified	
1: Preparing
2: For Audit
3: For Rework
4: For Certification
5: For Approval
6: For Disbursement
7: For Remittance
8: Completed
9: Cancelled
10: Reopened';

CREATE TABLE `ENUM_Payroll_Type` (
  `payroll_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `code` VARCHAR(5) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`payroll_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Other
1: Regular Payroll
2: Supplementary Payroll
3: Clothing Allowance
4: Medical Allowance
5: Teaching Allowance
6: Mid-Year Bonus
7: Year-End Bonus
8: Cash Gift
9: Performance-Based Bonus
10: Performance Enhancement Incentive
11: Service Recognition Incentive
12: Collective Negotiation Agreement (CNA) Incentive
13: Honorarium
14: Adjustment
';

CREATE TABLE `ENUM_Phone_Type` (
  `phone_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(20) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`phone_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Mobile
1: Landline
2: Fax
3: Other';

CREATE TABLE `ENUM_Position_Action` (
  `position_action` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `reference_use` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'If TRUE, action can be used by position templates/references. All actions can be used by staffing/non-Plantilla positions.',
  `description` LONGTEXT NULL,
  PRIMARY KEY (`position_action`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Vacated
1: Filled
2: Created
3: Opened
4: Frozen
5: Split
6: Merged
7: Transferred
8: Closed
9: Retired
10: Retitled
11: Reclassified
12: Superseded
';

CREATE TABLE `ENUM_Position_Category` (
  `position_category` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`position_category`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values for DepEd:
0: Unknown
1: Teaching
2: School Administration
3: Related-Teaching
4: Non-Teaching (Non-General Services)
5: Non-Teaching (General Services)';

CREATE TABLE `ENUM_Position_Status` (
  `position_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `reference_use` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'If TRUE, status can be used by position templates/references. All statuses can be used by staffing/non-Plantilla positions.',
  `description` LONGTEXT NULL,
  PRIMARY KEY (`position_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Status of reference/template positions propagate to attached item:
0: Active
1: Frozen
2: Closed
3: Terminated
';

CREATE TABLE `ENUM_Position_Usage_Type` (
  `position_usage_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`position_usage_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Proceeding_Type` (
  `proceeding_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`proceeding_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not specified
1: Meeting
2: Planning Conference
3: Seminar/Workshop/Training
4: Assessment/Evaluation
5: Mediation/Arbitration
6: Hearing
7: Deliberation';

CREATE TABLE `ENUM_QS_Type` (
  `qs_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`qs_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values for DepEd:
0: Not specified
1: Education
2: Training
3: Work Experience
4: Eligibility
5: Competency';

CREATE TABLE `ENUM_RSP_Phase` (
  `rsp_phase` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`rsp_phase`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values  for DepEd
0: Unknown
1: Publication/Posting of Vacancies/Call for Applications
2: Submission of Applications
3: Initial Evaluation
4: Comparative Assessment
5: Deliberation and Recommendation of the CAR
6: Appointment and Onboarding';

CREATE TABLE `ENUM_Remittance_Entity_Type` (
  `remittance_entity_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`remittance_entity_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Other
1: Government
2: Private Lending Institution
3: Insurance
4: Cooperative
5: Savings Fund';

CREATE TABLE `ENUM_Remittance_Status` (
  `remittance_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`remittance_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Generated
1: Disbursed
2: Cancelled';

CREATE TABLE `ENUM_Res_Doc_Type` (
  `doc_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`doc_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not specified, 1: Miscellaneous/Multimedia/Non-Document, 2: Job Application Letter, 3: Personal Data Sheet (CS Form No. 212), 4: Curriculum Vitae, 5: Resume, 6: Bio-Data, 7: Birth Certificate, 8: Baptismal Certificate, 9: Marriage Certificate, 10: Barangay Residence Certificate, 11: Voter''s Certificate, 12: Identification, 13: NBI Clearance, 14: Police Clearance, 15: Barangay Clearance, 16: Certificate of Eligibility (CSC), 17: Report of Rating (CSC), 18: SF10, 19: Transcript of Records, 20: Diploma, 21: Certificate of Completion (graduate/post-graduate units/degrees), 22: Certificate of Authenticity and Veracity (CAV), 23: Certificate of Training, 24: Certificate of Employment, 25: Contract of Service, 26: Service Record, 27: CSC Appointment, 28: Barangay Business Clearance, 29: DTI Registration, 30: Business Permit, 31: Performance Rating, 32: Research, 33: Research Brief, 34: Research Proposal, 35: Project Proposal, 36: Learning Proposal, 37: Accomplishment Report, 38: Certification of Adoption of Project/Innovation, 39: Legal Affidavit, 40: Narrative Report, 41: UN Declaration/Regulations, 42: Republic Act, 43: Executive Order, 44: Presidential Decree, 45: Administrative Order, 46: Memorandum Circular, 47: National Budget Circular, 48: DepEd Order, 49: DepEd Memorandum, 50: Division Memorandum, 51: Office Memorandum, 52: Localized Policy, 53: City/Municipal Ordinance, 54: Barangay Ordinance';

CREATE TABLE `ENUM_Res_History_Action` (
  `resource_history_action` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`resource_history_action`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Res_Hosting_Type` (
  `hosting_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`hosting_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Local/File Server, 1: Generated, 2: Web';

CREATE TABLE `ENUM_Schedule_Request_Status` (
  `status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Schedule_Request_Type` (
  `request_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`request_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Schedule_Type` (
  `schedule_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`schedule_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Regular
1: Partial Flexi
2: Full Flexi
3: Shifting
4: Session';

CREATE TABLE `ENUM_Security_Token_Purpose` (
  `purpose` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `code` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`purpose`),
  UNIQUE KEY `code_UNIQUE` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Sex` (
  `sex` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`sex`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Sex assigned at birth or through jurisprudence; Intersex/hermaphrodite not included due to lack of legislation/jurisprudence; Gender expression will be too complex to capture and collecting that data might cause profiling and indirectly cause discrimination
0: Not specified
1: Male
2: Female';

CREATE TABLE `ENUM_Step_Increment_Reason` (
  `step_increment_reason` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` VARCHAR(45) NULL,
  PRIMARY KEY (`step_increment_reason`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Length of Service
1: Meritorious Performance
2: Special Authority';

CREATE TABLE `ENUM_Storage_Operation_Status` (
  `status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Storage_Operation_Type` (
  `operation_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`operation_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Teacher_Career_Stage` (
  `career_stage` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`career_stage`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='DepEd only
0: Not specified
1: Beginning
2: Proficient
3: Highly Proficient
4: Distinguished';

CREATE TABLE `ENUM_Team_Role` (
  `team_role` SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`team_role`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values for DepEd
0: Not specified
1: Chairperson
2: Member
3: Secretariat
4: Evaluator
5: Encoder
6: Technical Support
7: General Support
8: Focal Person';

CREATE TABLE `ENUM_Time_Unit` (
  `time_unit` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(20) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`time_unit`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Unknown
1: minute
2: hour
3: day
4: week
5: half month
6: month
7: quarter
8: trimester
9: semester
10: school year
11: year';

CREATE TABLE `ENUM_Token_Target_Type` (
  `target_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  `code` VARCHAR(50) NULL,
  PRIMARY KEY (`target_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Training_Type` (
  `training_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(45) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`training_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Other/Personal Development
1: Managerial
2: Supervisory
3: Technical
4: Curriculum
5: Pedagogy
6: Learning Area
7: Educational Supervision
...';

CREATE TABLE `ENUM_Unlink_Request_Status` (
  `status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `code` VARCHAR(45) NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_User_Event_Type` (
  `event_type` SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `code` VARCHAR(50) NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`event_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_User_Status` (
  `status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `code` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_User_Type` (
  `user_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `code` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`user_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Not specified
1: External
2: Employee';

CREATE TABLE `ENUM_Weekday` (
  `weekday` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `code` VARCHAR(3) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`weekday`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Workload_Status` (
  `workload_status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(50) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`workload_status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='0: Ongoing
1: Finished
2: Waiting for Action
3: Pending
4: Transferred
5: Cancelled';

CREATE TABLE `ENUM_Workload_Type` (
  `workload_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`workload_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Year_Level_Completed` (
  `level_completed` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`level_completed`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='For Bachelor''s Degree only:
1st year
2nd year
3rd year
4th year
5th year';

CREATE TABLE `File_Format` (
  `file_formatId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` VARCHAR(50) NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `extension` VARCHAR(10) NULL,
  `mime_string` VARCHAR(100) NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`file_formatId`),
  UNIQUE KEY `uq_File_Format_code` (`code`),
  UNIQUE KEY `uq_File_Format_extension` (`extension`),
  UNIQUE KEY `uq_File_Format_mime` (`mime_string`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='One row per servable format variant (code is the app handle); ids explicit 0-based, 0 = Unknown';

CREATE TABLE `Information_System` (
  `systemId` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `code` VARCHAR(50) NOT NULL COMMENT 'Internal identifier',
  `description` VARCHAR(500) NOT NULL,
  `version` VARCHAR(50) NULL,
  `isActive` TINYINT NOT NULL DEFAULT 1,
  `added_on` DATETIME NOT NULL,
  PRIMARY KEY (`systemId`),
  UNIQUE KEY `code_UNIQUE` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Leave_Type` (
  `leave_typeId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `leave_code` VARCHAR(30) NOT NULL,
  `leave_name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  `is_paid` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `is_credit_bearing` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `is_convertible` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `max_days_per_year` DECIMAL(6,2) UNSIGNED NULL,
  `requires_attachment` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `requires_medical_certificate` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `notice_days` SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  `allow_half_day` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `active` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (`leave_typeId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Leave type catalog';

CREATE TABLE `MFO` (
  `mfoId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `mfo` VARCHAR(255) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`mfoId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Major Final Outputs for DepEd
0: Unknown
1: Basic Education Services
2: Regulatory and Developmental Services
3: Administrative and Support Services';

CREATE TABLE `Payroll_Legal_Basis` (
  `legal_basisId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `legal_basis_label` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`legal_basisId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Permission` (
  `permissionId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` VARCHAR(80) NOT NULL,
  `name` VARCHAR(120) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`permissionId`),
  UNIQUE KEY `uq_Right_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Seed rights (minimum): rights.assign, roles.assign, users.manage, users.link.approve';

CREATE TABLE `Plantilla_Item_Lineage` (
  `item_lineageId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `original_item` VARCHAR(50) NOT NULL,
  `created_on` DATE NOT NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`item_lineageId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Position_Lineage` (
  `position_lineageId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `original_position` BIGINT UNSIGNED NOT NULL,
  `created_on` DATE NOT NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`position_lineageId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `RSP_Checklist` (
  `rsp_checklistId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `checklist_name` VARCHAR(100) NOT NULL COMMENT 'Identify a  ',
  PRIMARY KEY (`rsp_checklistId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Role` (
  `roleId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `code` VARCHAR(50) NOT NULL,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  `is_system` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'TRUE for system roles, FALSE for organizational roles',
  `created_on` DATETIME NOT NULL,
  PRIMARY KEY (`roleId`),
  UNIQUE KEY `uq_Role_code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Seed: JOB_APPLICANT (default for new users), EXT_USER, REG_EMP, HRMO, SYS_ADMIN, TOP_MGMT';

CREATE TABLE `Tag` (
  `tagId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `tag` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`tagId`),
  UNIQUE KEY `tag_UNIQUE` (`tag`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Tags` (
  `tagsId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  PRIMARY KEY (`tagsId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Criterion` (
  `criterionId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `criterion_name` VARCHAR(100) NOT NULL,
  `criterion_description` LONGTEXT NULL,
  `criterion_type` TINYINT UNSIGNED NOT NULL,
  `qs_type` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Set to ''0'' if not qualification standard',
  `item_score` DECIMAL(18,4) NULL COMMENT 'If criteria item has a fixed score if selected.',
  `min` DECIMAL(18,4) NULL,
  `max` DECIMAL(18,4) NULL,
  `ceiling` DECIMAL(18,4) NULL,
  `weight` DECIMAL(18,4) NULL,
  `contributor` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Mark true if criteria may be shared by multiple contributors. Use case in outstanding accomplishments',
  `selection` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Mark if sub-items of criteria are options.',
  `parent_criteriaId` BIGINT UNSIGNED NULL COMMENT 'When NULL, this record represents a criteria set',
  PRIMARY KEY (`criterionId`),
  KEY `fk_RSP_Criterion_ENUM_QS_Type1_idx` (`qs_type`),
  KEY `fk_RSP_Criterion_ENUM_Criterion_Type1_idx` (`criterion_type`),
  CONSTRAINT `fk_RSP_Criterion_ENUM_QS_Type1` FOREIGN KEY (`qs_type`) REFERENCES `ENUM_QS_Type` (`qs_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_RSP_Criterion_ENUM_Criterion_Type1` FOREIGN KEY (`criterion_type`) REFERENCES `ENUM_Criterion_Type` (`criterion_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Award_Type` (
  `award_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` VARCHAR(45) NULL,
  `cycle` TINYINT UNSIGNED NULL COMMENT 'Will not use time units shorter than a ''day''',
  PRIMARY KEY (`award_type`),
  KEY `fk_ENUM_Award_Type_ENUM_Time_Unit1_idx` (`cycle`),
  CONSTRAINT `fk_ENUM_Award_Type_ENUM_Time_Unit1` FOREIGN KEY (`cycle`) REFERENCES `ENUM_Time_Unit` (`time_unit`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Values above 2 will  not be available for selection to regular users
0: Not specified
1: Academic
2: Non-Academic
...';

CREATE TABLE `ENUM_Competency` (
  `competency` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  `competency_type` TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (`competency`),
  KEY `fk_ENUM_Competency_ENUM_Competency_Type1_idx` (`competency_type`),
  CONSTRAINT `fk_ENUM_Competency_ENUM_Competency_Type1` FOREIGN KEY (`competency_type`) REFERENCES `ENUM_Competency_Type` (`competency_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Suggested values for DepEd
0: Not specified
1: Self-Management
2: Professionalism and Ethics
3: Results Focus
4: Teamwork
5: Service Orientation
6: Innovation
7: Leading People
8: People Performance Management
9: People Development
10: Gender Sensitivity
...';

CREATE TABLE `ENUM_PPST_Strand` (
  `ppst_strand` DECIMAL(18,4) UNSIGNED NOT NULL,
  `name` VARCHAR(200) NOT NULL,
  `description` LONGTEXT NULL,
  `ppst_domain` TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (`ppst_strand`),
  KEY `fk_ENUM_PPST_Strand_ENUM_PPST_Domain1_idx` (`ppst_domain`),
  CONSTRAINT `fk_ENUM_PPST_Strand_ENUM_PPST_Domain1` FOREIGN KEY (`ppst_domain`) REFERENCES `ENUM_PPST_Domain` (`ppst_domain`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `KRA_Domain` (
  `kraId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `kra` VARCHAR(255) NOT NULL,
  `description` LONGTEXT NULL,
  `mfoId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`kraId`),
  KEY `fk_KRA_Domain_MFO1_idx` (`mfoId`),
  CONSTRAINT `fk_KRA_Domain_MFO1` FOREIGN KEY (`mfoId`) REFERENCES `MFO` (`mfoId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Key Result Area/Domain';

CREATE TABLE `Location` (
  `locationId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `location_name` VARCHAR(255) NOT NULL,
  `location_type` TINYINT UNSIGNED NOT NULL,
  `latitude` DECIMAL(10,8) NULL,
  `longitude` DECIMAL(11,8) NULL,
  PRIMARY KEY (`locationId`),
  KEY `fk_Location_ENUM_Location_Type1_idx` (`location_type`),
  CONSTRAINT `fk_Location_ENUM_Location_Type1` FOREIGN KEY (`location_type`) REFERENCES `ENUM_Location_Type` (`location_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Payroll` (
  `payrollId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `payroll_type` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `payroll_period_start` DATE NOT NULL,
  `payroll_period_end` DATE NOT NULL,
  `payroll_status` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Payroll_History.payroll_status will contain the snapshot',
  PRIMARY KEY (`payrollId`),
  KEY `fk_Payroll_ENUM_Payroll_Type1_idx` (`payroll_type`),
  KEY `fk_Payroll_ENUM_Payroll_Status1_idx` (`payroll_status`),
  CONSTRAINT `fk_Payroll_ENUM_Payroll_Type1` FOREIGN KEY (`payroll_type`) REFERENCES `ENUM_Payroll_Type` (`payroll_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_ENUM_Payroll_Status1` FOREIGN KEY (`payroll_status`) REFERENCES `ENUM_Payroll_Status` (`payroll_status`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Payroll SHOULD BE IMMUTABLE once approved';

CREATE TABLE `RSP_Checklist_Item` (
  `rsp_checklist_itemId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `label` VARCHAR(255) NOT NULL,
  `rsp_checklistId` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`rsp_checklist_itemId`),
  KEY `fk_RSP_Checklist_Items_RSP_Checklist1_idx` (`rsp_checklistId`),
  CONSTRAINT `fk_RSP_Checklist_Items_RSP_Checklist1` FOREIGN KEY (`rsp_checklistId`) REFERENCES `RSP_Checklist` (`rsp_checklistId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `RSP_Increment_Level` (
  `incrementId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `qs_type` TINYINT UNSIGNED NOT NULL,
  `increment_level` TINYINT UNSIGNED NOT NULL,
  `from` VARCHAR(100) NOT NULL,
  `to` VARCHAR(100) NOT NULL,
  PRIMARY KEY (`incrementId`),
  KEY `fk_RSP_Increment_ENUM_QS_Type1_idx` (`qs_type`),
  CONSTRAINT `fk_RSP_Increment_ENUM_QS_Type1` FOREIGN KEY (`qs_type`) REFERENCES `ENUM_QS_Type` (`qs_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `RSP_Increment_Rubric` (
  `inc_rubricId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `position_category` TINYINT UNSIGNED NOT NULL,
  `min_sg` TINYINT UNSIGNED NOT NULL,
  `max_sg` TINYINT UNSIGNED NOT NULL,
  `min_increment_level` TINYINT UNSIGNED NOT NULL,
  `max_increment_level` TINYINT UNSIGNED NOT NULL,
  `points` TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (`inc_rubricId`),
  KEY `fk_RSP_Increment_Rubric_ENUM_Position_Category1_idx` (`position_category`),
  CONSTRAINT `fk_RSP_Increment_Rubric_ENUM_Position_Category1` FOREIGN KEY (`position_category`) REFERENCES `ENUM_Position_Category` (`position_category`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Role_Permission` (
  `roleId` BIGINT UNSIGNED NOT NULL,
  `permissionId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`roleId`, `permissionId`),
  KEY `fk_Role_Right_Role1_idx` (`roleId`),
  KEY `fk_Role_Right_Right1_idx` (`permissionId`),
  CONSTRAINT `fk_Role_Right_Role1` FOREIGN KEY (`roleId`) REFERENCES `Role` (`roleId`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_Role_Right_Right1` FOREIGN KEY (`permissionId`) REFERENCES `Permission` (`permissionId`) ON DELETE CASCADE ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Salary_Schedule` (
  `salary_scheduleId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `salary_tag` VARCHAR(45) NOT NULL DEFAULT '' COMMENT 'May be used to identify non-SGd salary or SGd salary groups; May use unique position title, designation, description, and/or official issuances for easier identification and standardization, especially of non-SGd salary (uniqueness check will be left to the user); Use NBC or issuancs for SGd salaries.',
  `salary_period` TINYINT UNSIGNED NOT NULL COMMENT 'Will use only day, week, month, and year enum values; default will be month',
  `effective_date` DATE NOT NULL DEFAULT '2023-06-13' COMMENT 'Founding date of SDO as default',
  `legal_basisId` BIGINT UNSIGNED NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`salary_scheduleId`),
  KEY `fk_Salary_Schedule_ENUM_Time_Unit1_idx` (`salary_period`),
  KEY `fk_Salary_Schedule_Payroll_Legal_Basis1_idx` (`legal_basisId`),
  CONSTRAINT `fk_Salary_Schedule_ENUM_Time_Unit1` FOREIGN KEY (`salary_period`) REFERENCES `ENUM_Time_Unit` (`time_unit`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Salary_Schedule_Payroll_Legal_Basis1` FOREIGN KEY (`legal_basisId`) REFERENCES `Payroll_Legal_Basis` (`legal_basisId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Use to group salaries/wages together; May be used for salaries set in the same document/issuance (CUSTOM salary schedule); Shall have the appropriate NBC, memorandum, or order that set the salary group.';

CREATE TABLE `Schedule` (
  `scheduleId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `schedule_name` VARCHAR(100) NOT NULL,
  `schedule_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `cycle_length` TINYINT UNSIGNED NOT NULL COMMENT 'Number of days before the schedule pattern repeats.',
  `default_start_time` TIME NULL COMMENT 'Creation defaults only',
  `default_end_time` TIME NULL COMMENT 'Creation defaults only',
  `default_earliest_in` TIME NULL COMMENT 'Creation defaults only',
  `default_latest_in` TIME NULL COMMENT 'Creation defaults only',
  `description` LONGTEXT NULL,
  `active` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (`scheduleId`),
  KEY `fk_Schedule_ENUM_Schedule_Type1_idx` (`schedule_type`),
  CONSTRAINT `fk_Schedule_ENUM_Schedule_Type1` FOREIGN KEY (`schedule_type`) REFERENCES `ENUM_Schedule_Type` (`schedule_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Settings_Definition` (
  `settingId` SMALLINT UNSIGNED NOT NULL,
  `systemId` TINYINT UNSIGNED NOT NULL,
  `data_type` TINYINT UNSIGNED NOT NULL,
  `name` VARCHAR(150) NOT NULL,
  `code` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL COMMENT 'If description is not blank, name shall be treated as a title.',
  `default_value` TEXT NULL,
  `is_user_configurable` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `created_on` DATETIME NOT NULL,
  PRIMARY KEY (`settingId`),
  KEY `fk_Settings_Definition_ENUM_Data_Type1_idx` (`data_type`),
  KEY `fk_Settings_Definition_Information_System1_idx` (`systemId`),
  CONSTRAINT `fk_Settings_Definition_ENUM_Data_Type1` FOREIGN KEY (`data_type`) REFERENCES `ENUM_Data_Type` (`data_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Settings_Definition_Information_System1` FOREIGN KEY (`systemId`) REFERENCES `Information_System` (`systemId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Tag_Item` (
  `tag_itemId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `tagsId` BIGINT UNSIGNED NOT NULL,
  `tagId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`tag_itemId`),
  KEY `fk_Tag_Item_Tag1_idx` (`tagId`),
  UNIQUE KEY `tag_groupId_tagId_UNIQUE` (`tagsId`, `tagId`),
  CONSTRAINT `fk_Tag_Item_Tag1` FOREIGN KEY (`tagId`) REFERENCES `Tag` (`tagId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Tag_Item_Tags1` FOREIGN KEY (`tagsId`) REFERENCES `Tags` (`tagsId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Address` (
  `addressId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `address` LONGTEXT NOT NULL,
  `locationId` BIGINT UNSIGNED NULL,
  `location_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`addressId`),
  KEY `fk_Address_ENUM_Location_Type1_idx` (`location_type`),
  KEY `fk_Address_Location1_idx` (`locationId`),
  CONSTRAINT `fk_Address_ENUM_Location_Type1` FOREIGN KEY (`location_type`) REFERENCES `ENUM_Location_Type` (`location_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Address_Location1` FOREIGN KEY (`locationId`) REFERENCES `Location` (`locationId`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_Competency_Indicator` (
  `competency_indicator` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `competency_index` TINYINT NULL,
  `name` VARCHAR(500) NOT NULL,
  `description` LONGTEXT NULL,
  `competency` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`competency_indicator`),
  KEY `fk_ENUM_PM_Competency_ENUM_PM_Competency_Indicator1_idx` (`competency`),
  CONSTRAINT `fk_ENUM_PM_Competency_ENUM_PM_Competency_Indicator1` FOREIGN KEY (`competency`) REFERENCES `ENUM_Competency` (`competency`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `ENUM_PPST_Indicator` (
  `ppst_indicator` VARCHAR(10) NOT NULL,
  `name` VARCHAR(200) NOT NULL,
  `description` LONGTEXT NULL,
  `ppst_strand` DECIMAL(18,4) UNSIGNED NOT NULL,
  `career_stage` TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (`ppst_indicator`),
  KEY `fk_ENUM_PPST_Indicator_ENUM_PPST_Strand1_idx` (`ppst_strand`),
  KEY `fk_ENUM_PPST_Indicator_ENUM_Teacher_Career_Stage1_idx` (`career_stage`),
  CONSTRAINT `fk_ENUM_PPST_Indicator_ENUM_PPST_Strand1` FOREIGN KEY (`ppst_strand`) REFERENCES `ENUM_PPST_Strand` (`ppst_strand`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_ENUM_PPST_Indicator_ENUM_Teacher_Career_Stage1` FOREIGN KEY (`career_stage`) REFERENCES `ENUM_Teacher_Career_Stage` (`career_stage`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Paydate` (
  `paydateId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `payrollId` BIGINT UNSIGNED NOT NULL,
  `paydate` DATE NOT NULL,
  PRIMARY KEY (`paydateId`),
  KEY `fk_Paydate_Payroll1_idx` (`payrollId`),
  CONSTRAINT `fk_Paydate_Payroll1` FOREIGN KEY (`payrollId`) REFERENCES `Payroll` (`payrollId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='A Payroll may have multiple Paydates; Will be set by either triggers or business logic';

CREATE TABLE `Salary` (
  `salaryId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `grade` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Zero (0) for non-SGd salary',
  `step` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Zero (0) for non-SGd salary',
  `amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `salary_period` TINYINT UNSIGNED NOT NULL DEFAULT 6 COMMENT 'Will use only day, week, month, and year enum values; default will be month',
  `salary_scheduleId` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`salaryId`),
  KEY `fk_Salary_ENUM_Time_Unit1_idx` (`salary_period`),
  KEY `fk_Salary_Salary_Schedule1_idx` (`salary_scheduleId`),
  CONSTRAINT `fk_Salary_ENUM_Time_Unit1` FOREIGN KEY (`salary_period`) REFERENCES `ENUM_Time_Unit` (`time_unit`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Salary_Salary_Schedule1` FOREIGN KEY (`salary_scheduleId`) REFERENCES `Salary_Schedule` (`salary_scheduleId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Should include salary tables from previous years and specific salaries from affiliate offices/agencies (for LSB, etc.)';

CREATE TABLE `Sponsored_Award` (
  `sponsored_awardId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `award_name` VARCHAR(255) NOT NULL,
  `cycle_start` DATE NULL COMMENT 'Start date of award cycle',
  `cycle_end` DATE NULL,
  `award_type` TINYINT UNSIGNED NOT NULL,
  `remarks` LONGTEXT NULL,
  `criterionId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`sponsored_awardId`),
  KEY `fk_Sponsored_Award_ENUM_Award_Type1_idx` (`award_type`),
  KEY `fk_Sponsored_Award_Criterion1_idx` (`criterionId`),
  CONSTRAINT `fk_Sponsored_Award_ENUM_Award_Type1` FOREIGN KEY (`award_type`) REFERENCES `ENUM_Award_Type` (`award_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Sponsored_Award_Criterion1` FOREIGN KEY (`criterionId`) REFERENCES `Criterion` (`criterionId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Award cycle is defined in award type';

CREATE TABLE `COT_Indicator` (
  `coiId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `classroom_observationId` BIGINT UNSIGNED NOT NULL,
  `coi` VARCHAR(10) NOT NULL,
  `score` TINYINT NULL COMMENT 'Will be based on levels set in ENUM_PPST_Rubric',
  PRIMARY KEY (`coiId`),
  KEY `fk_CO_Indicator_Classroom_Observation1_idx` (`classroom_observationId`),
  KEY `fk_CO_Indicator_ENUM_PPST_Indicator1_idx` (`coi`),
  CONSTRAINT `fk_CO_Indicator_Classroom_Observation1` FOREIGN KEY (`classroom_observationId`) REFERENCES `Classroom_Observation` (`classroom_observationId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_CO_Indicator_ENUM_PPST_Indicator1` FOREIGN KEY (`coi`) REFERENCES `ENUM_PPST_Indicator` (`ppst_indicator`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Duty` (
  `dutyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `duty` VARCHAR(1000) NOT NULL COMMENT 'A duty statement shall be imperative, using the base form of verbs. If PPST indicator is identified, duty should match the said indicator.',
  `description` LONGTEXT NULL,
  `parent_dutyId` BIGINT UNSIGNED NULL,
  `kraId` BIGINT UNSIGNED NULL,
  `ppst_indicator` VARCHAR(10) NULL,
  PRIMARY KEY (`dutyId`),
  KEY `fk_SELF1_idx` (`parent_dutyId`),
  KEY `fk_Duty_KRA_Domain1_idx` (`kraId`),
  KEY `fk_Duty_ENUM_PPST_Indicator1_idx` (`ppst_indicator`),
  CONSTRAINT `fk_SELF1` FOREIGN KEY (`parent_dutyId`) REFERENCES `Duty` (`dutyId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Duty_KRA_Domain1` FOREIGN KEY (`kraId`) REFERENCES `KRA_Domain` (`kraId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Duty_ENUM_PPST_Indicator1` FOREIGN KEY (`ppst_indicator`) REFERENCES `ENUM_PPST_Indicator` (`ppst_indicator`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Duties and responsibilities';

CREATE TABLE `ENUM_PPST_Rubric` (
  `rubric` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ppst_indicator` VARCHAR(10) NOT NULL,
  `ppst_indicator_level` TINYINT UNSIGNED NOT NULL,
  `description` VARCHAR(500) NOT NULL,
  PRIMARY KEY (`rubric`),
  KEY `fk_COT_Rubric_ENUM_PPST_Indicator1_idx` (`ppst_indicator`),
  CONSTRAINT `fk_COT_Rubric_ENUM_PPST_Indicator1` FOREIGN KEY (`ppst_indicator`) REFERENCES `ENUM_PPST_Indicator` (`ppst_indicator`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Organization` (
  `orgId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `org_name` VARCHAR(255) NOT NULL,
  `addressId` BIGINT UNSIGNED NULL,
  `org_description` LONGTEXT NULL,
  `org_type` TINYINT UNSIGNED NULL COMMENT 'For LGUs, this shall be used to identify the governmental unit type',
  `org_level` TINYINT UNSIGNED NULL COMMENT 'Use this field for organizational hierarchies',
  `lgu_class` TINYINT UNSIGNED NULL COMMENT 'For LGU use only:
0: Special
1: 1st Class
2: 2nd Class
3: 3rd Class
4: 4th Class
5: 5th Class
6: 6th Class',
  `dbm_org_code` VARCHAR(15) NULL COMMENT 'Plantilla Organization Code from PSIPOP',
  `dbm_org_desc` VARCHAR(200) NULL COMMENT 'Plantilla Organization Description from PSIPOP',
  `payroll_org_code` VARCHAR(10) NULL,
  `payroll_org_name` VARCHAR(30) NULL,
  `parent_orgId` BIGINT UNSIGNED NULL,
  `tagsId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`orgId`),
  KEY `fk_Organization_ENUM_Org_Type1_idx` (`org_type`),
  KEY `fk_Organization_ENUM_Org_Level1_idx` (`org_level`),
  KEY `fk_Organization_Address1_idx` (`addressId`),
  KEY `fk_Self1_idx` (`parent_orgId`),
  KEY `fk_Organization_Tags1_idx` (`tagsId`),
  CONSTRAINT `fk_Organization_ENUM_Org_Type1` FOREIGN KEY (`org_type`) REFERENCES `ENUM_Org_Type` (`org_type`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Organization_ENUM_Org_Level1` FOREIGN KEY (`org_level`) REFERENCES `ENUM_Org_Level` (`org_level`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Organization_Address1` FOREIGN KEY (`addressId`) REFERENCES `Address` (`addressId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Self1` FOREIGN KEY (`parent_orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Organization_Tags1` FOREIGN KEY (`tagsId`) REFERENCES `Tags` (`tagsId`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='This shall represent data on Organizational Units; May include both internal units and external organizations';

CREATE TABLE `Person` (
  `personId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `given_name` VARCHAR(100) NOT NULL COMMENT 'A person should have at least a given name',
  `middle_name` VARCHAR(100) NULL,
  `family_name` VARCHAR(100) NULL,
  `spouse_name` VARCHAR(100) NULL COMMENT 'Last name of spouse; only for women who are married or widowed (civil status Married or Widow/Widower). Women retain their maiden middle and family names.',
  `ext_name` VARCHAR(30) NULL,
  `birthday` DATE NULL,
  `birthplace` BIGINT UNSIGNED NULL,
  `age` INT UNSIGNED NULL COMMENT 'will be updated accordingly if birthday is present',
  `present_addressId` BIGINT UNSIGNED NULL,
  `permanent_addressId` BIGINT UNSIGNED NULL,
  `sex` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Note: Sex assigned at birth or through jurisprudence
0/NULL: Unspecified
1: Male
2: Female
...',
  `civil_status` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `height` DECIMAL(18,4) UNSIGNED NULL,
  `weight` DECIMAL(18,4) UNSIGNED NULL,
  `blood_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `tagsId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`personId`),
  KEY `fk_Person_ENUM_Sex1_idx` (`sex`),
  KEY `fk_Person_ENUM_Civil_Status1_idx` (`civil_status`),
  KEY `fk_Person_Address1_idx` (`birthplace`),
  KEY `fk_Person_Address2_idx` (`present_addressId`),
  KEY `fk_Person_Address3_idx` (`permanent_addressId`),
  KEY `fk_Person_Tags1_idx` (`tagsId`),
  KEY `fk_Person_ENUM_Blood_Type1_idx` (`blood_type`),
  CONSTRAINT `fk_Person_ENUM_Sex1` FOREIGN KEY (`sex`) REFERENCES `ENUM_Sex` (`sex`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Person_ENUM_Civil_Status1` FOREIGN KEY (`civil_status`) REFERENCES `ENUM_Civil_Status` (`civil_status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Person_Address1` FOREIGN KEY (`birthplace`) REFERENCES `Address` (`addressId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Person_Address2` FOREIGN KEY (`present_addressId`) REFERENCES `Address` (`addressId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Person_Address3` FOREIGN KEY (`permanent_addressId`) REFERENCES `Address` (`addressId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Person_Tags1` FOREIGN KEY (`tagsId`) REFERENCES `Tags` (`tagsId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Person_ENUM_Blood_Type1` FOREIGN KEY (`blood_type`) REFERENCES `ENUM_Blood_Type` (`blood_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Award` (
  `awardId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `award_name` VARCHAR(255) NOT NULL,
  `sponsorId` BIGINT UNSIGNED NULL COMMENT 'Award sponsor/award-giving body',
  `award_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `personId` BIGINT UNSIGNED NOT NULL COMMENT 'Awardee; null if award still has no recipient',
  `date_awarded` DATE NULL,
  `remarks` LONGTEXT NULL,
  `sponsored_awardId` BIGINT UNSIGNED NULL COMMENT 'Non-null columns signify HRM-sponsored awards. HRM-sppnsored awards (awards sponsored or sanctioned by the Division PRAISE Committee) cannot be modified or deleted by regular users. These can only be modified by the HRMO and the PRAISE Committee. Deletion of an HRM-sponsored award needs the approval of the HRMO.',
  PRIMARY KEY (`awardId`),
  KEY `fk_Award_Organization1_idx` (`sponsorId`),
  KEY `fk_Award_ENUM_Award_Type1_idx` (`award_type`),
  KEY `fk_Award_Sponsored_Award1_idx` (`sponsored_awardId`),
  KEY `fk_Award_Person1_idx` (`personId`),
  CONSTRAINT `fk_Award_Organization1` FOREIGN KEY (`sponsorId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Award_ENUM_Award_Type1` FOREIGN KEY (`award_type`) REFERENCES `ENUM_Award_Type` (`award_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Award_Sponsored_Award1` FOREIGN KEY (`sponsored_awardId`) REFERENCES `Sponsored_Award` (`sponsored_awardId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Award_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Case` (
  `caseId` BIGINT UNSIGNED NOT NULL,
  `case_number` VARCHAR(50) NOT NULL,
  `case_type` TINYINT UNSIGNED NOT NULL,
  `case_category` TINYINT UNSIGNED NOT NULL,
  `parent_caseId` BIGINT UNSIGNED NULL,
  `title` VARCHAR(255) NOT NULL,
  `summary` LONGTEXT NULL,
  `date_filed` DATE NOT NULL,
  `date_closed` DATE NULL,
  `originating_officeId` BIGINT UNSIGNED NULL,
  `responsible_officeId` BIGINT UNSIGNED NULL,
  `confidentiality_level` TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (`caseId`),
  UNIQUE KEY `case_number_UNIQUE` (`case_number`),
  KEY `fk_Case_Registry_ENUM_Case_Type1_idx` (`case_type`),
  KEY `fk_Case_Registry_ENUM_Case_Category1_idx` (`case_category`),
  KEY `fk_Case_Registry_Self1_idx` (`parent_caseId`),
  KEY `fk_Case_Registry_Organization1_idx` (`originating_officeId`),
  KEY `fk_Case_Registry_Organization2_idx` (`responsible_officeId`),
  KEY `fk_Case_Registry_ENUM_Confidentiality_Level1_idx` (`confidentiality_level`),
  CONSTRAINT `fk_Case_Registry_ENUM_Case_Type1` FOREIGN KEY (`case_type`) REFERENCES `ENUM_Case_Type` (`case_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_Registry_ENUM_Case_Category1` FOREIGN KEY (`case_category`) REFERENCES `ENUM_Case_Category` (`case_category`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_Registry_Self1` FOREIGN KEY (`parent_caseId`) REFERENCES `Case` (`caseId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_Registry_Organization1` FOREIGN KEY (`originating_officeId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_Registry_Organization2` FOREIGN KEY (`responsible_officeId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_Registry_ENUM_Confidentiality_Level1` FOREIGN KEY (`confidentiality_level`) REFERENCES `ENUM_Confidentiality_Level` (`confidentiality_level`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Character_Reference` (
  `chrefId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `personId` BIGINT UNSIGNED NOT NULL,
  `ref_personId` BIGINT UNSIGNED NOT NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`chrefId`),
  KEY `fk_Character_Reference_Person1_idx` (`personId`),
  KEY `fk_Character_Reference_Person2_idx` (`ref_personId`),
  CONSTRAINT `fk_Character_Reference_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Character_Reference_Person2` FOREIGN KEY (`ref_personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Citizenship` (
  `chrefId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `personId` BIGINT UNSIGNED NOT NULL,
  `countryId` BIGINT UNSIGNED NOT NULL COMMENT 'Only use country IDs for this field',
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`chrefId`),
  KEY `fk_Citizenship_Person1_idx` (`personId`),
  KEY `fk_Citizenship_Location1_idx` (`countryId`),
  CONSTRAINT `fk_Citizenship_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Citizenship_Location1` FOREIGN KEY (`countryId`) REFERENCES `Location` (`locationId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Disability` (
  `disabilityId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `personId` BIGINT UNSIGNED NOT NULL,
  `disability_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`disabilityId`),
  KEY `fk_Disability_Person1_idx` (`personId`),
  KEY `fk_Disability_ENUM_Disability_Type1_idx` (`disability_type`),
  CONSTRAINT `fk_Disability_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Disability_ENUM_Disability_Type1` FOREIGN KEY (`disability_type`) REFERENCES `ENUM_Disability_Type` (`disability_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Document_Request` (
  `doc_requestId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `document_request_status` TINYINT UNSIGNED NOT NULL,
  `requested_by` BIGINT UNSIGNED NOT NULL COMMENT 'Connected to personId instead of empno, as private citizens may',
  `requested_on` DATETIME NOT NULL,
  `purpose` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`doc_requestId`),
  KEY `fk_Document_Request_Person1_idx` (`requested_by`),
  KEY `fk_Document_Request_ENUM_Doc_Req_Status1_idx` (`document_request_status`),
  CONSTRAINT `fk_Document_Request_Person1` FOREIGN KEY (`requested_by`) REFERENCES `Person` (`personId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Document_Request_ENUM_Doc_Req_Status1` FOREIGN KEY (`document_request_status`) REFERENCES `ENUM_Doc_Req_Status` (`document_request_status`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Education` (
  `educId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `educ_level` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `program_name` VARCHAR(200) NULL COMMENT 'Degree and/or major',
  `school_name` VARCHAR(300) NOT NULL,
  `start_date` DATE NULL,
  `level_completed` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `unit_earned` TINYINT UNSIGNED NULL,
  `graduation_date` DATE NULL,
  `remarks` LONGTEXT NULL,
  `personId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`educId`),
  KEY `fk_Educational_Attainment_ENUM_Educ_Level1_idx` (`educ_level`),
  KEY `fk_Educational_Attainment_Person1_idx` (`personId`),
  KEY `fk_Education_ENUM_Year_Level_Completed1_idx` (`level_completed`),
  CONSTRAINT `fk_Educational_Attainment_ENUM_Educ_Level1` FOREIGN KEY (`educ_level`) REFERENCES `ENUM_Educ_Level` (`educ_level`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Educational_Attainment_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Education_ENUM_Year_Level_Completed1` FOREIGN KEY (`level_completed`) REFERENCES `ENUM_Year_Level_Completed` (`level_completed`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Eligibility` (
  `eligibilityId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `eligibility_type` SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  `rating` DECIMAL(18,4) UNSIGNED NULL,
  `date_conferred` DATE NOT NULL,
  `place_conferred` VARCHAR(100) NOT NULL COMMENT 'Place of examination or conferment',
  `license_num` VARCHAR(100) NULL COMMENT 'For RA 1080 and other eligibilities with licenses',
  `license_expiration` DATE NULL COMMENT 'For RA 1080 and other eligibilities with licenses',
  `remarks` LONGTEXT NULL,
  `personId` BIGINT UNSIGNED NOT NULL,
  `is_csepr` TINYINT(1) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Identifies whether CSC eligibility was granted via the CS Eligibility Preference Rating (CSEPR) program, which considers length of service in the grant of eligibility',
  PRIMARY KEY (`eligibilityId`),
  KEY `fk_Eligibility_Person1_idx` (`personId`),
  KEY `fk_Eligibility_ENUM_Eligibility_Type1_idx` (`eligibility_type`),
  CONSTRAINT `fk_Eligibility_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Eligibility_ENUM_Eligibility_Type1` FOREIGN KEY (`eligibility_type`) REFERENCES `ENUM_Eligibility_Type` (`eligibility_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Email_Address` (
  `email_addressId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT COMMENT 'Added to allow the same email address to be assigned to multiple persons',
  `email_address` VARCHAR(250) NOT NULL,
  `personId` BIGINT UNSIGNED NULL COMMENT 'use for individuals',
  `orgId` BIGINT UNSIGNED NULL COMMENT 'Use for organizations (institutions, offices, etc.)',
  PRIMARY KEY (`email_addressId`),
  KEY `fk_Email_Address_Person_idx` (`personId`),
  KEY `fk_Email_Address_Organization1_idx` (`orgId`),
  CONSTRAINT `fk_Email_Address_Person` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Email_Address_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Employee` (
  `empno` VARCHAR(50) NOT NULL COMMENT 'Employees with appointments shall be assigned with employee numbers provided by the HRIS of the DepEd Central Office or, in cases of new hires, the plantilla item number of the position they filled. Personnel and service providers without appointments, engaged via contract of service or job order, deployed by the Local or Provincial School Board, or governed via internship or immersion MOAs may be assigned an employee number based on their engagement agreement, ID from sponsor, and/or the date they started.',
  `personId` BIGINT UNSIGNED NOT NULL,
  `start_date` DATE NOT NULL COMMENT 'Oficial start of engagement; corresponds to original appointment date for employees with appointment',
  `assumption_date` DATE NULL COMMENT 'Date of assumption to duty; actual start date',
  `last_promotion_date` DATE NULL COMMENT 'For appointed employees only',
  `last_step_increment_date` DATE NULL COMMENT 'For appointed employees only',
  `tax_code` VARCHAR(10) NULL,
  `in_regular_payroll` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'May be switched off anytime to remove employee from regular payroll.',
  PRIMARY KEY (`empno`),
  KEY `fk_Employee_Person1_idx` (`personId`),
  CONSTRAINT `fk_Employee_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Hobby` (
  `hobbyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `hobby` VARCHAR(200) NOT NULL,
  `remarks` LONGTEXT NULL,
  `personId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`hobbyId`),
  KEY `fk_Hobby_Person1_idx` (`personId`),
  CONSTRAINT `fk_Hobby_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Identification` (
  `idIndex` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id` VARCHAR(50) NOT NULL COMMENT 'Note: Actual ID number',
  `id_type` SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  `issued` DATE NULL,
  `expired` DATE NULL,
  `remarks` LONGTEXT NULL,
  `personId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`idIndex`),
  KEY `fk_Identification_Person1_idx` (`personId`),
  KEY `fk_Identification_ENUM_ID_Type1_idx` (`id_type`),
  CONSTRAINT `fk_Identification_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Identification_ENUM_ID_Type1` FOREIGN KEY (`id_type`) REFERENCES `ENUM_ID_Type` (`id_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Membership` (
  `membershipId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `role` VARCHAR(255) NOT NULL,
  `orgId` BIGINT UNSIGNED NOT NULL,
  `remarks` LONGTEXT NULL,
  `personId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`membershipId`),
  KEY `fk_Membership_Organization1_idx` (`orgId`),
  KEY `fk_Membership_Person1_idx` (`personId`),
  CONSTRAINT `fk_Membership_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Membership_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Membership in associations and organizations. Do not use for employment engagemtn or affiliations.';

CREATE TABLE `Nominee` (
  `nomineeId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `personId` BIGINT UNSIGNED NOT NULL COMMENT 'A nominee can also be a non-employee. Likewise, connecting the nominee to person data rather that employee data will ensure continuity in case of changes to employee number.',
  `sponsored_awardId` BIGINT UNSIGNED NOT NULL,
  `isAwardee` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Mark as TRUE when nominee is selected as an awardee.',
  PRIMARY KEY (`nomineeId`),
  KEY `fk_Nominee_Sponsored_Award1_idx` (`sponsored_awardId`),
  KEY `fk_Nominee_Person1_idx` (`personId`),
  CONSTRAINT `fk_Nominee_Sponsored_Award1` FOREIGN KEY (`sponsored_awardId`) REFERENCES `Sponsored_Award` (`sponsored_awardId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Nominee_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Phone_Number` (
  `phone_numberId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `phone_number` VARCHAR(50) NOT NULL,
  `phone_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `personId` BIGINT UNSIGNED NULL,
  `orgId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`phone_numberId`),
  KEY `fk_Phone_Number_Person1_idx` (`personId`),
  KEY `fk_Phone_Number_Organization1_idx` (`orgId`),
  KEY `fk_Phone_Number_ENUM_Phone_Type1_idx` (`phone_type`),
  CONSTRAINT `fk_Phone_Number_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Phone_Number_ENUM_Phone_Type1` FOREIGN KEY (`phone_type`) REFERENCES `ENUM_Phone_Type` (`phone_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Phone_Number_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Position` (
  `positionId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `position_title` VARCHAR(100) NOT NULL,
  `position_lineageId` BIGINT UNSIGNED NULL,
  `position_category` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `position_code` VARCHAR(10) NULL COMMENT 'For payroll use',
  `orgId` BIGINT UNSIGNED NULL COMMENT 'Use only for non-Plantilla positions',
  `engagement_term` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `fund_source` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `salary_grade` TINYINT UNSIGNED NULL COMMENT 'Ignored when salaryId is defined in Incumbency table; salary for SGd positions is computed by getting the step 1 of the effective salary grade',
  `salaryId` INT UNSIGNED NULL COMMENT 'Use only for non-SGd salary; ignored when salaryId is defined in Incumbency table; ignored when salary_grade is defined',
  `position_usage_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `salary_period` TINYINT UNSIGNED NOT NULL DEFAULT 6 COMMENT 'Will use only day, week, month, and year enum values; default will be month',
  `supervisorId` BIGINT UNSIGNED NULL COMMENT 'OPTIONAL; If position is non-Plantilla, this may be provided instead; Merely identifies which positions can supervise another',
  `position_status` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `remarks` LONGTEXT NULL,
  `tagsId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`positionId`),
  KEY `fk_Position_ENUM_Position_Classification1_idx` (`fund_source`),
  KEY `fk_Position_ENUM_Position_Category1_idx` (`position_category`),
  KEY `fk_Position_ENUM_Engagement_Term1_idx` (`engagement_term`),
  KEY `fk_Position_Organization1_idx` (`orgId`),
  KEY `fk_SELF1_idx` (`supervisorId`),
  KEY `fk_Position_ENUM_Time_Unit1_idx` (`salary_period`),
  KEY `fk_Position_Salary1_idx` (`salaryId`),
  KEY `fk_Position_Tags1_idx` (`tagsId`),
  KEY `fk_Position_ENUM_Position_Status1_idx` (`position_status`),
  KEY `fk_Position_Position_Lineage1_idx` (`position_lineageId`),
  KEY `fk_Position_ENUM_Position_Usage_Type1_idx` (`position_usage_type`),
  CONSTRAINT `fk_Position_ENUM_Position_Classification1` FOREIGN KEY (`fund_source`) REFERENCES `ENUM_Fund_Source` (`position_classification`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_ENUM_Position_Category1` FOREIGN KEY (`position_category`) REFERENCES `ENUM_Position_Category` (`position_category`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_ENUM_Engagement_Term1` FOREIGN KEY (`engagement_term`) REFERENCES `ENUM_Engagement_Term` (`engagement_term`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_SELF1` FOREIGN KEY (`supervisorId`) REFERENCES `Position` (`positionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_ENUM_Time_Unit1` FOREIGN KEY (`salary_period`) REFERENCES `ENUM_Time_Unit` (`time_unit`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_Salary1` FOREIGN KEY (`salaryId`) REFERENCES `Salary` (`salaryId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_Tags1` FOREIGN KEY (`tagsId`) REFERENCES `Tags` (`tagsId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_ENUM_Position_Status1` FOREIGN KEY (`position_status`) REFERENCES `ENUM_Position_Status` (`position_status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_Position_Lineage1` FOREIGN KEY (`position_lineageId`) REFERENCES `Position_Lineage` (`position_lineageId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_ENUM_Position_Usage_Type1` FOREIGN KEY (`position_usage_type`) REFERENCES `ENUM_Position_Usage_Type` (`position_usage_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Remittance_Entity` (
  `entityId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `entity_code` VARCHAR(20) NOT NULL COMMENT 'Preferably, shortened version of the entity_name',
  `entity_name` VARCHAR(100) NOT NULL COMMENT 'May use the organization name or its shortened version',
  `remittance_entity_type` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `orgId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`entityId`),
  KEY `fk_Remittance_Entity_Organization1_idx` (`orgId`),
  KEY `fk_Remittance_Entity_ENUM_Remittance_Entity_Type1_idx` (`remittance_entity_type`),
  CONSTRAINT `fk_Remittance_Entity_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Remittance_Entity_ENUM_Remittance_Entity_Type1` FOREIGN KEY (`remittance_entity_type`) REFERENCES `ENUM_Remittance_Entity_Type` (`remittance_entity_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='In case of rename, acquisition, or merger that causes changes in deduction_code and/or entity_name, add a new deduction code.';

CREATE TABLE `School` (
  `schoolId` BIGINT UNSIGNED NOT NULL,
  `orgId` BIGINT UNSIGNED NULL,
  `implementing_unit` BOOLEAN NOT NULL DEFAULT 0,
  PRIMARY KEY (`schoolId`),
  KEY `fk_School_Organization1_idx` (`orgId`),
  CONSTRAINT `fk_School_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='For DepEd only';

CREATE TABLE `Special_Skill` (
  `skillId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `skill` VARCHAR(200) NOT NULL,
  `proficiency` TINYINT UNSIGNED NULL COMMENT 'Self-rating from a scale of 1 to 10',
  `remarks` LONGTEXT NULL,
  `personId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`skillId`),
  KEY `fk_Special_Skill_Person1_idx` (`personId`),
  CONSTRAINT `fk_Special_Skill_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `User` (
  `userId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(250) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `initial_login` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `personId` BIGINT UNSIGNED NOT NULL,
  `status` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `user_type` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `failed_attempts` INT UNSIGNED NOT NULL DEFAULT 0,
  `locked_until` DATETIME NULL,
  `created_on` DATETIME NOT NULL,
  `updated_on` DATETIME NOT NULL,
  PRIMARY KEY (`userId`),
  UNIQUE KEY `uq_User_username` (`username`),
  KEY `fk_User_Person1_idx` (`personId`),
  KEY `fk_User_ENUM_User_Status_idx` (`status`),
  KEY `fk_User_ENUM_User_Type_idx` (`user_type`),
  UNIQUE KEY `username_UNIQUE` (`username`),
  UNIQUE KEY `personId_UNIQUE` (`personId`),
  CONSTRAINT `fk_User_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_User_ENUM_User_Status` FOREIGN KEY (`status`) REFERENCES `ENUM_User_Status` (`status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_User_ENUM_User_Type` FOREIGN KEY (`user_type`) REFERENCES `ENUM_User_Type` (`user_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Voluntary_Work` (
  `voluntary_workId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nature_of_work` VARCHAR(255) NOT NULL,
  `orgId` BIGINT UNSIGNED NOT NULL COMMENT 'Organization record should have both name and address to comply with the corresponding PDS field.',
  `start_date` DATE NOT NULL,
  `end_date` DATE NULL COMMENT 'No end_date shall mean unfinished status.',
  `number_of_hours` DECIMAL(18,4) UNSIGNED NOT NULL COMMENT 'If unfinished, will use date of signing for end_date in reconning the number of hours. This shall not be automatically calculated',
  `remarks` LONGTEXT NULL,
  `personId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`voluntary_workId`),
  KEY `fk_Voluntary_Work_Person1_idx` (`personId`),
  KEY `fk_Voluntary_Work_Organization1_idx` (`orgId`),
  CONSTRAINT `fk_Voluntary_Work_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Voluntary_Work_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Work_Experience` (
  `work_expId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `position_title` VARCHAR(200) NOT NULL,
  `employerId` BIGINT UNSIGNED NULL,
  `start_date` DATE NULL,
  `end_date` DATE NULL,
  `employment_status` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `remarks` LONGTEXT NULL,
  `personId` BIGINT UNSIGNED NOT NULL,
  `incumbencyId` BIGINT UNSIGNED NULL COMMENT 'refer to incumbency instead of empno',
  PRIMARY KEY (`work_expId`),
  KEY `fk_Work_Experience_ENUM_Emp_Status1_idx` (`employment_status`),
  KEY `fk_Work_Experience_Person1_idx` (`personId`),
  KEY `fk_Work_Experience_Organization1_idx` (`employerId`),
  CONSTRAINT `fk_Work_Experience_ENUM_Emp_Status1` FOREIGN KEY (`employment_status`) REFERENCES `ENUM_Emp_Status` (`employment_status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Work_Experience_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Work_Experience_Organization1` FOREIGN KEY (`employerId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Auth_Email` (
  `auth_emailId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `userId` BIGINT UNSIGNED NOT NULL,
  `email_addressId` BIGINT UNSIGNED NOT NULL,
  `is_primary` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `is_verified` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `added_on` DATETIME NOT NULL,
  `verified_on` DATETIME NULL,
  PRIMARY KEY (`auth_emailId`),
  UNIQUE KEY `uq_User_Login_email` (`email_addressId`),
  KEY `fk_User_Login_User1_idx` (`userId`),
  UNIQUE KEY `email_addressId_UNIQUE` (`email_addressId`),
  CONSTRAINT `fk_User_Login_User1` FOREIGN KEY (`userId`) REFERENCES `User` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Auth_Email_Email_Address1` FOREIGN KEY (`email_addressId`) REFERENCES `Email_Address` (`email_addressId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Billing` (
  `billingId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `entityId` INT UNSIGNED NOT NULL,
  `payrollId` BIGINT UNSIGNED NULL COMMENT 'NULL means the bill is queued for payroll',
  `billing_month` INT UNSIGNED ZEROFILL NOT NULL,
  `billing_year` INT UNSIGNED NOT NULL,
  `date_time_received` DATETIME NOT NULL,
  `billing_status` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `requires_reprocessing` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `reference_number` VARCHAR(50) NULL COMMENT 'May use billing number, invoice number, or any similar serial code that can be audited',
  PRIMARY KEY (`billingId`),
  KEY `fk_Billing_Remittance_Entity1_idx` (`entityId`),
  KEY `fk_Billing_Payroll1_idx` (`payrollId`),
  KEY `fk_Billing_ENUM_Billing_Status1_idx` (`billing_status`),
  CONSTRAINT `fk_Billing_Remittance_Entity1` FOREIGN KEY (`entityId`) REFERENCES `Remittance_Entity` (`entityId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Billing_Payroll1` FOREIGN KEY (`payrollId`) REFERENCES `Payroll` (`payrollId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Billing_ENUM_Billing_Status1` FOREIGN KEY (`billing_status`) REFERENCES `ENUM_Billing_Status` (`billing_status`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Case_History` (
  `case_historyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `caseId` BIGINT UNSIGNED NOT NULL,
  `case_status` TINYINT UNSIGNED NOT NULL,
  `processed_by` VARCHAR(50) NOT NULL,
  `processed_at` DATETIME NOT NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`case_historyId`),
  KEY `fk_Case_Registry_History_Case_Registry1_idx` (`caseId`),
  KEY `fk_Case_Registry_History_Employee1_idx` (`processed_by`),
  KEY `fk_Case_History_ENUM_Case_Status1_idx` (`case_status`),
  CONSTRAINT `fk_Case_Registry_History_Case_Registry1` FOREIGN KEY (`caseId`) REFERENCES `Case` (`caseId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_Registry_History_Employee1` FOREIGN KEY (`processed_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_History_ENUM_Case_Status1` FOREIGN KEY (`case_status`) REFERENCES `ENUM_Case_Status` (`case_status`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Case_Party` (
  `case_partyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `caseId` BIGINT UNSIGNED NOT NULL,
  `empno` VARCHAR(50) NULL COMMENT 'Use for employees',
  `personId` BIGINT UNSIGNED NOT NULL,
  `case_role` TINYINT UNSIGNED NOT NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`case_partyId`),
  KEY `fk_Case_Party_Case_Registry1_idx` (`caseId`),
  KEY `fk_Case_Party_ENUM_Case_Role1_idx` (`case_role`),
  KEY `fk_Case_Party_Employee1_idx` (`empno`),
  KEY `fk_Case_Party_Person1_idx` (`personId`),
  CONSTRAINT `fk_Case_Party_Case_Registry1` FOREIGN KEY (`caseId`) REFERENCES `Case` (`caseId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_Party_ENUM_Case_Role1` FOREIGN KEY (`case_role`) REFERENCES `ENUM_Case_Role` (`case_role`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_Party_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_Party_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Case_Tag` (
  `case_tagId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `caseId` BIGINT UNSIGNED NOT NULL,
  `tag` VARCHAR(50) NOT NULL COMMENT 'This will be kept separate from general tags.',
  PRIMARY KEY (`case_tagId`),
  KEY `fk_Case_Tag_Case_Registry1_idx` (`caseId`),
  CONSTRAINT `fk_Case_Tag_Case_Registry1` FOREIGN KEY (`caseId`) REFERENCES `Case` (`caseId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Deduction_Code` (
  `deduction_codeId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `entityId` INT UNSIGNED NOT NULL,
  `dedcode` VARCHAR(10) NOT NULL COMMENT 'Equivalent of the legacy DEDCODE',
  `name` VARCHAR(45) NOT NULL COMMENT 'Name of the deduction component (e.g., PhilHealth, Pag-IBIG Fund, GSIS Personal Share, etc.)',
  `deduction_category` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `mandatory` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Identifies mandatory contributions',
  `effective_date` DATE NOT NULL,
  `defunct_date` DATE NULL,
  `active` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT 'Deduction code is Active if TRUE',
  PRIMARY KEY (`deduction_codeId`),
  KEY `fk_Payroll_Reference_Code_ENUM_Payroll_Component_Category1_idx` (`deduction_category`),
  KEY `fk_Payroll_Reference_Code_Remittance_Entity1_idx` (`entityId`),
  CONSTRAINT `fk_Payroll_Reference_Code_ENUM_Payroll_Component_Category1` FOREIGN KEY (`deduction_category`) REFERENCES `ENUM_Deduction_Category` (`deduction_category`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Reference_Code_Remittance_Entity1` FOREIGN KEY (`entityId`) REFERENCES `Remittance_Entity` (`entityId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Identifies payroll obligations that result in employee deductions, employer contributions, remittances, billings, or related payroll transactions.

Equivalent of the legacy DEDTABLE.DBF

In case of rename, acquisition, or merger that causes changes in deduction_code and/or entity_name, add a new deduction_code to preserve integrity.';

CREATE TABLE `Designation` (
  `designationId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `position_templateId` BIGINT UNSIGNED NULL COMMENT 'Define this column if designation is related to an existing position; may be as OIC or on an acting capacity',
  `oic` TINYINT UNSIGNED NULL DEFAULT 0 COMMENT 'Designation as an OIC',
  `acting` TINYINT UNSIGNED NULL DEFAULT 0 COMMENT 'Designation on an acting capacity',
  `parenthetical` TINYINT UNSIGNED NULL DEFAULT 0,
  `concurrent` TINYINT UNSIGNED NULL DEFAULT 0 COMMENT 'Concurrent or full-time designation',
  `supervisor` VARCHAR(50) NULL COMMENT 'This should be specified when the designation temporarily assigns an employee to another supervisor, particularly in roles that are fundamentally different to those of the actual position.

Always ensure that proper supervision is exercised over and matched to all kinds of roles.',
  PRIMARY KEY (`designationId`),
  KEY `fk_Designation_Position1_idx` (`position_templateId`),
  KEY `fk_Designation_Employee1_idx` (`supervisor`),
  CONSTRAINT `fk_Designation_Position1` FOREIGN KEY (`position_templateId`) REFERENCES `Position` (`positionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Designation_Employee1` FOREIGN KEY (`supervisor`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Document_Request_History` (
  `doc_req_histId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `doc_requestId` BIGINT UNSIGNED NOT NULL,
  `document_request_action` TINYINT UNSIGNED NOT NULL,
  `acted_by` BIGINT UNSIGNED NULL,
  `acted_on` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`doc_req_histId`),
  KEY `fk_Document_Request_History_ENUM_Doc_Req_Action1_idx` (`document_request_action`),
  KEY `fk_Document_Request_History_Document_Request1_idx` (`doc_requestId`),
  KEY `fk_Document_Request_History_User1_idx` (`acted_by`),
  CONSTRAINT `fk_Document_Request_History_ENUM_Doc_Req_Action1` FOREIGN KEY (`document_request_action`) REFERENCES `ENUM_Doc_Req_Action` (`document_request_action`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Document_Request_History_Document_Request1` FOREIGN KEY (`doc_requestId`) REFERENCES `Document_Request` (`doc_requestId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Document_Request_History_User1` FOREIGN KEY (`acted_by`) REFERENCES `User` (`userId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `HR_Action_Request` (
  `hra_requestId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `hr_action` TINYINT UNSIGNED NOT NULL,
  `effective_date` DATE NULL,
  `timestamp` DATETIME NOT NULL,
  PRIMARY KEY (`hra_requestId`),
  KEY `fk_HR_Action_Request_Employee1_idx` (`empno`),
  KEY `fk_HR_Action_Request_ENUM_HR_Action1_idx` (`hr_action`),
  CONSTRAINT `fk_HR_Action_Request_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_HR_Action_Request_ENUM_HR_Action1` FOREIGN KEY (`hr_action`) REFERENCES `ENUM_HR_Action` (`hr_action`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Job_Description` (
  `job_descriptionId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `positionId` BIGINT UNSIGNED NOT NULL,
  `dutyId` BIGINT UNSIGNED NOT NULL,
  `effective_date` DATE NOT NULL,
  PRIMARY KEY (`job_descriptionId`),
  KEY `fk_Job_Description_Position1_idx` (`positionId`),
  KEY `fk_Job_Description_Duty1_idx` (`dutyId`),
  CONSTRAINT `fk_Job_Description_Position1` FOREIGN KEY (`positionId`) REFERENCES `Position` (`positionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Job_Description_Duty1` FOREIGN KEY (`dutyId`) REFERENCES `Duty` (`dutyId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Nominee_Evaluation` (
  `nominee_evaluationId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nomineeId` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`nominee_evaluationId`),
  KEY `fk_Nominee_Evaluation_Nominee1_idx` (`nomineeId`),
  CONSTRAINT `fk_Nominee_Evaluation_Nominee1` FOREIGN KEY (`nomineeId`) REFERENCES `Nominee` (`nomineeId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `OAuth_Account` (
  `oauthId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `userId` BIGINT UNSIGNED NOT NULL,
  `provider` TINYINT UNSIGNED NOT NULL,
  `subject` VARCHAR(255) NOT NULL,
  `institutional_email` VARCHAR(250) NOT NULL,
  `linked_on` DATETIME NOT NULL,
  `last_login_on` DATETIME NULL,
  PRIMARY KEY (`oauthId`),
  UNIQUE KEY `uq_OAuth_Account_provider_subject` (`provider`, `subject`),
  UNIQUE KEY `uq_OAuth_Account_provider_email` (`provider`, `institutional_email`),
  KEY `fk_OAuth_Account_User1_idx` (`userId`),
  KEY `fk_OAuth_Account_ENUM_OAuth_Provider1_idx` (`provider`),
  CONSTRAINT `fk_OAuth_Account_User1` FOREIGN KEY (`userId`) REFERENCES `User` (`userId`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_OAuth_Account_ENUM_OAuth_Provider1` FOREIGN KEY (`provider`) REFERENCES `ENUM_Auth_Provider` (`provider`) ON DELETE RESTRICT ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Org_Development_Need` (
  `org_dev_needId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `orgId` BIGINT UNSIGNED NOT NULL,
  `name_of_need` VARCHAR(100) NOT NULL,
  `desription_of_need` LONGTEXT NULL,
  `period_observed_start` DATE NOT NULL,
  `period_observed_end` DATE NOT NULL,
  `target_period_start` DATE NOT NULL,
  `target_period_end` DATE NOT NULL,
  `reported_by` VARCHAR(50) NOT NULL,
  `reported_on` DATETIME NOT NULL,
  `received_by` VARCHAR(50) NULL,
  `received_on` DATETIME NULL,
  PRIMARY KEY (`org_dev_needId`),
  KEY `fk_Org_Development_Need_Organization1_idx` (`orgId`),
  KEY `fk_Org_Development_Need_Employee1_idx` (`reported_by`),
  KEY `fk_Org_Development_Need_Employee2_idx` (`received_by`),
  CONSTRAINT `fk_Org_Development_Need_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Org_Development_Need_Employee1` FOREIGN KEY (`reported_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Org_Development_Need_Employee2` FOREIGN KEY (`received_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Self-reported by an office/unit; For training and development needs';

CREATE TABLE `Org_Staffing_Need` (
  `staffing_needId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `orgId` BIGINT UNSIGNED NOT NULL,
  `position_title_category` VARCHAR(50) NOT NULL,
  `needed_staff` INT UNSIGNED NOT NULL,
  `current_staff` INT UNSIGNED NOT NULL,
  `met` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `remarks` LONGTEXT NULL,
  `reported_by` VARCHAR(50) NOT NULL,
  `reported_on` DATETIME NOT NULL,
  PRIMARY KEY (`staffing_needId`),
  KEY `fk_Org_Staffing_Need_Organization1_idx` (`orgId`),
  KEY `fk_Org_Staffing_Need_Employee1_idx` (`reported_by`),
  CONSTRAINT `fk_Org_Staffing_Need_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Org_Staffing_Need_Employee1` FOREIGN KEY (`reported_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Self-reported by an office/unit';

CREATE TABLE `PM_Cycle` (
  `pm_cycleId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `pm_cycle_name` VARCHAR(200) NOT NULL COMMENT 'Can be autogenerated from cycle parameters, but may be modified afterwards',
  `start_date` DATE NOT NULL,
  `end_date` DATE NOT NULL,
  `initiated_by` VARCHAR(50) NOT NULL COMMENT 'Employee number',
  `initiated_at` DATETIME NOT NULL,
  PRIMARY KEY (`pm_cycleId`),
  KEY `fk_PM_Cycle_Employee1_idx` (`initiated_by`),
  CONSTRAINT `fk_PM_Cycle_Employee1` FOREIGN KEY (`initiated_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Payroll_History` (
  `payroll_historyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `payrollId` BIGINT UNSIGNED NOT NULL,
  `processed_by` VARCHAR(50) NOT NULL COMMENT 'Responsible staff',
  `processed_on` DATETIME NOT NULL,
  `payroll_action` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`payroll_historyId`),
  KEY `fk_Payroll_History_Employee1_idx` (`processed_by`),
  KEY `fk_OLD_Payroll_History_Payroll1_idx` (`payrollId`),
  KEY `fk_Payroll_History_ENUM_Payroll_Action1_idx` (`payroll_action`),
  CONSTRAINT `fk_Payroll_History_Employee1` FOREIGN KEY (`processed_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_OLD_Payroll_History_Payroll1` FOREIGN KEY (`payrollId`) REFERENCES `Payroll` (`payrollId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_History_ENUM_Payroll_Action1` FOREIGN KEY (`payroll_action`) REFERENCES `ENUM_Payroll_Action` (`payroll_action`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Payroll_Payee` (
  `payeeId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `payrollId` BIGINT UNSIGNED NULL COMMENT 'A NULL payrollId means Payee is tentative',
  `empno` VARCHAR(50) NOT NULL,
  `empno_snapshot` VARCHAR(50) NOT NULL,
  `emp_name_snapshot` VARCHAR(100) NOT NULL COMMENT 'Default format shall be set in business logic and/or database',
  `position_title_snapshot` VARCHAR(100) NOT NULL,
  `org_name_snapshot` VARCHAR(255) NOT NULL COMMENT 'Assigned subunit',
  `attendance_basis` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `gross_pay` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Includes basic pay, OT pay, allowances, and incentives',
  `total_deductions` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `total_employer_contributions` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `net_pay` DECIMAL(18,4) NOT NULL,
  PRIMARY KEY (`payeeId`),
  KEY `fk_Payroll_Payee_Payroll1_idx` (`payrollId`),
  KEY `fk_Payroll_Payee_Employee1_idx` (`empno`),
  KEY `fk_Payroll_Payee_ENUM_Payroll_Attendance_Basis1_idx` (`attendance_basis`),
  CONSTRAINT `fk_Payroll_Payee_Payroll1` FOREIGN KEY (`payrollId`) REFERENCES `Payroll` (`payrollId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Payee_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Payee_ENUM_Payroll_Attendance_Basis1` FOREIGN KEY (`attendance_basis`) REFERENCES `ENUM_Payroll_Attendance_Basis` (`attendance_basis`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='A payee may be designated before a payroll is prepared.';

CREATE TABLE `Plantilla_Item` (
  `plantilla_item_number` VARCHAR(50) NOT NULL,
  `item_lineageId` BIGINT UNSIGNED NOT NULL,
  `position_templateId` BIGINT UNSIGNED NOT NULL,
  `parenthetical_templateId` BIGINT UNSIGNED NULL,
  `orgId` BIGINT UNSIGNED NOT NULL,
  `org_subunitId` BIGINT UNSIGNED NOT NULL COMMENT '(Sub)unit allocated with the item; Same value as org_unitId for items directly assigned under the Plantilla unit; Equivalent to Workstation/Place of Work',
  `assigned_unitId` BIGINT UNSIGNED NULL COMMENT 'For items that are borrowed by other units (via reassignment, detail, designation, etc.)',
  `supervisor_item_number` VARCHAR(50) NOT NULL COMMENT 'Establishes supervision hierarchy according to office, station, and plantilla.',
  `authorized_salary_step` TINYINT UNSIGNED NULL COMMENT 'Use for computing the DBM authorized annual salary for PSIPOP',
  `item_status` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `cti` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `remarks` LONGTEXT NULL,
  `dbm_pos_area_code` VARCHAR(10) NULL,
  `dbm_pos_area_type` VARCHAR(10) NULL,
  `dbm_pos_level` VARCHAR(10) NULL,
  `tagsId` BIGINT UNSIGNED NULL COMMENT 'If blank or NULL, item has no successor/replacement.',
  PRIMARY KEY (`plantilla_item_number`),
  KEY `fk_Plantilla_Item_Position1_idx` (`position_templateId`),
  KEY `fk_Plantilla_Item_Position2_idx` (`parenthetical_templateId`),
  KEY `fk_Plantilla_Item_Organization1_idx` (`orgId`),
  KEY `fk_Plantilla_Item_Organization2_idx` (`org_subunitId`),
  KEY `fk_Plantilla_Item_Organization3_idx` (`assigned_unitId`),
  KEY `fk_Self2_idx` (`supervisor_item_number`),
  KEY `fk_Plantilla_Item_Tags1_idx` (`tagsId`),
  KEY `fk_Plantilla_Item_ENUM_Item_Status1_idx` (`item_status`),
  KEY `fk_Plantilla_Item_Plantilla_Item_Lineage1_idx` (`item_lineageId`),
  CONSTRAINT `fk_Plantilla_Item_Position1` FOREIGN KEY (`position_templateId`) REFERENCES `Position` (`positionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_Position2` FOREIGN KEY (`parenthetical_templateId`) REFERENCES `Position` (`positionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_Organization2` FOREIGN KEY (`org_subunitId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_Organization3` FOREIGN KEY (`assigned_unitId`) REFERENCES `Organization` (`orgId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_Self1` FOREIGN KEY (`supervisor_item_number`) REFERENCES `Plantilla_Item` (`plantilla_item_number`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_Tags1` FOREIGN KEY (`tagsId`) REFERENCES `Tags` (`tagsId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_ENUM_Item_Status1` FOREIGN KEY (`item_status`) REFERENCES `ENUM_Item_Status` (`item_status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_Plantilla_Item_Lineage1` FOREIGN KEY (`item_lineageId`) REFERENCES `Plantilla_Item_Lineage` (`item_lineageId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Position_QS` (
  `qsId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `positionId` BIGINT UNSIGNED NOT NULL,
  `qs_type` TINYINT UNSIGNED NOT NULL,
  `qs_level` DECIMAL(18,4) UNSIGNED NOT NULL COMMENT 'May refer to:
* Education level attained (incremental)
* Hours of relevant training
* Years of relevant experience
* Eligibility id',
  `qs_description` LONGTEXT NOT NULL COMMENT 'Required for uncommon/detailed QS description and for competencies',
  `alternative_QS` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Alternative QS shall be marked as TRUE when a QS has different QS levels (e.g., different educ level, different training hours requirement, different years of experience, etc.); QS shall be identified in the score table for scoring purposes; Will be ignored if preferred_QS is marked as TRUE',
  `preferred_QS` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Preferred QS shall not be used for scoring but shall only be used as reference for choosing the optimal candidates after comparative assessments are scored accordingly.',
  PRIMARY KEY (`qsId`),
  KEY `fk_Position_QS_ENUM_QS_Type1_idx` (`qs_type`),
  KEY `fk_Position_QS_Position1_idx` (`positionId`),
  CONSTRAINT `fk_Position_QS_ENUM_QS_Type1` FOREIGN KEY (`qs_type`) REFERENCES `ENUM_QS_Type` (`qs_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_QS_Position1` FOREIGN KEY (`positionId`) REFERENCES `Position` (`positionId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Qualification Standards for Positions';

CREATE TABLE `RSP_Cycle` (
  `rsp_cycleId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL COMMENT 'If no name is specified, a name will be generated from the vacant position metadata',
  `initiated_by` VARCHAR(50) NOT NULL,
  `initiated_on` DATETIME NOT NULL,
  `org_level` TINYINT UNSIGNED NOT NULL COMMENT 'The organization level of either the vacancy or the assessments. May influence visibility or access level according to user role.',
  `remarks` LONGTEXT NULL,
  `tagsId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`rsp_cycleId`),
  KEY `fk_RSP_Cycle_Tags1_idx` (`tagsId`),
  KEY `fk_RSP_Cycle_ENUM_Org_Level1_idx` (`org_level`),
  KEY `fk_RSP_Cycle_Employee1_idx` (`initiated_by`),
  CONSTRAINT `fk_RSP_Cycle_Tags1` FOREIGN KEY (`tagsId`) REFERENCES `Tags` (`tagsId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_RSP_Cycle_ENUM_Org_Level1` FOREIGN KEY (`org_level`) REFERENCES `ENUM_Org_Level` (`org_level`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_RSP_Cycle_Employee1` FOREIGN KEY (`initiated_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='This will allow the setup of timelines, the assignment of RSP teams, and the bundling of vacancies of similar positions into RSP cycles. It is recommended that different position categories be assigned to different cycles to ensure the alignment of evaluator expertise to the applicant qualifications.';

CREATE TABLE `Remittance` (
  `remittanceId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `payrollId` BIGINT UNSIGNED NOT NULL,
  `entityId` INT UNSIGNED NOT NULL,
  `remittance_period_start` DATE NOT NULL,
  `remittance_period_end` DATE NOT NULL,
  `generated_by` VARCHAR(50) NOT NULL,
  `generated_on` DATETIME NOT NULL,
  `reference_number` VARCHAR(45) NULL COMMENT 'May use billing number, invoice number, receipt number (preferred), or any similar serial code that can be audited',
  `remittance_status` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `version_number` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  PRIMARY KEY (`remittanceId`),
  KEY `fk_Remittance_Payroll1_idx` (`payrollId`),
  KEY `fk_Remittance_Remittance_Entity1_idx` (`entityId`),
  KEY `fk_Remittance_Employee1_idx` (`generated_by`),
  UNIQUE KEY `index5` (`payrollId`, `entityId`, `version_number`),
  KEY `fk_Remittance_ENUM_Remittance_Status1_idx` (`remittance_status`),
  CONSTRAINT `fk_Remittance_Payroll1` FOREIGN KEY (`payrollId`) REFERENCES `Payroll` (`payrollId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Remittance_Remittance_Entity1` FOREIGN KEY (`entityId`) REFERENCES `Remittance_Entity` (`entityId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Remittance_Employee1` FOREIGN KEY (`generated_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Remittance_ENUM_Remittance_Status1` FOREIGN KEY (`remittance_status`) REFERENCES `ENUM_Remittance_Status` (`remittance_status`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Remittance generated before approval of the payroll is temporary and discarded after use. Remittance generated after approval depends on validatity of payroll basis.';

CREATE TABLE `Resource` (
  `resourceId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `title` VARCHAR(255) NOT NULL,
  `description` LONGTEXT NULL,
  `file_path` VARCHAR(1000) NULL,
  `web_url` VARCHAR(1000) NULL,
  `file_size` BIGINT UNSIGNED NULL,
  `doc_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `issuing_authority` VARCHAR(100) NULL,
  `issuance_code` VARCHAR(100) NULL COMMENT '[OPTTIONAL] Short name of issuance, possibly including issuance number and/or series/year.',
  `date_issued` DATE NULL,
  `hosting_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `file_formatId` BIGINT UNSIGNED NOT NULL DEFAULT 0,
  `uploaded_by` BIGINT UNSIGNED NULL,
  `uploaded_at` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT 'optional',
  `checksum_sha256` CHAR(64) NULL COMMENT 'SHA-256 of stored bytes; integrity/backup verification',
  `transport_used` TINYINT UNSIGNED NULL COMMENT 'Transport of the most recent successful content write/promotion; NULL for Web-hosted resources',
  `deleted_on` DATETIME NULL COMMENT 'Logical deletion; bytes retained until authorized purge',
  `deleted_by` BIGINT UNSIGNED NULL,
  `updated_on` DATETIME NULL,
  `updated_by` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`resourceId`),
  KEY `fk_Resource_ENUM_Res_Doc_Type_idx` (`doc_type`),
  KEY `fk_Resource_ENUM_Res_Hosting_Type_idx` (`hosting_type`),
  KEY `fk_Resource_File_Format_idx` (`file_formatId`),
  KEY `fk_Resource_User1_idx` (`uploaded_by`),
  KEY `fk_Resource_User2_idx` (`deleted_by`),
  KEY `fk_Resource_User3_idx` (`updated_by`),
  KEY `fk_Resource_ENUM_File_Transport_Type1_idx` (`transport_used`),
  CONSTRAINT `fk_Resource_ENUM_Res_Doc_Type` FOREIGN KEY (`doc_type`) REFERENCES `ENUM_Res_Doc_Type` (`doc_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_ENUM_Res_Hosting_Type` FOREIGN KEY (`hosting_type`) REFERENCES `ENUM_Res_Hosting_Type` (`hosting_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_File_Format` FOREIGN KEY (`file_formatId`) REFERENCES `File_Format` (`file_formatId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_User1` FOREIGN KEY (`uploaded_by`) REFERENCES `User` (`userId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_User2` FOREIGN KEY (`deleted_by`) REFERENCES `User` (`userId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_User3` FOREIGN KEY (`updated_by`) REFERENCES `User` (`userId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_ENUM_File_Transport_Type1` FOREIGN KEY (`transport_used`) REFERENCES `ENUM_File_Transport_Type` (`file_transport_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Stored resources: documents, images, audio, video, web pages. Web-only rows use web_url; file-backed rows use file_path (+ web_url if mirrored). Per-kind nullability is app-enforced.';

CREATE TABLE `Schedule_Request` (
  `requestId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `requested_by` VARCHAR(50) NOT NULL,
  `requested_for` VARCHAR(50) NOT NULL,
  `requested_scheduleId` BIGINT UNSIGNED NOT NULL,
  `request_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `requested_on` DATETIME NOT NULL,
  `effective_date` DATE NOT NULL,
  `status` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `justification` VARCHAR(255) NOT NULL COMMENT 'Justification for the request. May automatically use "WORKFORCE SCHEDULE ASSIGNMENT" if request is for a regular schedule assignment by HR or supervisors.',
  `resourceId` BIGINT UNSIGNED NULL,
  `approved_by` VARCHAR(50) NULL COMMENT 'Reference to uploaded or generated request letter, if available',
  `approved_on` DATETIME NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`requestId`),
  KEY `fk_Schedule_Request_Employee1_idx` (`requested_by`),
  KEY `fk_Schedule_Request_Employee2_idx` (`requested_for`),
  KEY `fk_Schedule_Request_ENUM_Schedule_Request_Type1_idx` (`request_type`),
  KEY `fk_Schedule_Request_ENUM_Schedule_Request_Status1_idx` (`status`),
  KEY `fk_Schedule_Request_Employee3_idx` (`approved_by`),
  CONSTRAINT `fk_Schedule_Request_Employee1` FOREIGN KEY (`requested_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Schedule_Request_Employee2` FOREIGN KEY (`requested_for`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Schedule_Request_ENUM_Schedule_Request_Type1` FOREIGN KEY (`request_type`) REFERENCES `ENUM_Schedule_Request_Type` (`request_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Schedule_Request_ENUM_Schedule_Request_Status1` FOREIGN KEY (`status`) REFERENCES `ENUM_Schedule_Request_Status` (`status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Schedule_Request_Employee3` FOREIGN KEY (`approved_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Security_Token` (
  `tokenId` BIGINT UNSIGNED NOT NULL,
  `userId` BIGINT UNSIGNED NOT NULL,
  `purpose` TINYINT UNSIGNED NOT NULL,
  `target_type` TINYINT UNSIGNED NOT NULL,
  `targetId` BIGINT NULL,
  `token_hash` CHAR(64) NOT NULL,
  `requested_ip_address` VARCHAR(45) NULL,
  `created_on` DATETIME NOT NULL,
  `expires_on` DATETIME NOT NULL,
  `used_on` DATETIME NULL,
  PRIMARY KEY (`tokenId`),
  KEY `idx_Verification_Token_hash` (`token_hash`),
  KEY `fk_Verification_Token_User1_idx` (`userId`),
  KEY `fk_Security_Token_ENUM_Security_Token_Purpose1_idx` (`purpose`),
  KEY `idx_Security_Token_expires_on` (`expires_on`),
  KEY `fk_Security_Token_ENUM_Token_Target_Type1_idx` (`target_type`),
  CONSTRAINT `fk_Verification_Token_User1` FOREIGN KEY (`userId`) REFERENCES `User` (`userId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Security_Token_ENUM_Security_Token_Purpose1` FOREIGN KEY (`purpose`) REFERENCES `ENUM_Security_Token_Purpose` (`purpose`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Security_Token_ENUM_Token_Target_Type1` FOREIGN KEY (`target_type`) REFERENCES `ENUM_Token_Target_Type` (`target_type`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Should have only one active token per target/purpose';

CREATE TABLE `Setting` (
  `settingId` SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `value` TEXT NOT NULL,
  `updated_by` BIGINT UNSIGNED NULL,
  `updated_on` DATETIME NOT NULL,
  PRIMARY KEY (`settingId`),
  KEY `fk_Setting_User1_idx` (`updated_by`),
  CONSTRAINT `fk_Setting_User1` FOREIGN KEY (`updated_by`) REFERENCES `User` (`userId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Setting_Settings_Definition1` FOREIGN KEY (`settingId`) REFERENCES `Settings_Definition` (`settingId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Will contain the global settings ';

CREATE TABLE `Team` (
  `teamId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `team_name` VARCHAR(100) NOT NULL,
  `constituted_by` VARCHAR(50) NOT NULL COMMENT 'Employee number',
  `constituted_on` DATETIME NOT NULL,
  `decommissioned_by` VARCHAR(50) NULL,
  `decommissioned_on` DATETIME NULL,
  PRIMARY KEY (`teamId`, `team_name`),
  KEY `fk_Team_Employee1_idx` (`constituted_by`),
  KEY `fk_Team_Employee2_idx` (`decommissioned_by`),
  CONSTRAINT `fk_Team_Employee1` FOREIGN KEY (`constituted_by`) REFERENCES `Employee` (`empno`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Team_Employee2` FOREIGN KEY (`decommissioned_by`) REFERENCES `Employee` (`empno`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `User_Event` (
  `eventId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `userId` BIGINT UNSIGNED NOT NULL,
  `event_type` SMALLINT UNSIGNED NOT NULL,
  `message` VARCHAR(500) NOT NULL,
  `ip_address` VARCHAR(45) NULL,
  `created_on` DATETIME NOT NULL,
  PRIMARY KEY (`eventId`),
  KEY `idx_User_Event_userId` (`userId`),
  KEY `idx_User_Event_create_on` (`created_on`),
  KEY `fk_User_Event_ENUM_User_Event_Type1_idx` (`event_type`),
  CONSTRAINT `fk_User_Event_User2` FOREIGN KEY (`userId`) REFERENCES `User` (`userId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_User_Event_ENUM_User_Event_Type1` FOREIGN KEY (`event_type`) REFERENCES `ENUM_User_Event_Type` (`event_type`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `User_Permission` (
  `userId` BIGINT UNSIGNED NOT NULL,
  `rightId` BIGINT UNSIGNED NOT NULL,
  `is_granted` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT 'FALSE means EXPLICIT DENY',
  `granted_by` BIGINT UNSIGNED NOT NULL,
  `granted_on` DATETIME NOT NULL,
  `effective_until` DATETIME NULL,
  `revoked_on` DATETIME NULL,
  PRIMARY KEY (`userId`, `rightId`),
  KEY `fk_User_Right_User1_idx` (`userId`),
  KEY `fk_User_Permission_User1_idx` (`granted_by`),
  KEY `fk_User_Permission_Permission1_idx` (`rightId`),
  CONSTRAINT `fk_User_Right_User1` FOREIGN KEY (`userId`) REFERENCES `User` (`userId`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_User_Permission_User1` FOREIGN KEY (`granted_by`) REFERENCES `User` (`userId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_User_Permission_Permission1` FOREIGN KEY (`rightId`) REFERENCES `Permission` (`permissionId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `User_Role` (
  `userId` BIGINT UNSIGNED NOT NULL,
  `roleId` BIGINT UNSIGNED NOT NULL,
  `granted_by` BIGINT UNSIGNED NULL,
  `granted_on` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `effective_until` DATETIME NULL,
  `revoked_on` DATETIME NULL,
  PRIMARY KEY (`userId`, `roleId`),
  KEY `fk_User_Role_User1_idx` (`userId`),
  KEY `fk_User_Role_Role1_idx` (`roleId`),
  KEY `fk_User_Role_User2_idx` (`granted_by`),
  CONSTRAINT `fk_User_Role_User1` FOREIGN KEY (`userId`) REFERENCES `User` (`userId`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_User_Role_Role1` FOREIGN KEY (`roleId`) REFERENCES `Role` (`roleId`) ON DELETE RESTRICT ON UPDATE NO ACTION,
  CONSTRAINT `fk_User_Role_User2` FOREIGN KEY (`granted_by`) REFERENCES `User` (`userId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `User_Session` (
  `sessionId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `userId` BIGINT UNSIGNED NOT NULL,
  `provider` TINYINT UNSIGNED NOT NULL,
  `session_token_hash` CHAR(64) NOT NULL,
  `ip_address` VARCHAR(45) NOT NULL,
  `user_agent` VARCHAR(500) NOT NULL,
  `device_name` VARCHAR(100) NULL,
  `is_persistent` TINYINT NOT NULL DEFAULT 0,
  `created_on` DATETIME NOT NULL,
  `last_activity_on` DATETIME NOT NULL COMMENT 'Updates while not yet expired or revoked',
  `expires_on` DATETIME NOT NULL,
  `revoked_on` DATETIME NULL,
  PRIMARY KEY (`sessionId`),
  KEY `fk_User_Session_User1_idx` (`userId`),
  KEY `fk_User_Session_ENUM_Auth_Provider1_idx` (`provider`),
  CONSTRAINT `fk_User_Session_User1` FOREIGN KEY (`userId`) REFERENCES `User` (`userId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_User_Session_ENUM_Auth_Provider1` FOREIGN KEY (`provider`) REFERENCES `ENUM_Auth_Provider` (`provider`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `User_Setting` (
  `userId` BIGINT UNSIGNED NOT NULL,
  `settingId` SMALLINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `value` TEXT NOT NULL,
  `updated_on` DATETIME NOT NULL,
  PRIMARY KEY (`settingId`, `userId`),
  KEY `fk_User_Setting_User1_idx` (`userId`),
  CONSTRAINT `fk_User_Setting_User1` FOREIGN KEY (`userId`) REFERENCES `User` (`userId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Will contain user settings ';

CREATE TABLE `Workload` (
  `workloadId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `dutyId` BIGINT UNSIGNED NULL,
  `workload_name` VARCHAR(1000) NOT NULL COMMENT 'Should be the same as Duty.duty if dutyId is not null',
  `description` LONGTEXT NULL COMMENT 'Should be the same as Duty.description if dutyId is not null',
  `measurement_unit` VARCHAR(50) NOT NULL COMMENT 'Unit applicable to result_value.',
  `workload_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `assigned_by` VARCHAR(50) NULL COMMENT 'If assigned by a supervisor',
  `assigned_on` DATETIME NULL COMMENT 'If assigned by a supervisor, date and time task is assigned',
  `due_date` DATE NULL COMMENT 'Target date of completion',
  PRIMARY KEY (`workloadId`),
  KEY `fk_Workload_Duty1_idx` (`dutyId`),
  KEY `fk_Workload_Employee1_idx` (`empno`),
  KEY `fk_Workload_Employee2_idx` (`assigned_by`),
  KEY `fk_Workload_ENUM_Workload_Type1_idx` (`workload_type`),
  CONSTRAINT `fk_Workload_Duty1` FOREIGN KEY (`dutyId`) REFERENCES `Duty` (`dutyId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Workload_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Workload_Employee2` FOREIGN KEY (`assigned_by`) REFERENCES `Employee` (`empno`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Workload_ENUM_Workload_Type1` FOREIGN KEY (`workload_type`) REFERENCES `ENUM_Workload_Type` (`workload_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='A work item. May be recurring or non-recurring';

CREATE TABLE `Billing_Detail` (
  `billing_detailId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `billingId` BIGINT UNSIGNED NOT NULL,
  `empno` VARCHAR(50) NOT NULL,
  `deduction_codeId` INT UNSIGNED NOT NULL COMMENT 'Business code maps the dedcode to the deduction_codeId before recording',
  `account_number` VARCHAR(50) NOT NULL,
  `amount` DECIMAL(18,4) UNSIGNED NOT NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`billing_detailId`),
  KEY `fk_Billing_Detail_Employee1_idx` (`empno`),
  KEY `fk_Billing_Detail_Billing1_idx` (`billingId`),
  CONSTRAINT `fk_Billing_Detail_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Billing_Detail_Billing1` FOREIGN KEY (`billingId`) REFERENCES `Billing` (`billingId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Case_Document` (
  `case_documentId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `caseId` BIGINT UNSIGNED NOT NULL,
  `resourceId` BIGINT UNSIGNED NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`case_documentId`),
  KEY `fk_Case_Document_Case_Registry1_idx` (`caseId`),
  KEY `fk_Case_Document_Resource1_idx` (`resourceId`),
  CONSTRAINT `fk_Case_Document_Case_Registry1` FOREIGN KEY (`caseId`) REFERENCES `Case` (`caseId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Case_Document_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Eligibility_Type_Resource` (
  `eligibility_type_resourceId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `eligibility_type` SMALLINT UNSIGNED NOT NULL,
  `resourceId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`eligibility_type_resourceId`),
  UNIQUE KEY `uq_Eligibility_Type_Resource_eligibility_type_resourceId` (`eligibility_type`, `resourceId`),
  KEY `fk_Eligibility_Type_Resource_ENUM_Eligibility_Type1_idx` (`eligibility_type`),
  KEY `fk_Eligibility_Type_Resource_Resource1_idx` (`resourceId`),
  CONSTRAINT `fk_Eligibility_Type_Resource_ENUM_Eligibility_Type1` FOREIGN KEY (`eligibility_type`) REFERENCES `ENUM_Eligibility_Type` (`eligibility_type`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Eligibility_Type_Resource_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Links eligibility types to supporting resources (issuances/documents).';

CREATE TABLE `Holiday_Calendar` (
  `holidayId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `orgId` BIGINT UNSIGNED NOT NULL,
  `calendar_date` DATE NOT NULL,
  `day_type` TINYINT UNSIGNED NOT NULL,
  `calendar_name` VARCHAR(200) NULL,
  `resourceId` BIGINT UNSIGNED NULL COMMENT 'Indicate issuances that declare holidays and non-working days',
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`holidayId`),
  KEY `fk_Holiday_Calendar_Organization1_idx` (`orgId`),
  KEY `fk_Holiday_Calendar_ENUM_Day_Type1_idx` (`day_type`),
  KEY `fk_Holiday_Calendar_Resource1_idx` (`resourceId`),
  CONSTRAINT `fk_Holiday_Calendar_Organization1` FOREIGN KEY (`orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Holiday_Calendar_ENUM_Day_Type1` FOREIGN KEY (`day_type`) REFERENCES `ENUM_Day_Type` (`day_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Holiday_Calendar_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Holidays and non-working days per office';

CREATE TABLE `Incumbency` (
  `incumbencyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `plantilla_item_number` VARCHAR(50) NULL,
  `positionId` BIGINT UNSIGNED NULL,
  `designationId` BIGINT UNSIGNED NULL COMMENT 'Ignored when either plantilla item number or positionId is specified',
  `empno` VARCHAR(50) NOT NULL,
  `employment_status` TINYINT UNSIGNED NOT NULL,
  `salaryId` INT UNSIGNED NOT NULL COMMENT 'This should point to permanent entries in the Salary table to track applicable changes in SGd and non-SGd salary (including promotion, demotion, decrease in SG due to disciplinary action, step increments, etc.)',
  `hr_action` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `start_date` DATE NULL COMMENT 'Tentative if left blank',
  `end_date` DATE NULL COMMENT 'Blank for current incumbents',
  `mode_of_separation` TINYINT UNSIGNED NULL COMMENT 'Include transfer in the modes of separation; NULL or 0 means still in active service',
  `remarks` LONGTEXT NULL COMMENT 'Keep remarks short for service record-related HR actions',
  `org_unit_name` VARCHAR(255) NULL COMMENT 'Name of the school or main office unit for uploaded historical records that lack Plantilla item number data; ignored when a plantilla item is referenced.',
  PRIMARY KEY (`incumbencyId`),
  KEY `fk_Incumbency_Plantilla_Item1_idx` (`plantilla_item_number`),
  KEY `fk_Incumbency_Position1_idx` (`positionId`),
  KEY `fk_Incumbency_Employee1_idx` (`empno`),
  KEY `fk_Incumbency_Designation1_idx` (`designationId`),
  KEY `fk_Incumbency_ENUM_Emp_Status1_idx` (`employment_status`),
  KEY `fk_Incumbency_ENUM_HR_Action1_idx` (`hr_action`),
  KEY `fk_Incumbency_ENUM_HR_Action2_idx` (`mode_of_separation`),
  KEY `fk_Incumbency_Salary1_idx` (`salaryId`),
  CONSTRAINT `fk_Incumbency_Plantilla_Item1` FOREIGN KEY (`plantilla_item_number`) REFERENCES `Plantilla_Item` (`plantilla_item_number`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Incumbency_Position1` FOREIGN KEY (`positionId`) REFERENCES `Position` (`positionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Incumbency_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Incumbency_Designation1` FOREIGN KEY (`designationId`) REFERENCES `Designation` (`designationId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Incumbency_ENUM_Emp_Status1` FOREIGN KEY (`employment_status`) REFERENCES `ENUM_Emp_Status` (`employment_status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Incumbency_ENUM_HR_Action1` FOREIGN KEY (`hr_action`) REFERENCES `ENUM_HR_Action` (`hr_action`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Incumbency_ENUM_HR_Action2` FOREIGN KEY (`mode_of_separation`) REFERENCES `ENUM_HR_Action` (`hr_action`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Incumbency_Salary1` FOREIGN KEY (`salaryId`) REFERENCES `Salary` (`salaryId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='This should cover all HR actions related to incumbency.';

CREATE TABLE `LD_Needs_Summary` (
  `needs_summaryId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `descriptive_name` VARCHAR(100) NOT NULL COMMENT 'A general/descriptive name for the development need; For L&D programs setup by issuances, a shortened title of the program may be specified instead, although it is preferred that the development needs addressed by the program be listed instead',
  `ref_pm_cycleId` BIGINT UNSIGNED NULL COMMENT 'May be used to filter needs identified in PM cycles',
  `ref_issuanceId` BIGINT UNSIGNED NULL,
  `added_by` VARCHAR(50) NOT NULL,
  `added_on` DATETIME NOT NULL,
  PRIMARY KEY (`needs_summaryId`),
  KEY `fk_LD_Need_Summary_PM_Cycle1_idx` (`ref_pm_cycleId`),
  KEY `fk_LD_Needs_Summary_Resource1_idx` (`ref_issuanceId`),
  CONSTRAINT `fk_LD_Need_Summary_PM_Cycle1` FOREIGN KEY (`ref_pm_cycleId`) REFERENCES `PM_Cycle` (`pm_cycleId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Needs_Summary_Resource1` FOREIGN KEY (`ref_issuanceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `LD_Plan` (
  `ld_planId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `period_start` DATE NOT NULL,
  `period_end` DATE NOT NULL,
  `ld_plan_status` TINYINT UNSIGNED NOT NULL,
  `prepared_by` VARCHAR(50) NOT NULL,
  `prepared_on` DATETIME NOT NULL,
  `approved_by` VARCHAR(50) NULL,
  `approved_on` DATETIME NULL,
  `remarks` VARCHAR(45) NULL,
  `referenceId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`ld_planId`),
  KEY `fk_LD_Plan_Employee1_idx` (`prepared_by`),
  KEY `fk_LD_Plan_Employee2_idx` (`approved_by`),
  KEY `fk_LD_Plan_Resource1_idx` (`referenceId`),
  KEY `fk_LD_Plan_ENUM_LD_Plan_Status1_idx` (`ld_plan_status`),
  CONSTRAINT `fk_LD_Plan_Employee1` FOREIGN KEY (`prepared_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Plan_Employee2` FOREIGN KEY (`approved_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Plan_Resource1` FOREIGN KEY (`referenceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Plan_ENUM_LD_Plan_Status1` FOREIGN KEY (`ld_plan_status`) REFERENCES `ENUM_LD_Plan_Status` (`ld_plan_status`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Leave_Request` (
  `leave_requestId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `leave_typeId` BIGINT UNSIGNED NOT NULL,
  `filed_on` DATETIME NOT NULL,
  `start_date` DATE NOT NULL,
  `end_date` DATE NOT NULL,
  `total_days` DECIMAL(6,2) UNSIGNED NOT NULL DEFAULT 0,
  `leave_status` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `is_paid` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `recommended_by` VARCHAR(50) NULL,
  `recommended_on` DATETIME NULL,
  `approved_by` VARCHAR(50) NULL,
  `approved_on` DATETIME NULL,
  `disapproval_reason` LONGTEXT NULL,
  `remarks` LONGTEXT NULL,
  `resourceId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`leave_requestId`),
  KEY `fk_Leave_Request_Employee1_idx` (`empno`),
  KEY `fk_Leave_Request_Leave_Type1_idx` (`leave_typeId`),
  KEY `fk_Leave_Request_ENUM_Leave_Status1_idx` (`leave_status`),
  KEY `fk_Leave_Request_Resource1_idx` (`resourceId`),
  CONSTRAINT `fk_Leave_Request_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Leave_Request_Leave_Type1` FOREIGN KEY (`leave_typeId`) REFERENCES `Leave_Type` (`leave_typeId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Leave_Request_ENUM_Leave_Status1` FOREIGN KEY (`leave_status`) REFERENCES `ENUM_Leave_Status` (`leave_status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Leave_Request_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Leave application';

CREATE TABLE `Nominee_Score` (
  `scoreId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nominee_evaluationId` INT UNSIGNED NOT NULL,
  `criterionId` BIGINT UNSIGNED NOT NULL,
  `raw_score` DECIMAL(18,4) NULL,
  `max` DECIMAL(18,4) NULL COMMENT 'Ignores max in criterion of this is defined',
  `final_score` DECIMAL(18,4) NULL COMMENT 'Required for finalized CAR',
  PRIMARY KEY (`scoreId`),
  KEY `fk_Nominee_Score_Criterion1_idx` (`criterionId`),
  KEY `fk_Nominee_Score_Nominee_Evaluation1_idx` (`nominee_evaluationId`),
  CONSTRAINT `fk_Nominee_Score_Criterion1` FOREIGN KEY (`criterionId`) REFERENCES `Criterion` (`criterionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Nominee_Score_Nominee_Evaluation1` FOREIGN KEY (`nominee_evaluationId`) REFERENCES `Nominee_Evaluation` (`nominee_evaluationId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `PM_Assigned_Role` (
  `pm_roleId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `pm_role` TINYINT UNSIGNED NOT NULL,
  `pm_cyceId` BIGINT UNSIGNED NOT NULL,
  `org_level` TINYINT UNSIGNED NOT NULL,
  PRIMARY KEY (`pm_roleId`),
  KEY `fk_PM_Role_ENUM_PM_Role1_idx` (`pm_role`),
  KEY `fk_PM_Role_PM_Cycle1_idx` (`pm_cyceId`),
  KEY `fk_PM_Role_Employee1_idx` (`empno`),
  KEY `fk_PM_Role_ENUM_Org_Level1_idx` (`org_level`),
  CONSTRAINT `fk_PM_Role_ENUM_PM_Role1` FOREIGN KEY (`pm_role`) REFERENCES `ENUM_PM_Role` (`pm_role`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Role_PM_Cycle1` FOREIGN KEY (`pm_cyceId`) REFERENCES `PM_Cycle` (`pm_cycleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Role_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Role_ENUM_Org_Level1` FOREIGN KEY (`org_level`) REFERENCES `ENUM_Org_Level` (`org_level`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Most are Ratees, some are both Ratees and Raters, while only one or a select few are also assigned as approvers';

CREATE TABLE `PM_Coaching_Session` (
  `coaching_sessionId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `pm_cycleId` BIGINT UNSIGNED NOT NULL,
  `significant_incidents` VARCHAR(1000) NOT NULL,
  `impact` VARCHAR(1000) NOT NULL,
  `feedback` VARCHAR(1000) NOT NULL,
  `progress` VARCHAR(45) NOT NULL,
  `conducted_on` DATE NULL,
  `concurred_on` DATE NULL,
  `approved_on` DATE NULL,
  PRIMARY KEY (`coaching_sessionId`),
  KEY `fk_PM_Coaching_Session_PM_Cycle1_idx` (`pm_cycleId`),
  KEY `fk_PM_Coaching_Session_Employee1_idx` (`empno`),
  CONSTRAINT `fk_PM_Coaching_Session_PM_Cycle1` FOREIGN KEY (`pm_cycleId`) REFERENCES `PM_Cycle` (`pm_cycleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Coaching_Session_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `PM_Issuance` (
  `issuanceId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL COMMENT 'Name of issuance; may use the abbreviated number and series, if available.',
  `description` LONGTEXT NULL COMMENT 'May include a description if the name is provided is not descriptive enough',
  `pm_cycleId` BIGINT UNSIGNED NOT NULL,
  `resourceId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`issuanceId`),
  KEY `fk_PM_Issuance_Resource1_idx` (`resourceId`),
  KEY `fk_PM_Issuance_PM_Cycle1_idx` (`pm_cycleId`),
  CONSTRAINT `fk_PM_Issuance_Resource10` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Issuance_PM_Cycle1` FOREIGN KEY (`pm_cycleId`) REFERENCES `PM_Cycle` (`pm_cycleId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `PM_Phase` (
  `pm_phaseId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `pm_cycleId` BIGINT UNSIGNED NOT NULL,
  `pm_phase` TINYINT UNSIGNED NOT NULL,
  `target_start` DATE NOT NULL COMMENT 'Date set during cycle planning',
  `target_end` DATE NOT NULL COMMENT 'Date set during cycle planning',
  `actual_start` DATE NULL,
  `actual_end` DATE NULL COMMENT 'For cycles with multiple vacancies, encode this date only when ALL vacancies in the cycle have already completed this phase.',
  `extended` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`pm_phaseId`),
  KEY `fk_PM_Phase_PM_Cycle1_idx` (`pm_cycleId`),
  KEY `fk_PM_Phase_ENUM_PM_Phase1_idx` (`pm_phase`),
  CONSTRAINT `fk_PM_Phase_PM_Cycle1` FOREIGN KEY (`pm_cycleId`) REFERENCES `PM_Cycle` (`pm_cycleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Phase_ENUM_PM_Phase1` FOREIGN KEY (`pm_phase`) REFERENCES `ENUM_PM_Phase` (`pm_phase`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `PM_Team` (
  `pm_teamId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `pm_cycleId` BIGINT UNSIGNED NOT NULL,
  `teamId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`pm_teamId`),
  KEY `fk_PM_Team_PM_Cycle1_idx` (`pm_cycleId`),
  KEY `fk_PM_Team_Team1_idx` (`teamId`),
  CONSTRAINT `fk_PM_Team_PM_Cycle1` FOREIGN KEY (`pm_cycleId`) REFERENCES `PM_Cycle` (`pm_cycleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Team_Team1` FOREIGN KEY (`teamId`) REFERENCES `Team` (`teamId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='This will most likely contain only 1 record per cycle (the designated Performance Management Team); This table may also be used if subcommittees are later formed.';

CREATE TABLE `Payee_Attendance` (
  `attendanceId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `payeeId` BIGINT UNSIGNED NOT NULL,
  `expected_work_days` DECIMAL(18,4) UNSIGNED NOT NULL,
  `actual_work_days` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Non-overtime work units',
  `equivalent_hours_worked` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Authorized non-overtime hours',
  `leave_with_pay_days` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Days of availed authorized leave',
  `leave_without_pay_days` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Absence is still with permission or notification, but with no approval',
  `absent_days` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `overtime_hours` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `night_shift_hours` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `late_minutes` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `undertime_minutes` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `special_holiday_workdays` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `regular_holiday_workdays` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `special_holiday_workdays_OT` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `regular_holiday_workdays_OT` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  PRIMARY KEY (`attendanceId`),
  KEY `fk_Payroll_Attendance_Payroll_Payee1_idx` (`payeeId`),
  CONSTRAINT `fk_Payroll_Attendance_Payroll_Payee1` FOREIGN KEY (`payeeId`) REFERENCES `Payroll_Payee` (`payeeId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Payroll_Component` (
  `componentId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `deduction_codeId` INT UNSIGNED NULL COMMENT 'NULL for earnings',
  `component_name` VARCHAR(45) NOT NULL,
  `component_type` TINYINT UNSIGNED NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`componentId`),
  KEY `fk_Payroll_Component_ENUM_Payroll_Component_Type1_idx` (`component_type`),
  KEY `fk_Payroll_Component_Payroll_Reference_Code1_idx` (`deduction_codeId`),
  CONSTRAINT `fk_Payroll_Component_ENUM_Payroll_Component_Type1` FOREIGN KEY (`component_type`) REFERENCES `ENUM_Payroll_Component_Type` (`component_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Component_Payroll_Reference_Code1` FOREIGN KEY (`deduction_codeId`) REFERENCES `Deduction_Code` (`deduction_codeId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Payroll_Disbursement` (
  `disbursementId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `payrollId` BIGINT UNSIGNED NOT NULL,
  `disbursement_type` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `remittanceId` BIGINT UNSIGNED NULL COMMENT 'Specify only if disbursement is for remittance',
  `reference_number` VARCHAR(50) NULL COMMENT 'May use receipt number or any similar serial code that can be audited',
  `amount` DECIMAL(18,4) UNSIGNED NOT NULL,
  `disbursement_date` DATE NOT NULL,
  `disbursement_status` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `remarks` LONGTEXT NULL COMMENT 'Specify if disbursement type is remittance',
  PRIMARY KEY (`disbursementId`),
  KEY `fk_Payroll_Disbursement_ENUM_Payroll_Disbursement_Type1_idx` (`disbursement_type`),
  KEY `fk_Payroll_Disbursement_Payroll1_idx` (`payrollId`),
  KEY `fk_Payroll_Disbursement_Remittance1_idx` (`remittanceId`),
  KEY `fk_Payroll_Disbursement_ENUM_Disbursement_Status1_idx` (`disbursement_status`),
  CONSTRAINT `fk_Payroll_Disbursement_ENUM_Payroll_Disbursement_Type1` FOREIGN KEY (`disbursement_type`) REFERENCES `ENUM_Payroll_Disbursement_Type` (`disbursement_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Disbursement_Payroll1` FOREIGN KEY (`payrollId`) REFERENCES `Payroll` (`payrollId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Disbursement_Remittance1` FOREIGN KEY (`remittanceId`) REFERENCES `Remittance` (`remittanceId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Disbursement_ENUM_Disbursement_Status1` FOREIGN KEY (`disbursement_status`) REFERENCES `ENUM_Disbursement_Status` (`disbursement_status`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Payroll_Related_Issuance` (
  `issuanceId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `legal_basisId` BIGINT UNSIGNED NOT NULL,
  `resourceId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`issuanceId`),
  KEY `fk_Payroll_Component_Issuance_Resource1_idx` (`resourceId`),
  KEY `fk_Payroll_Component_Issuance_Payroll_Component_Legal_Basis_idx` (`legal_basisId`),
  CONSTRAINT `fk_Payroll_Component_Issuance_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Component_Issuance_Payroll_Component_Legal_Basis1` FOREIGN KEY (`legal_basisId`) REFERENCES `Payroll_Legal_Basis` (`legal_basisId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Connects payroll legal basis to resources';

CREATE TABLE `Plantilla_Item_History` (
  `item_historyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `plantilla_item_number` VARCHAR(50) NOT NULL,
  `item_action` TINYINT UNSIGNED NOT NULL,
  `successor_item_number` VARCHAR(50) NULL COMMENT 'Specify successor item number, if available. Otherwise, keep this NULL',
  `from_orgId` BIGINT UNSIGNED NULL COMMENT 'For transferring items',
  `to_orgId` BIGINT UNSIGNED NULL COMMENT 'For transferring items',
  `effective_date` DATE NOT NULL DEFAULT '2022-06-13' COMMENT 'If effective date is in the future, vacancy will be treated as anticipated.',
  `processed_by` VARCHAR(50) NOT NULL,
  `processed_at` DATETIME NOT NULL,
  `main_document_referenceId` BIGINT UNSIGNED NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`item_historyId`),
  KEY `fk_Plantilla_Item_History_Plantilla_Item1_idx` (`plantilla_item_number`),
  KEY `fk_Plantilla_Item_History_ENUM_Item_Action1_idx` (`item_action`),
  KEY `fk_Plantilla_Item_History_Employee1_idx` (`processed_by`),
  KEY `fk_Plantilla_Item_History_Resource1_idx` (`main_document_referenceId`),
  KEY `fk_Plantilla_Item_History_Plantilla_Item2_idx` (`successor_item_number`),
  KEY `fk_Plantilla_Item_History_Organization1_idx` (`from_orgId`),
  KEY `fk_Plantilla_Item_History_Organization2_idx` (`to_orgId`),
  CONSTRAINT `fk_Plantilla_Item_History_Plantilla_Item1` FOREIGN KEY (`plantilla_item_number`) REFERENCES `Plantilla_Item` (`plantilla_item_number`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_History_ENUM_Item_Action1` FOREIGN KEY (`item_action`) REFERENCES `ENUM_Item_Action` (`item_action`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_History_Employee1` FOREIGN KEY (`processed_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_History_Resource1` FOREIGN KEY (`main_document_referenceId`) REFERENCES `Resource` (`resourceId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_History_Plantilla_Item2` FOREIGN KEY (`successor_item_number`) REFERENCES `Plantilla_Item` (`plantilla_item_number`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_History_Organization1` FOREIGN KEY (`from_orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Plantilla_Item_History_Organization2` FOREIGN KEY (`to_orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Position_History` (
  `position_historyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `positionId` BIGINT UNSIGNED NOT NULL,
  `position_action` TINYINT UNSIGNED NOT NULL,
  `successor_position` BIGINT UNSIGNED NULL COMMENT 'Specify successor position ID, if available. Otherwise, keep this NULL',
  `from_orgId` BIGINT UNSIGNED NULL COMMENT 'For transferring items',
  `to_orgId` BIGINT UNSIGNED NULL COMMENT 'For transferring items',
  `effective_date` DATE NOT NULL DEFAULT '2022-06-13' COMMENT 'If effective date is in the future, vacancy will be treated as anticipated.',
  `processed_by` VARCHAR(50) NOT NULL,
  `processed_at` DATETIME NOT NULL,
  `main_document_referenceId` BIGINT UNSIGNED NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`position_historyId`),
  KEY `fk_Position_History_ENUM_Position_Action1_idx` (`position_action`),
  KEY `fk_Position_History_Position1_idx` (`positionId`),
  KEY `fk_Position_History_Position2_idx` (`successor_position`),
  KEY `fk_Position_History_Organization1_idx` (`from_orgId`),
  KEY `fk_Position_History_Organization2_idx` (`to_orgId`),
  KEY `fk_Position_History_Resource1_idx` (`main_document_referenceId`),
  CONSTRAINT `fk_Position_History_ENUM_Position_Action1` FOREIGN KEY (`position_action`) REFERENCES `ENUM_Position_Action` (`position_action`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_History_Position1` FOREIGN KEY (`positionId`) REFERENCES `Position` (`positionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_History_Position2` FOREIGN KEY (`successor_position`) REFERENCES `Position` (`positionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_History_Organization1` FOREIGN KEY (`from_orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_History_Organization2` FOREIGN KEY (`to_orgId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Position_History_Resource1` FOREIGN KEY (`main_document_referenceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Proceeding` (
  `proceedingId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `proceeding_name` VARCHAR(255) NOT NULL,
  `assigned_team` BIGINT UNSIGNED NOT NULL,
  `proceeding_type` TINYINT UNSIGNED NOT NULL,
  `created_by` VARCHAR(50) NOT NULL,
  `created_at` DATETIME NOT NULL,
  `original_schedule` DATETIME NOT NULL,
  `started_at` DATETIME NULL,
  `ended_at` DATETIME NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`proceedingId`),
  KEY `fk_Proceeding_Team1_idx` (`assigned_team`),
  KEY `fk_Proceeding_ENUM_Proceeding_Type1_idx` (`proceeding_type`),
  KEY `fk_Proceeding_Employee1_idx` (`created_by`),
  CONSTRAINT `fk_Proceeding_Team1` FOREIGN KEY (`assigned_team`) REFERENCES `Team` (`teamId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Proceeding_ENUM_Proceeding_Type1` FOREIGN KEY (`proceeding_type`) REFERENCES `ENUM_Proceeding_Type` (`proceeding_type`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Proceeding_Employee1` FOREIGN KEY (`created_by`) REFERENCES `Employee` (`empno`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Use to record various kinds of proceedings';

CREATE TABLE `RR_Team` (
  `rr_teamId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `sponsored_awardId` BIGINT UNSIGNED NOT NULL,
  `teamId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`rr_teamId`),
  KEY `fk_RR_Team_Sponsored_Award1_idx` (`sponsored_awardId`),
  KEY `fk_RR_Team_Team1_idx` (`teamId`),
  CONSTRAINT `fk_RR_Team_Sponsored_Award1` FOREIGN KEY (`sponsored_awardId`) REFERENCES `Sponsored_Award` (`sponsored_awardId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_RR_Team_Team1` FOREIGN KEY (`teamId`) REFERENCES `Team` (`teamId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `RSP_Issuance` (
  `issuanceId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(255) NOT NULL COMMENT 'Name of issuance; may use the abbreviated number and series, if available.',
  `description` LONGTEXT NULL COMMENT 'May include a description if the name is provided is not descriptive enough',
  `rsp_cycleId` BIGINT UNSIGNED NOT NULL,
  `resourceId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`issuanceId`),
  KEY `fk_RSP_Issuance_RSP_Cycle1_idx` (`rsp_cycleId`),
  KEY `fk_RSP_Issuance_Resource1_idx` (`resourceId`),
  CONSTRAINT `fk_RSP_Issuance_RSP_Cycle1` FOREIGN KEY (`rsp_cycleId`) REFERENCES `RSP_Cycle` (`rsp_cycleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_RSP_Issuance_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `RSP_Phase` (
  `rsp_phaseId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `rsp_cycleId` BIGINT UNSIGNED NOT NULL,
  `rsp_phase` TINYINT UNSIGNED NOT NULL,
  `target_start` DATE NOT NULL,
  `target_end` DATE NOT NULL,
  `actual_start` DATE NULL,
  `actual_end` DATE NULL COMMENT 'For cycles with multiple vacancies, encode this date only when ALL vacancies in the cycle have already completed this phase.',
  `extended` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `ier` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Mark if result of phase is an IER or a shortlist of qualified applicants. If marked as TRUE, finalization of IER triggers the actual end of this phase.',
  `car` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Mark if result of phase is a CAR or a ranked list of applicants. If marked as TRUE, finalization of CAR triggers the actual end of this phase.',
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`rsp_phaseId`),
  KEY `fk_RSP_Phase_ENUM_RSP_Phase1_idx` (`rsp_phase`),
  KEY `fk_RSP_Phase_RSP_Cycle1_idx` (`rsp_cycleId`),
  CONSTRAINT `fk_RSP_Phase_ENUM_RSP_Phase1` FOREIGN KEY (`rsp_phase`) REFERENCES `ENUM_RSP_Phase` (`rsp_phase`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_RSP_Phase_RSP_Cycle1` FOREIGN KEY (`rsp_cycleId`) REFERENCES `RSP_Cycle` (`rsp_cycleId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `RSP_Team` (
  `rsp_teamId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `rsp_cycleId` BIGINT UNSIGNED NOT NULL,
  `teamId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`rsp_teamId`),
  KEY `fk_RSP_Team_RSP_Cycle1_idx` (`rsp_cycleId`),
  KEY `fk_RSP_Team_Team1_idx` (`teamId`),
  UNIQUE KEY `index4` (`rsp_cycleId`, `teamId`),
  CONSTRAINT `fk_RSP_Team_RSP_Cycle1` FOREIGN KEY (`rsp_cycleId`) REFERENCES `RSP_Cycle` (`rsp_cycleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_RSP_Team_Team1` FOREIGN KEY (`teamId`) REFERENCES `Team` (`teamId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Remittance_Reconciliation` (
  `reconciliationId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `remittanceId` BIGINT UNSIGNED NOT NULL,
  `expected_amount` DECIMAL(18,4) UNSIGNED NOT NULL COMMENT 'Total from remittance',
  `settled_amount` DECIMAL(18,4) UNSIGNED NOT NULL COMMENT 'Total from disbursement',
  `variance_amount` DECIMAL(18,4) UNSIGNED NOT NULL,
  `settlement_reference` VARCHAR(50) NOT NULL COMMENT 'Reference number or serial number of transaction for auditing',
  `settlement_date` DATE NOT NULL,
  `reconciled_by` VARCHAR(50) NOT NULL,
  `reconciled_on` DATETIME NOT NULL,
  PRIMARY KEY (`reconciliationId`),
  KEY `fk_Remittance_Reconciliation_Remittance1_idx` (`remittanceId`),
  KEY `fk_Remittance_Reconciliation_Employee1_idx` (`reconciled_by`),
  CONSTRAINT `fk_Remittance_Reconciliation_Remittance1` FOREIGN KEY (`remittanceId`) REFERENCES `Remittance` (`remittanceId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Remittance_Reconciliation_Employee1` FOREIGN KEY (`reconciled_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Reconcile only after disbursements';

CREATE TABLE `Requested_Document` (
  `requested_docId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `doc_description` VARCHAR(255) NOT NULL,
  `doc_type` TINYINT UNSIGNED NOT NULL,
  `doc_requestId` BIGINT UNSIGNED NOT NULL,
  `resourceId` BIGINT UNSIGNED NULL COMMENT 'Set to NULL if requested document is not managed by the system, i.e., manually processed documents that are not uploaded to the system. NULL may be replaced by the actual resourceId once the resource is added or uploaded to the system.',
  PRIMARY KEY (`requested_docId`),
  KEY `fk_Requested_Document_ENUM_Res_Doc_Type1_idx` (`doc_type`),
  KEY `fk_Requested_Document_Document_Request1_idx` (`doc_requestId`),
  KEY `fk_Requested_Document_Resource1_idx` (`resourceId`),
  CONSTRAINT `fk_Requested_Document_ENUM_Res_Doc_Type1` FOREIGN KEY (`doc_type`) REFERENCES `ENUM_Res_Doc_Type` (`doc_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Requested_Document_Document_Request1` FOREIGN KEY (`doc_requestId`) REFERENCES `Document_Request` (`doc_requestId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Requested_Document_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Resource_History` (
  `resource_historyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `resourceId` BIGINT UNSIGNED NOT NULL,
  `revision_number` INT UNSIGNED NOT NULL,
  `content_revision` INT UNSIGNED NOT NULL,
  `resource_history_action` TINYINT UNSIGNED NOT NULL,
  `title` VARCHAR(255) NOT NULL,
  `description` LONGTEXT NULL,
  `file_path` VARCHAR(1000) NULL,
  `web_url` VARCHAR(1000) NULL,
  `file_size` BIGINT UNSIGNED NULL,
  `checksum_sha256` CHAR(64) NULL,
  `transport_used` TINYINT UNSIGNED NULL COMMENT 'Transport associated with this recorded revision',
  `doc_type` TINYINT UNSIGNED NOT NULL,
  `issuing_authority` VARCHAR(100) NULL,
  `issuance_code` VARCHAR(100) NULL,
  `date_issued` DATE NULL,
  `hosting_type` TINYINT UNSIGNED NOT NULL,
  `file_formatId` BIGINT UNSIGNED NOT NULL,
  `fallback_path` VARCHAR(1000) NULL,
  `fallback_retained_on` DATETIME NULL,
  `fallback_discarded_on` DATETIME NULL,
  `changed_by` BIGINT UNSIGNED NULL,
  `changed_on` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`resource_historyId`),
  KEY `idx_Resource_History_resourceId` (`resourceId`),
  KEY `fk_Resource_History_Resource1_idx` (`resourceId`),
  KEY `fk_Resource_History_ENUM_Res_History_Action1_idx` (`resource_history_action`),
  KEY `fk_Resource_History_User1_idx` (`changed_by`),
  KEY `fk_Resource_History_ENUM_File_Transport_Type1_idx` (`transport_used`),
  CONSTRAINT `fk_Resource_History_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_History_ENUM_Res_History_Action1` FOREIGN KEY (`resource_history_action`) REFERENCES `ENUM_Res_History_Action` (`resource_history_action`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_History_User1` FOREIGN KEY (`changed_by`) REFERENCES `User` (`userId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_History_ENUM_File_Transport_Type1` FOREIGN KEY (`transport_used`) REFERENCES `ENUM_File_Transport_Type` (`file_transport_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Immutable metadata snapshots of Resource changes; fallback_* fields are operational storage state maintained by the SESHAT storage worker.';

CREATE TABLE `Resource_Storage_Operation` (
  `operationId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `resourceId` BIGINT UNSIGNED NULL,
  `transport_used` TINYINT UNSIGNED NULL COMMENT 'Transport actually used for this operation',
  `storage_key` VARCHAR(1000) NOT NULL,
  `operation_type` TINYINT UNSIGNED NOT NULL,
  `status` TINYINT UNSIGNED NOT NULL,
  `attempts` SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  `last_error` VARCHAR(500) NULL,
  `created_on` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `next_attempt_on` DATETIME NULL,
  `completed_on` DATETIME NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`operationId`),
  KEY `idx_Resource_Storage_Operation_status` (`status`, `next_attempt_on`),
  KEY `idx_Resource_Storage_Operation_resourceId` (`resourceId`),
  KEY `fk_Resource_Storage_Operation_Resource1_idx` (`resourceId`),
  KEY `fk_Resource_Storage_Operation_ENUM_Storage_Operation_Type1_idx` (`operation_type`),
  KEY `fk_Resource_Storage_Operation_ENUM_Storage_Operation_Status1_idx` (`status`),
  KEY `fk_Resource_Storage_Operation_ENUM_File_Transport_Type1_idx` (`transport_used`),
  CONSTRAINT `fk_Resource_Storage_Operation_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_Storage_Operation_ENUM_Storage_Operation_Type1` FOREIGN KEY (`operation_type`) REFERENCES `ENUM_Storage_Operation_Type` (`operation_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_Storage_Operation_ENUM_Storage_Operation_Status1` FOREIGN KEY (`status`) REFERENCES `ENUM_Storage_Operation_Status` (`status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_Storage_Operation_ENUM_File_Transport_Type1` FOREIGN KEY (`transport_used`) REFERENCES `ENUM_File_Transport_Type` (`file_transport_type`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Persistent queue for deferred storage operations (fallback/orphan cleanup, verification, reconciliation) so remote-storage work survives crashes.';

CREATE TABLE `Schedule_Assignment` (
  `assignmentId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NULL,
  `positionId` BIGINT UNSIGNED NULL COMMENT 'Non-template positions only',
  `plantilla_item_number` VARCHAR(50) NULL COMMENT 'Prefer employee number over Plantilla item number',
  `scheduleId` BIGINT UNSIGNED NOT NULL,
  `requestId` BIGINT UNSIGNED NOT NULL,
  `is_override` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `effective_start` DATE NOT NULL,
  `effective_end` DATE NULL COMMENT 'NULL means indefinite schedule assignment.',
  `assignment_reason` VARCHAR(45) NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`assignmentId`),
  KEY `fk_Shift_Assignment_Position1_idx` (`positionId`),
  KEY `fk_Shift_Assignment_Plantilla_Item1_idx` (`plantilla_item_number`),
  KEY `fk_Schedule_Assignment_Employee1_idx` (`empno`),
  KEY `fk_Schedule_Assignment_Schedule1_idx` (`scheduleId`),
  KEY `fk_Schedule_Assignment_Schedule_Request1_idx` (`requestId`),
  CONSTRAINT `fk_Shift_Assignment_Position1` FOREIGN KEY (`positionId`) REFERENCES `Position` (`positionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Shift_Assignment_Plantilla_Item1` FOREIGN KEY (`plantilla_item_number`) REFERENCES `Plantilla_Item` (`plantilla_item_number`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Schedule_Assignment_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Schedule_Assignment_Schedule1` FOREIGN KEY (`scheduleId`) REFERENCES `Schedule` (`scheduleId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Schedule_Assignment_Schedule_Request1` FOREIGN KEY (`requestId`) REFERENCES `Schedule_Request` (`requestId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Team_Member` (
  `memberId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `teamId` BIGINT UNSIGNED NOT NULL,
  `empno` VARCHAR(50) NOT NULL,
  `team_role` SMALLINT UNSIGNED NOT NULL,
  `assigned` DATETIME NOT NULL,
  `removed` DATETIME NULL,
  PRIMARY KEY (`memberId`),
  KEY `fk_Team_Member_Employee1_idx` (`empno`),
  KEY `fk_Team_Member_ENUM_Team_Role1_idx` (`team_role`),
  KEY `fk_Team_Member_Team1_idx` (`teamId`),
  CONSTRAINT `fk_Team_Member_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Team_Member_ENUM_Team_Role1` FOREIGN KEY (`team_role`) REFERENCES `ENUM_Team_Role` (`team_role`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Team_Member_Team1` FOREIGN KEY (`teamId`) REFERENCES `Team` (`teamId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Term_of_Reference` (
  `torId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `designationId` BIGINT UNSIGNED NOT NULL,
  `dutyId` BIGINT UNSIGNED NOT NULL COMMENT '6',
  `effective_date` DATE NOT NULL,
  PRIMARY KEY (`torId`),
  KEY `fk_Term_of_Reference_Designation1_idx` (`designationId`),
  KEY `fk_Term_of_Reference_Duty1_idx` (`dutyId`),
  CONSTRAINT `fk_Term_of_Reference_Designation1` FOREIGN KEY (`designationId`) REFERENCES `Designation` (`designationId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Term_of_Reference_Duty1` FOREIGN KEY (`dutyId`) REFERENCES `Duty` (`dutyId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Terms of reference';

CREATE TABLE `Unlink_Request` (
  `requestId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `userId` BIGINT UNSIGNED NOT NULL,
  `oauthId` BIGINT UNSIGNED NOT NULL,
  `status` TINYINT UNSIGNED NOT NULL,
  `reason` TEXT NULL,
  `requested_on` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `approved_by` BIGINT UNSIGNED NULL,
  `approved_on` DATETIME NULL,
  `completed_on` DATETIME NULL,
  PRIMARY KEY (`requestId`),
  KEY `fk_Unlink_Request_User1_idx` (`userId`),
  KEY `fk_Unlink_Request_OAuth_Account1_idx` (`oauthId`),
  KEY `fk_Unlink_Request_User2_idx` (`approved_by`),
  KEY `fk_Unlink_Request_ENUM_Unlink_Request_Status1_idx` (`status`),
  CONSTRAINT `fk_Unlink_Request_User1` FOREIGN KEY (`userId`) REFERENCES `User` (`userId`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_Unlink_Request_OAuth_Account1` FOREIGN KEY (`oauthId`) REFERENCES `OAuth_Account` (`oauthId`) ON DELETE CASCADE ON UPDATE NO ACTION,
  CONSTRAINT `fk_Unlink_Request_User2` FOREIGN KEY (`approved_by`) REFERENCES `User` (`userId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Unlink_Request_ENUM_Unlink_Request_Status1` FOREIGN KEY (`status`) REFERENCES `ENUM_Unlink_Request_Status` (`status`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Workload_Transaction` (
  `workload_transactionId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `workloadId` BIGINT UNSIGNED NOT NULL,
  `start_time` DATETIME NOT NULL,
  `end_time` DATETIME NULL COMMENT 'NULL means ONGOING status',
  `workload_status` TINYINT UNSIGNED NOT NULL,
  `result_value` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Capture measurable output',
  `forwarded_to` VARCHAR(50) NULL COMMENT 'For Finished, Waiting for Action, and Transferred status. ',
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`workload_transactionId`),
  KEY `fk_Workload_Transaction_Workload1_idx` (`workloadId`),
  KEY `fk_Workload_Transaction_ENUM_Workload_Status1_idx` (`workload_status`),
  KEY `fk_Workload_Transaction_Employee1_idx` (`forwarded_to`),
  CONSTRAINT `fk_Workload_Transaction_Workload1` FOREIGN KEY (`workloadId`) REFERENCES `Workload` (`workloadId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Workload_Transaction_ENUM_Workload_Status1` FOREIGN KEY (`workload_status`) REFERENCES `ENUM_Workload_Status` (`workload_status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Workload_Transaction_Employee1` FOREIGN KEY (`forwarded_to`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Attendance_Log` (
  `attendanceId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `attendance_date` DATE NOT NULL,
  `attendance_status` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `source` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `assignmentId` BIGINT UNSIGNED NULL,
  `time_in` TIME NULL,
  `time_out` TIME NULL,
  `late_minutes` SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  `undertime_minutes` SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  `half_day` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Automatically marked as TRUE if employee logouts within the threshold of half-day work',
  `half_day_type` TINYINT UNSIGNED NOT NULL COMMENT 'Ignored if half_day is FALSE',
  `is_automatic` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `leave_requestId` BIGINT UNSIGNED NULL,
  `remarks` LONGTEXT NULL,
  `timestamp` DATETIME NOT NULL,
  PRIMARY KEY (`attendanceId`),
  UNIQUE KEY `uq_Attendance_Log_empno_date` (`empno`, `attendance_date`),
  KEY `fk_Attendance_Log_Employee1_idx` (`empno`),
  KEY `fk_Attendance_Log_Leave_Request1_idx` (`leave_requestId`),
  KEY `fk_Attendance_Log_ENUM_Attendance_Source1_idx` (`source`),
  KEY `fk_Attendance_Log_ENUM_Attendance_Status1_idx` (`attendance_status`),
  KEY `fk_Attendance_Log_ENUM_Half_Day_Type1_idx` (`half_day_type`),
  KEY `fk_Attendance_Log_Schedule_Assignment1_idx` (`assignmentId`),
  CONSTRAINT `fk_Attendance_Log_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Attendance_Log_Leave_Request1` FOREIGN KEY (`leave_requestId`) REFERENCES `Leave_Request` (`leave_requestId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Attendance_Log_ENUM_Attendance_Source1` FOREIGN KEY (`source`) REFERENCES `ENUM_Attendance_Source` (`source`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Attendance_Log_ENUM_Attendance_Status1` FOREIGN KEY (`attendance_status`) REFERENCES `ENUM_Attendance_Status` (`status`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Attendance_Log_ENUM_Half_Day_Type1` FOREIGN KEY (`half_day_type`) REFERENCES `ENUM_Half_Day_Type` (`half_day_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Attendance_Log_Schedule_Assignment1` FOREIGN KEY (`assignmentId`) REFERENCES `Schedule_Assignment` (`assignmentId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Daily attendance record per employee';

CREATE TABLE `Employee_Deduction_Exemption` (
  `exemptionId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `deduction_codeId` INT UNSIGNED NOT NULL,
  `componentId` INT UNSIGNED NOT NULL,
  `effective_date` DATE NOT NULL,
  `defunct_date` DATE NULL,
  `legal_basisId` BIGINT UNSIGNED NOT NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`exemptionId`),
  KEY `fk_Employee_Deduction_Exemption_Employee1_idx` (`empno`),
  KEY `fk_Employee_Deduction_Exemption_Payroll_Component1_idx` (`componentId`),
  KEY `fk_Employee_Deduction_Exemption_Payroll_Legal_Basis1_idx` (`legal_basisId`),
  KEY `fk_Employee_Deduction_Exemption_Deduction_Code1_idx` (`deduction_codeId`),
  CONSTRAINT `fk_Employee_Deduction_Exemption_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Employee_Deduction_Exemption_Payroll_Component1` FOREIGN KEY (`componentId`) REFERENCES `Payroll_Component` (`componentId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Employee_Deduction_Exemption_Payroll_Legal_Basis1` FOREIGN KEY (`legal_basisId`) REFERENCES `Payroll_Legal_Basis` (`legal_basisId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Employee_Deduction_Exemption_Deduction_Code1` FOREIGN KEY (`deduction_codeId`) REFERENCES `Deduction_Code` (`deduction_codeId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Employee_Entitlement` (
  `entitlementId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `componentId` INT UNSIGNED NOT NULL,
  `effective_date` DATE NOT NULL,
  `defunct_date` DATE NULL,
  `fixed_amount_override` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `rate_override` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `legal_basisId` BIGINT UNSIGNED NOT NULL COMMENT 'Document references may also be specified here.',
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`entitlementId`),
  KEY `fk_Employee_Entitlement_Employee1_idx` (`empno`),
  KEY `fk_Employee_Entitlement_Payroll_Component1_idx` (`componentId`),
  KEY `fk_Employee_Entitlement_Payroll_Legal_Basis1_idx` (`legal_basisId`),
  CONSTRAINT `fk_Employee_Entitlement_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Employee_Entitlement_Payroll_Component1` FOREIGN KEY (`componentId`) REFERENCES `Payroll_Component` (`componentId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Employee_Entitlement_Payroll_Legal_Basis1` FOREIGN KEY (`legal_basisId`) REFERENCES `Payroll_Legal_Basis` (`legal_basisId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Employee_Voluntary_Deduction` (
  `voluntary_deductionId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `componentId` INT UNSIGNED NOT NULL,
  `deduction_codeId` INT UNSIGNED NOT NULL,
  `amount` DECIMAL(18,4) UNSIGNED NOT NULL,
  `effective_date` DATE NOT NULL,
  `defunct_date` DATE NULL,
  PRIMARY KEY (`voluntary_deductionId`),
  KEY `fk_Employee_Voluntary_Deduction_Employee1_idx` (`empno`),
  KEY `fk_Employee_Voluntary_Deduction_Deduction_Code1_idx` (`deduction_codeId`),
  KEY `fk_Employee_Voluntary_Deduction_Payroll_Component1_idx` (`componentId`),
  CONSTRAINT `fk_Employee_Voluntary_Deduction_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Employee_Voluntary_Deduction_Deduction_Code1` FOREIGN KEY (`deduction_codeId`) REFERENCES `Deduction_Code` (`deduction_codeId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Employee_Voluntary_Deduction_Payroll_Component1` FOREIGN KEY (`componentId`) REFERENCES `Payroll_Component` (`componentId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `LD_Org_Need` (
  `org_needId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `org_dev_needId` BIGINT UNSIGNED NOT NULL,
  `need_summaryId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`org_needId`),
  KEY `fk_LD_Org_Need_Org_Development_Need1_idx` (`org_dev_needId`),
  KEY `fk_LD_Org_Need_LD_Need_Summary1_idx` (`need_summaryId`),
  UNIQUE KEY `uq_LD_Org_Need_Unique` (`org_dev_needId`, `need_summaryId`),
  CONSTRAINT `fk_LD_Org_Need_Org_Development_Need1` FOREIGN KEY (`org_dev_needId`) REFERENCES `Org_Development_Need` (`org_dev_needId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Org_Need_LD_Need_Summary1` FOREIGN KEY (`need_summaryId`) REFERENCES `LD_Needs_Summary` (`needs_summaryId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `LD_Plan_History` (
  `ld_plan_historyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ld_planId` BIGINT UNSIGNED NOT NULL,
  `processed_by` VARCHAR(50) NOT NULL,
  `processed_on` DATETIME NOT NULL,
  `ld_plan_action` TINYINT UNSIGNED NOT NULL,
  `remarks` VARCHAR(45) NULL,
  PRIMARY KEY (`ld_plan_historyId`),
  KEY `fk_LD_Plan_History_LD_Plan1_idx` (`ld_planId`),
  KEY `fk_LD_Plan_History_ENUM_LD_Plan_Action1_idx` (`ld_plan_action`),
  CONSTRAINT `fk_LD_Plan_History_LD_Plan1` FOREIGN KEY (`ld_planId`) REFERENCES `LD_Plan` (`ld_planId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Plan_History_ENUM_LD_Plan_Action1` FOREIGN KEY (`ld_plan_action`) REFERENCES `ENUM_LD_Plan_Action` (`ld_plan_action`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `LD_Program` (
  `ld_programId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(200) NOT NULL,
  `proponent` VARCHAR(50) NULL COMMENT 'Employee number of proponent; specify if initiative within the organization unit.',
  `description` LONGTEXT NULL,
  `program_start_date` VARCHAR(45) NULL,
  `program_end_date` VARCHAR(45) NULL,
  `training_type` TINYINT UNSIGNED NOT NULL,
  `delivery_type` TINYINT UNSIGNED NOT NULL,
  `org_level` TINYINT UNSIGNED NOT NULL COMMENT 'The governance level of this program (i.e., sponsored by the CO, by the RO, by the DO, or by an office, unit, or school). Use Unknown if external',
  `target_participants_description` LONGTEXT NULL,
  `ld_planId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`ld_programId`),
  KEY `fk_LD_Program_Employee1_idx` (`proponent`),
  KEY `fk_LD_Program_ENUM_LD_Delivery_Type1_idx` (`delivery_type`),
  KEY `fk_LD_Program_ENUM_Training_Type1_idx` (`training_type`),
  KEY `fk_LD_Program_LD_Plan1_idx` (`ld_planId`),
  KEY `fk_LD_Program_ENUM_Org_Level1_idx` (`org_level`),
  CONSTRAINT `fk_LD_Program_Employee1` FOREIGN KEY (`proponent`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Program_ENUM_LD_Delivery_Type1` FOREIGN KEY (`delivery_type`) REFERENCES `ENUM_LD_Delivery_Type` (`delivery_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Program_ENUM_Training_Type1` FOREIGN KEY (`training_type`) REFERENCES `ENUM_Training_Type` (`training_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Program_ENUM_Org_Level1` FOREIGN KEY (`org_level`) REFERENCES `ENUM_Org_Level` (`org_level`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Program_LD_Plan1` FOREIGN KEY (`ld_planId`) REFERENCES `LD_Plan` (`ld_planId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Leave_Ledger` (
  `ledgerId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `leave_typeId` BIGINT UNSIGNED NOT NULL,
  `transaction` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `quantity` DECIMAL(6,2) NOT NULL DEFAULT 0,
  `effective_date` DATE NOT NULL,
  `leave_requestId` BIGINT UNSIGNED NULL,
  `remarks` LONGTEXT NULL,
  `timestamp` DATETIME NOT NULL,
  PRIMARY KEY (`ledgerId`),
  KEY `fk_Leave_Ledger_Employee1_idx` (`empno`),
  KEY `fk_Leave_Ledger_Leave_Type1_idx` (`leave_typeId`),
  KEY `fk_Leave_Ledger_Leave_Request1_idx` (`leave_requestId`),
  KEY `fk_Leave_Ledger_ENUM_Leave_Transaction1_idx` (`transaction`),
  CONSTRAINT `fk_Leave_Ledger_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Leave_Ledger_Leave_Type1` FOREIGN KEY (`leave_typeId`) REFERENCES `Leave_Type` (`leave_typeId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Leave_Ledger_Leave_Request1` FOREIGN KEY (`leave_requestId`) REFERENCES `Leave_Request` (`leave_requestId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Leave_Ledger_ENUM_Leave_Transaction1` FOREIGN KEY (`transaction`) REFERENCES `ENUM_Leave_Transaction` (`transaction`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Every credit/debit movement in leave credits; quantity stores minutes';

CREATE TABLE `Nominee_Evaluation_History` (
  `nom_eval_histId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nominee_evaluationId` INT UNSIGNED NOT NULL,
  `memberId` BIGINT UNSIGNED NOT NULL COMMENT 'R&R member who viewed or modified the record',
  `update` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'FALSE: Viewed evaluation record
TRUE: Edited/saved evaluation record',
  `timestamp` DATETIME NOT NULL,
  PRIMARY KEY (`nom_eval_histId`),
  KEY `fk_Nominee_Evaluation_History_Nominee_Evaluation1_idx` (`nominee_evaluationId`),
  KEY `fk_Nominee_Evaluation_History_Team_Member1_idx` (`memberId`),
  CONSTRAINT `fk_Nominee_Evaluation_History_Nominee_Evaluation1` FOREIGN KEY (`nominee_evaluationId`) REFERENCES `Nominee_Evaluation` (`nominee_evaluationId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Nominee_Evaluation_History_Team_Member1` FOREIGN KEY (`memberId`) REFERENCES `Team_Member` (`memberId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `PM_Coaching_Mechanism` (
  `coaching_mechanismId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `coaching_sessionId` BIGINT UNSIGNED NOT NULL,
  `coaching_mechanism` TINYINT UNSIGNED NOT NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`coaching_mechanismId`),
  KEY `fk_PM_Coaching_Mechanism_PM_Coaching_Session1_idx` (`coaching_sessionId`),
  KEY `fk_PM_Coaching_Mechanism_ENUM_Coaching_Mechanism1_idx` (`coaching_mechanism`),
  CONSTRAINT `fk_PM_Coaching_Mechanism_PM_Coaching_Session1` FOREIGN KEY (`coaching_sessionId`) REFERENCES `PM_Coaching_Session` (`coaching_sessionId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Coaching_Mechanism_ENUM_Coaching_Mechanism1` FOREIGN KEY (`coaching_mechanism`) REFERENCES `ENUM_Coaching_Mechanism` (`coaching_mechanism`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `PM_Proceeding` (
  `pm_proceedingId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `pm_cycleId` BIGINT UNSIGNED NOT NULL,
  `pm_phaseId` BIGINT UNSIGNED NOT NULL COMMENT 'Identify to which RSP phase this proceeding belongs',
  `proceedingId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`pm_proceedingId`),
  KEY `fk_PM_Proceeding_PM_Cycle1_idx` (`pm_cycleId`),
  KEY `fk_PM_Proceeding_PM_Phase1_idx` (`pm_phaseId`),
  KEY `fk_PM_Proceeding_Proceeding1_idx` (`proceedingId`),
  CONSTRAINT `fk_PM_Proceeding_PM_Cycle1` FOREIGN KEY (`pm_cycleId`) REFERENCES `PM_Cycle` (`pm_cycleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Proceeding_PM_Phase1` FOREIGN KEY (`pm_phaseId`) REFERENCES `PM_Phase` (`pm_phaseId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Proceeding_Proceeding1` FOREIGN KEY (`proceedingId`) REFERENCES `Proceeding` (`proceedingId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='For meetings, planning, deliberations, etc.';

CREATE TABLE `Payroll_Component_Version` (
  `component_versionId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `componentId` INT UNSIGNED NOT NULL,
  `version_name` VARCHAR(50) NOT NULL COMMENT 'Version name defined by user',
  `version_number` INT UNSIGNED NOT NULL COMMENT 'Automatically generated version number for component',
  `amount_strategy` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `fixed_amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Fixed default value defined in tables, policies, or legal bases; leave as zero (0) if computed from other amounts',
  `base_amount_source` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `base_amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Base amount to be used as multiplicand to the percentage rate; Leave as zero (0) if base amount is variable but has a definite source (identify source in base_amount_source)',
  `ceiling_amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Result amount shall be compared to this before recording to payroll item',
  `percentage_rate` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'System should automatically use 100% for salary/wage (from Salary table)',
  `taxable` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `tax_threshold` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Zero (0)/no threshold means full amount is taxable. To date, 90,000.00 is the annual threshold for taxable bonuses and incentives. Not applicable if taxable flag is FALSE.',
  `formula_expression` LONGTEXT NOT NULL COMMENT 'Textual representation of formula, if any',
  `legal_basisId` BIGINT UNSIGNED NULL,
  `effective_date` DATE NOT NULL DEFAULT '2023-06-13' COMMENT 'Default is founding anniversary of the DepEd Sto. Tomas City',
  `defunct_date` DATE NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`component_versionId`),
  KEY `fk_Payroll_Component_Version_Payroll_Component1_idx` (`componentId`),
  KEY `fk_Payroll_Component_Version_ENUM_Base_Amount_Source1_idx` (`base_amount_source`),
  KEY `fk_Payroll_Component_Version_Payroll_Legal_Basis1_idx` (`legal_basisId`),
  KEY `fk_Payroll_Component_Version_ENUM_Amount_Strategy1_idx` (`amount_strategy`),
  CONSTRAINT `fk_Payroll_Component_Version_Payroll_Component1` FOREIGN KEY (`componentId`) REFERENCES `Payroll_Component` (`componentId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Component_Version_ENUM_Base_Amount_Source1` FOREIGN KEY (`base_amount_source`) REFERENCES `ENUM_Base_Amount_Source` (`base_amount_source`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Component_Version_Payroll_Legal_Basis1` FOREIGN KEY (`legal_basisId`) REFERENCES `Payroll_Legal_Basis` (`legal_basisId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Component_Version_ENUM_Amount_Strategy1` FOREIGN KEY (`amount_strategy`) REFERENCES `ENUM_Amount_Strategy` (`amount_strategy`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Some payroll components may not be applicable to all payees, particularly those considered ''not yet integrated''; Set rules to govern these in the business logic';

CREATE TABLE `Performance` (
  `performanceId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `pm_cycleId` BIGINT UNSIGNED NOT NULL,
  `start_date` DATE NOT NULL COMMENT 'The same as start date in PM cycle, but may vary depending on actual start',
  `end_date` DATE NOT NULL COMMENT 'The same as end date in PM Cycle, but may be changed later on',
  `rater` BIGINT UNSIGNED NOT NULL,
  `approver` BIGINT UNSIGNED NOT NULL,
  `replaced_on` DATETIME NULL COMMENT 'Generate if a Performance record has been replaced by a newer one; NULL value means a performance record is still active.',
  `orig_performanceId` BIGINT UNSIGNED NULL COMMENT 'Specify if a Performance record is drafted to replace an older one; NULL value means Performance record is not a replacement',
  PRIMARY KEY (`performanceId`),
  KEY `fk_Performance_Employee1_idx` (`empno`),
  KEY `fk_Performance_PM_Cycle1_idx` (`pm_cycleId`),
  KEY `fk_Performance_PM_Role1_idx` (`rater`),
  KEY `fk_Performance_PM_Role2_idx` (`approver`),
  KEY `fk_Performance_SELF1_idx` (`orig_performanceId`),
  CONSTRAINT `fk_Performance_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Performance_PM_Cycle1` FOREIGN KEY (`pm_cycleId`) REFERENCES `PM_Cycle` (`pm_cycleId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Performance_PM_Role1` FOREIGN KEY (`rater`) REFERENCES `PM_Assigned_Role` (`pm_roleId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Performance_PM_Role2` FOREIGN KEY (`approver`) REFERENCES `PM_Assigned_Role` (`pm_roleId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Performance_SELF1` FOREIGN KEY (`orig_performanceId`) REFERENCES `Performance` (`performanceId`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Proceeding_Document` (
  `documentId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `proceedingId` BIGINT UNSIGNED NOT NULL,
  `resourceId` BIGINT UNSIGNED NOT NULL,
  `label` VARCHAR(100) NOT NULL,
  `added_on` DATETIME NOT NULL,
  PRIMARY KEY (`documentId`),
  KEY `fk_Proceeding_Document_Proceeding1_idx` (`proceedingId`),
  KEY `fk_Proceeding_Document_Resource1_idx` (`resourceId`),
  CONSTRAINT `fk_Proceeding_Document_Proceeding1` FOREIGN KEY (`proceedingId`) REFERENCES `Proceeding` (`proceedingId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Proceeding_Document_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Record uploaded or generated documents';

CREATE TABLE `Proceeding_Minutes` (
  `minutesId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `proceedingId` BIGINT UNSIGNED NOT NULL,
  `minutes` LONGTEXT NOT NULL,
  `recorded_by` VARCHAR(50) NOT NULL,
  `first_recorded_on` DATETIME NOT NULL,
  `last_updated_on` DATETIME NOT NULL,
  `remarks` VARCHAR(100) NULL,
  PRIMARY KEY (`minutesId`),
  KEY `fk_Proceeding_Minutes_Proceeding1_idx` (`proceedingId`),
  KEY `fk_Proceeding_Minutes_Employee1_idx` (`recorded_by`),
  CONSTRAINT `fk_Proceeding_Minutes_Proceeding1` FOREIGN KEY (`proceedingId`) REFERENCES `Proceeding` (`proceedingId`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Proceeding_Minutes_Employee1` FOREIGN KEY (`recorded_by`) REFERENCES `Employee` (`empno`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Use to record minutes. Multiple minutes may be recorded by multiple participants.';

CREATE TABLE `Proceeding_Participant` (
  `participantId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `proceedingId` BIGINT UNSIGNED NOT NULL,
  `empno` VARCHAR(50) NOT NULL,
  PRIMARY KEY (`participantId`),
  KEY `fk_Proceeding_Participant_Employee1_idx` (`empno`),
  KEY `fk_Proceeding_Participant_Proceeding1_idx` (`proceedingId`),
  CONSTRAINT `fk_Proceeding_Participant_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE NO ACTION ON UPDATE NO ACTION,
  CONSTRAINT `fk_Proceeding_Participant_Proceeding1` FOREIGN KEY (`proceedingId`) REFERENCES `Proceeding` (`proceedingId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Records employees who attended/participated in the proceedings using the system.';

CREATE TABLE `RSP_Proceeding` (
  `rsp_proceedingId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `rsp_cycleId` BIGINT UNSIGNED NOT NULL,
  `rsp_phaseId` BIGINT UNSIGNED NOT NULL COMMENT 'Identify to which RSP phase this proceeding belongs',
  `proceedingId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`rsp_proceedingId`),
  KEY `fk_RSP_Proceeding_Proceeding1_idx` (`proceedingId`),
  KEY `fk_RSP_Proceeding_RSP_Cycle1_idx` (`rsp_cycleId`),
  KEY `fk_RSP_Proceeding_RSP_Phase1_idx` (`rsp_phaseId`),
  UNIQUE KEY `uq_RSP_Proceeding1` (`rsp_cycleId`, `proceedingId`),
  CONSTRAINT `fk_RSP_Proceeding_Proceeding1` FOREIGN KEY (`proceedingId`) REFERENCES `Proceeding` (`proceedingId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_RSP_Proceeding_RSP_Cycle1` FOREIGN KEY (`rsp_cycleId`) REFERENCES `RSP_Cycle` (`rsp_cycleId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_RSP_Proceeding_RSP_Phase1` FOREIGN KEY (`rsp_phaseId`) REFERENCES `RSP_Phase` (`rsp_phaseId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='For meetings, initial evaluations, comparative assessments, and deliberations.';

CREATE TABLE `Schedule_Entry` (
  `entryId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `scheduleId` BIGINT UNSIGNED NOT NULL,
  `assignmentId` BIGINT UNSIGNED NULL COMMENT 'Use only for Session schedule type',
  `schedule_day` TINYINT UNSIGNED NULL COMMENT 'Day of the week or day of the schedule cycle; Use 0 (zero) for unforeseen use case scenario
',
  `start_time` TIME NULL,
  `end_time` TIME NULL COMMENT 'Descriptive only; Derive expected end time via business logic to ensure simpler calculations',
  `earliest_in` TIME NULL COMMENT 'For full flexi schedule type',
  `latest_in` TIME NULL COMMENT 'For full flexi schedule type',
  `work_minutes` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 480 COMMENT 'Minutes that should be alloted to work; 480-minute default, equivalent to 8 hours; Will be ignored for rest days',
  `paid_break_minutes` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 30 COMMENT 'Minutes alloted for paid break times; Counted as work time; Will be ignored for rest days',
  `unpaid_break_minutes` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Minutes alloted for unpaid break times; Not counted as work time; Will be ignored for rest days',
  `work_period_name` VARCHAR(20) NULL COMMENT 'For session/teacher schedule type',
  `subject_code` VARCHAR(20) NULL COMMENT 'For session/teacher schedule type',
  `course_code` VARCHAR(20) NULL COMMENT 'For session/teacher schedule type',
  `section_code` VARCHAR(30) NULL COMMENT 'For session/teacher schedule type',
  `room_code` VARCHAR(40) NULL COMMENT 'For session/teacher schedule type',
  `is_rest_day` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`entryId`),
  KEY `fk_Schedule_Entry_Schedule1_idx` (`scheduleId`),
  KEY `fk_Schedule_Entry_ENUM_Weekday1_idx` (`schedule_day`),
  KEY `fk_Schedule_Entry_Schedule_Assignment1_idx` (`assignmentId`),
  CONSTRAINT `fk_Schedule_Entry_Schedule1` FOREIGN KEY (`scheduleId`) REFERENCES `Schedule` (`scheduleId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Schedule_Entry_ENUM_Weekday1` FOREIGN KEY (`schedule_day`) REFERENCES `ENUM_Weekday` (`weekday`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Schedule_Entry_Schedule_Assignment1` FOREIGN KEY (`assignmentId`) REFERENCES `Schedule_Assignment` (`assignmentId`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Vacancy` (
  `vacancyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `plantilla_item_number` VARCHAR(50) NULL,
  `item_historyId` BIGINT UNSIGNED NULL COMMENT 'Should define at least one history item',
  `positionId` BIGINT UNSIGNED NULL,
  `position_historyId` BIGINT UNSIGNED NULL COMMENT 'Should define at least one history item',
  `anticipated` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Mark as TRUE if item is marked as vacant before the vacancy date.',
  `application_code_prefix` VARCHAR(25) NOT NULL COMMENT 'For use in assigning application codes. May be based on part of the Plantilla item number.',
  `rsp_cycleId` BIGINT UNSIGNED NULL COMMENT 'An RSP cycle is created and the vacancy is assigned to it. Multiple vacancies can be assigned to a single RSP cycle. An RSP cycle may also be split, when necessary.',
  `criteriaId` BIGINT UNSIGNED NULL COMMENT 'Top-level criterionId that represents the set of criteria to be used.',
  `tagsId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`vacancyId`),
  KEY `fk_Vacancy_Plantilla_Item1_idx` (`plantilla_item_number`),
  KEY `fk_Vacancy_Position1_idx` (`positionId`),
  KEY `fk_Vacancy_RSP_Criterion1_idx` (`criteriaId`),
  KEY `fk_Vacancy_Tags1_idx` (`tagsId`),
  KEY `fk_Vacancy_Plantilla_Item_History1_idx` (`item_historyId`),
  KEY `fk_Vacancy_Position_History1_idx` (`position_historyId`),
  KEY `fk_Vacancy_RSP_Cycle1_idx` (`rsp_cycleId`),
  CONSTRAINT `fk_Vacancy_Plantilla_Item1` FOREIGN KEY (`plantilla_item_number`) REFERENCES `Plantilla_Item` (`plantilla_item_number`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Vacancy_Position1` FOREIGN KEY (`positionId`) REFERENCES `Position` (`positionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Vacancy_RSP_Criterion1` FOREIGN KEY (`criteriaId`) REFERENCES `Criterion` (`criterionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Vacancy_Tags1` FOREIGN KEY (`tagsId`) REFERENCES `Tags` (`tagsId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Vacancy_Plantilla_Item_History1` FOREIGN KEY (`item_historyId`) REFERENCES `Plantilla_Item_History` (`item_historyId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Vacancy_Position_History1` FOREIGN KEY (`position_historyId`) REFERENCES `Position_History` (`position_historyId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Vacancy_RSP_Cycle1` FOREIGN KEY (`rsp_cycleId`) REFERENCES `RSP_Cycle` (`rsp_cycleId`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Attendance_Resource_Link` (
  `linkId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `resourceId` BIGINT UNSIGNED NOT NULL,
  `attendanceId` BIGINT UNSIGNED NOT NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`linkId`),
  KEY `fk_Resource_Link_Resource1_idx` (`resourceId`),
  KEY `fk_Attendance_Resource_Link_Attendance_Log1_idx` (`attendanceId`),
  CONSTRAINT `fk_Resource_Link_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Attendance_Resource_Link_Attendance_Log1` FOREIGN KEY (`attendanceId`) REFERENCES `Attendance_Log` (`attendanceId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Generic attachments (leave forms, travel orders, travel authorities, official issuances)';

CREATE TABLE `CAR` (
  `carId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `vacancyId` BIGINT UNSIGNED NOT NULL,
  `version` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT 'For multiple versions of the CAR. Only the latest version shall be used/issued. It is recommended to avoid having multiple versions of the CAR to maintain trust in the integrity of the RSP process',
  `finalized_on` DATETIME NULL COMMENT 'Finalization may involve the complete digital signing of the CAR. Cannot be unset in IHRMIS once this has been set.',
  PRIMARY KEY (`carId`),
  KEY `fk_IER_Vacancy1_idx` (`vacancyId`),
  CONSTRAINT `fk_IER_Vacancy10` FOREIGN KEY (`vacancyId`) REFERENCES `Vacancy` (`vacancyId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `IER` (
  `ierId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `vacancyId` BIGINT UNSIGNED NOT NULL,
  `version` TINYINT UNSIGNED NOT NULL DEFAULT 1 COMMENT 'For multiple versions of the IER. Only the latest version should be used/issued. It is recommended to avoid having multiple versions of the IER to maintain trust in the integrity of the RSP process',
  `finalized_by` VARCHAR(50) NULL,
  `finalized_on` DATETIME NULL COMMENT 'Finalization may involve the digital signing of the IER. Cannot be unset in IHRMIS once this has been set.',
  PRIMARY KEY (`ierId`),
  KEY `fk_IER_Vacancy1_idx` (`vacancyId`),
  KEY `fk_IER_Employee1_idx` (`finalized_by`),
  CONSTRAINT `fk_IER_Vacancy1` FOREIGN KEY (`vacancyId`) REFERENCES `Vacancy` (`vacancyId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_IER_Employee1` FOREIGN KEY (`finalized_by`) REFERENCES `Employee` (`empno`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Job_Application` (
  `application_code` VARCHAR(50) NOT NULL,
  `personId` BIGINT UNSIGNED NOT NULL,
  `vacancyId` BIGINT UNSIGNED NOT NULL,
  `checked_on` DATETIME NULL COMMENT 'Only filled if applicant submits application documents for checking before having the checklist notarized or signed by an official authorized to administer oath.',
  `checked_by` VARCHAR(50) NOT NULL COMMENT 'Only filled if applicant submits application documents for checking before having the checklist notarized or signed by an official authorized to administer oath.',
  `submitted_on` DATETIME NULL,
  `include_in_ier` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `include_in_car` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Included only if applicant is qualified and has attended all necessary assessments. Care should be taken to ensure that ALL qualified applicants are included.',
  `tagsId` BIGINT UNSIGNED NULL,
  PRIMARY KEY (`application_code`),
  KEY `fk_Job_Application_Vacancy1_idx` (`vacancyId`),
  KEY `fk_Job_Application_Person1_idx` (`personId`),
  KEY `fk_Job_Application_Tags1_idx` (`tagsId`),
  KEY `fk_Job_Application_Employee1_idx` (`checked_by`),
  UNIQUE KEY `uq_Job_Application1` (`personId`, `vacancyId`),
  CONSTRAINT `fk_Job_Application_Vacancy1` FOREIGN KEY (`vacancyId`) REFERENCES `Vacancy` (`vacancyId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Job_Application_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Job_Application_Tags1` FOREIGN KEY (`tagsId`) REFERENCES `Tags` (`tagsId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Job_Application_Employee1` FOREIGN KEY (`checked_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `LD_Needs_Program` (
  `need_programId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ld_programId` BIGINT UNSIGNED NOT NULL,
  `needs_summaryId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`need_programId`),
  KEY `fk_LD_Need_Program_LD_Need_Summary1_idx` (`needs_summaryId`),
  KEY `fk_LD_Need_Program_LD_Program1_idx` (`ld_programId`),
  UNIQUE KEY `uq_LD_Needs_Program_UNIQUE` (`ld_programId`, `needs_summaryId`),
  CONSTRAINT `fk_LD_Need_Program_LD_Need_Summary1` FOREIGN KEY (`needs_summaryId`) REFERENCES `LD_Needs_Summary` (`needs_summaryId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Need_Program_LD_Program1` FOREIGN KEY (`ld_programId`) REFERENCES `LD_Program` (`ld_programId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `LD_Program_Proceeding` (
  `ld_program_proceeding` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ld_programId` BIGINT UNSIGNED NOT NULL,
  `proceedingId` BIGINT UNSIGNED NOT NULL,
  `target_start` DATETIME NOT NULL COMMENT 'Should be the same as Proceeding.original_schedule.',
  `target_end` DATETIME NULL,
  `duration` DECIMAL(18,4) UNSIGNED NULL COMMENT 'If specified, this will be the target duration',
  `time_unit` TINYINT UNSIGNED NULL,
  `venue` VARCHAR(100) NULL,
  PRIMARY KEY (`ld_program_proceeding`),
  KEY `fk_LD_Program_Proceeding_LD_Program1_idx` (`ld_programId`),
  KEY `fk_LD_Program_Proceeding_Proceeding1_idx` (`proceedingId`),
  KEY `fk_LD_Program_Proceeding_ENUM_Time_Unit1_idx` (`time_unit`),
  CONSTRAINT `fk_LD_Program_Proceeding_LD_Program1` FOREIGN KEY (`ld_programId`) REFERENCES `LD_Program` (`ld_programId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Program_Proceeding_Proceeding1` FOREIGN KEY (`proceedingId`) REFERENCES `Proceeding` (`proceedingId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Program_Proceeding_ENUM_Time_Unit1` FOREIGN KEY (`time_unit`) REFERENCES `ENUM_Time_Unit` (`time_unit`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Note: Proceeding type is declared in Proceeding.proceeding_type.';

CREATE TABLE `LD_Program_Team` (
  `ld_teamId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ld_programId` BIGINT UNSIGNED NOT NULL,
  `teamId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`ld_teamId`),
  KEY `fk_LD_Program_Team_Team1_idx` (`teamId`),
  KEY `fk_LD_Program_Team_LD_Program1_idx` (`ld_programId`),
  CONSTRAINT `fk_LD_Program_Team_Team1` FOREIGN KEY (`teamId`) REFERENCES `Team` (`teamId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Program_Team_LD_Program1` FOREIGN KEY (`ld_programId`) REFERENCES `LD_Program` (`ld_programId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `LD_Recipient` (
  `ld_recipientId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `personId` BIGINT UNSIGNED NOT NULL COMMENT 'L&D is connected to person data instead of employee data to ensure continuity of training records in case of changes in employee number.',
  `ld_programId` BIGINT UNSIGNED NOT NULL,
  `added_by` VARCHAR(50) NOT NULL,
  `added_on` DATETIME NOT NULL,
  PRIMARY KEY (`ld_recipientId`),
  KEY `fk_LD_Recipient_LD_Program1_idx` (`ld_programId`),
  KEY `fk_LD_Recipient_Person1_idx` (`personId`),
  KEY `fk_LD_Recipient_Employee1_idx` (`added_by`),
  CONSTRAINT `fk_LD_Recipient_LD_Program1` FOREIGN KEY (`ld_programId`) REFERENCES `LD_Program` (`ld_programId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Recipient_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Recipient_Employee1` FOREIGN KEY (`added_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `PM_Classroom_Observation` (
  `pm_coId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `performanceId` BIGINT UNSIGNED NOT NULL,
  `classroom_observationId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`pm_coId`),
  KEY `fk_PM_Classroom_Observation_Performance1_idx` (`performanceId`),
  KEY `fk_PM_Classroom_Observation_Classroom_Observation1_idx` (`classroom_observationId`),
  KEY `fk_PM_Classroom_Observation_Employee1_idx` (`empno`),
  CONSTRAINT `fk_PM_Classroom_Observation_Performance1` FOREIGN KEY (`performanceId`) REFERENCES `Performance` (`performanceId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Classroom_Observation_Classroom_Observation1` FOREIGN KEY (`classroom_observationId`) REFERENCES `Classroom_Observation` (`classroom_observationId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Classroom_Observation_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `PM_Competency_Indicator` (
  `pm_competency_indicatorId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `competency_indicator` BIGINT UNSIGNED NOT NULL,
  `score` TINYINT UNSIGNED NULL COMMENT 'A score from 1 to 5 signifying the achievement of indicator. Given at the end of a performance cycle',
  `performanceId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`pm_competency_indicatorId`),
  KEY `fk_PM_Competency_ENUM_PM_Competency1_idx` (`competency_indicator`),
  KEY `fk_PM_Competency_Indicator_Performance1_idx` (`performanceId`),
  CONSTRAINT `fk_PM_Competency_ENUM_PM_Competency1` FOREIGN KEY (`competency_indicator`) REFERENCES `ENUM_Competency_Indicator` (`competency_indicator`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Competency_Indicator_Performance1` FOREIGN KEY (`performanceId`) REFERENCES `Performance` (`performanceId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Participant_Log` (
  `participant_logId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `participantId` BIGINT UNSIGNED NOT NULL,
  `timestamp` DATETIME NOT NULL,
  `message` LONGTEXT NULL,
  PRIMARY KEY (`participant_logId`),
  KEY `fk_Participant_Check_In_Proceeding_Participant1_idx` (`participantId`),
  CONSTRAINT `fk_Participant_Check_In_Proceeding_Participant1` FOREIGN KEY (`participantId`) REFERENCES `Proceeding_Participant` (`participantId`) ON DELETE NO ACTION ON UPDATE NO ACTION
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Use to record participant comments/messages and proceedings check-ins. Null or blank message means the log is only a proceeding check-in.';

CREATE TABLE `Payroll_Item` (
  `payroll_itemId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `payeeId` BIGINT UNSIGNED NOT NULL,
  `component_versionId` INT UNSIGNED NOT NULL,
  `component_type_snapshot` VARCHAR(20) NOT NULL COMMENT 'Should be a value from ENUM_Payroll_Component_Type.name',
  `deduction_codeId` INT UNSIGNED NULL COMMENT 'NULL for earnings',
  `fixed_amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Fixed default value defined in tables, policies, or legal bases; leave as zero (0) if computed from other amounts',
  `quantity` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 1 COMMENT 'May specify number of hours, months, year, etc. Default is 1',
  `rate` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 1 COMMENT 'Default is 100% of base amount',
  `base_amount` DECIMAL(18,4) UNSIGNED NOT NULL,
  `amount` DECIMAL(18,4) UNSIGNED NOT NULL,
  `taxable_amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0,
  `source_type` VARCHAR(20) NOT NULL COMMENT 'Identify source of item; mnemonic aid only',
  `sourceId` BIGINT UNSIGNED NULL COMMENT 'Identify source of item; mnemonic aid only',
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`payroll_itemId`),
  KEY `fk_Payroll_Item_Payroll_Payee1_idx` (`payeeId`),
  KEY `fk_Payroll_Item_Payroll_Component_Version1_idx` (`component_versionId`),
  KEY `fk_Payroll_Item_Deduction_Code1_idx` (`deduction_codeId`),
  CONSTRAINT `fk_Payroll_Item_Payroll_Payee1` FOREIGN KEY (`payeeId`) REFERENCES `Payroll_Payee` (`payeeId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Item_Payroll_Component_Version1` FOREIGN KEY (`component_versionId`) REFERENCES `Payroll_Component_Version` (`component_versionId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Payroll_Item_Deduction_Code1` FOREIGN KEY (`deduction_codeId`) REFERENCES `Deduction_Code` (`deduction_codeId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Payroll items may be prepared even before a payroll is generated or prepared. Prepared items may be added to a payroll anytime.';

CREATE TABLE `Performance_History` (
  `performance_historyId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `performanceId` BIGINT UNSIGNED NOT NULL,
  `pm_action` TINYINT UNSIGNED NOT NULL,
  `processed_by` VARCHAR(50) NOT NULL COMMENT 'Who performed action',
  `pm_role` TINYINT UNSIGNED NOT NULL COMMENT 'Role of processor',
  `processed_on` DATETIME NOT NULL,
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`performance_historyId`),
  KEY `fk_Performance_History_Performance1_idx` (`performanceId`),
  KEY `fk_Performance_History_ENUM_PM_Action1_idx` (`pm_action`),
  KEY `fk_Performance_History_Employee1_idx` (`processed_by`),
  KEY `fk_Performance_History_ENUM_PM_Role1_idx` (`pm_role`),
  CONSTRAINT `fk_Performance_History_Performance1` FOREIGN KEY (`performanceId`) REFERENCES `Performance` (`performanceId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Performance_History_ENUM_PM_Action1` FOREIGN KEY (`pm_action`) REFERENCES `ENUM_PM_Action` (`pm_action`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Performance_History_Employee1` FOREIGN KEY (`processed_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Performance_History_ENUM_PM_Role1` FOREIGN KEY (`pm_role`) REFERENCES `ENUM_PM_Role` (`pm_role`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Performance_Objective` (
  `performance_objectiveId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `dutyId` BIGINT UNSIGNED NOT NULL,
  `objective` VARCHAR(1000) NOT NULL COMMENT 'By default, an objective in performance managementt shall be a restatement of the duty using the past tense. This may be modified when necessary. Multiple objectives may be added ',
  `performanceId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`performance_objectiveId`),
  KEY `fk_PM_Objective_Duty1_idx` (`dutyId`),
  KEY `fk_PM_Objective_Performance1_idx` (`performanceId`),
  CONSTRAINT `fk_PM_Objective_Duty1` FOREIGN KEY (`dutyId`) REFERENCES `Duty` (`dutyId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Objective_Performance1` FOREIGN KEY (`performanceId`) REFERENCES `Performance` (`performanceId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Generated from duties and responsibilities';

CREATE TABLE `Training` (
  `trainingId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `training_title` VARCHAR(300) NOT NULL,
  `training_providerId` BIGINT UNSIGNED NULL COMMENT 'orgId; conductor or sponsor of training',
  `training_type` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `start_date` DATE NULL,
  `end_date` DATE NULL,
  `duration` DECIMAL(18,4) UNSIGNED NULL COMMENT 'API should compute duration if start_date and end_date are provided using an 8 hours of training per day standard. It is recommended to always supply this data using the actual traiining certification.',
  `time_unit` TINYINT UNSIGNED NULL COMMENT 'Always encode with duration. Prefer hours, whenever possible',
  `cpd_units_earned` DECIMAL(18,4) UNSIGNED NULL,
  `remarks` LONGTEXT NULL,
  `personId` BIGINT UNSIGNED NOT NULL,
  `ld_programId` BIGINT UNSIGNED NULL COMMENT 'Used if Training is a Learning and Development initiative sponsored or managed under the office.',
  PRIMARY KEY (`trainingId`),
  KEY `fk_Training_ENUM_Time_Unit1_idx` (`time_unit`),
  KEY `fk_Training_Person1_idx` (`personId`),
  KEY `fk_Training_ENUM_Training_Type1_idx` (`training_type`),
  KEY `fk_Training_LD_Program1_idx` (`ld_programId`),
  KEY `fk_Training_Organization1_idx` (`training_providerId`),
  CONSTRAINT `fk_Training_ENUM_Time_Unit1` FOREIGN KEY (`time_unit`) REFERENCES `ENUM_Time_Unit` (`time_unit`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Training_Person1` FOREIGN KEY (`personId`) REFERENCES `Person` (`personId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Training_ENUM_Training_Type1` FOREIGN KEY (`training_type`) REFERENCES `ENUM_Training_Type` (`training_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Training_LD_Program1` FOREIGN KEY (`ld_programId`) REFERENCES `LD_Program` (`ld_programId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Training_Organization1` FOREIGN KEY (`training_providerId`) REFERENCES `Organization` (`orgId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Vacancy_Publication` (
  `publicationId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `vacancyId` BIGINT UNSIGNED NOT NULL,
  `publication_date` DATE NOT NULL COMMENT 'Include publication date in case timestamp date and effective date of the publication do not coincide',
  `recorded_by` VARCHAR(50) NOT NULL,
  `recorded_on` DATETIME NOT NULL,
  `republication` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'TRUE for republication',
  PRIMARY KEY (`publicationId`),
  KEY `fk_Vacancy_Publication_Vacancy1_idx` (`vacancyId`),
  KEY `fk_Vacancy_Publication_Employee1_idx` (`recorded_by`),
  CONSTRAINT `fk_Vacancy_Publication_Vacancy1` FOREIGN KEY (`vacancyId`) REFERENCES `Vacancy` (`vacancyId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Vacancy_Publication_Employee1` FOREIGN KEY (`recorded_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Applicant_Checklist` (
  `applicant_checklistId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `rsp_checklistId` INT UNSIGNED NOT NULL,
  `application_code` VARCHAR(50) NOT NULL,
  `reviewed_by` VARCHAR(50) NULL COMMENT 'Employee no.; preferably of the HRMO; review is done on or before the submission of pertinent documents for application',
  `reviewed_on` DATETIME NULL,
  `attested` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Applicant attests to the authenticity and veracity of documents submitted',
  `consented` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Applicant grants consent to collect and process personal information.',
  `date_sworn` DATETIME NULL,
  PRIMARY KEY (`applicant_checklistId`),
  KEY `fk_Applicant_Checklist_RSP_Checklist1_idx` (`rsp_checklistId`),
  KEY `fk_Applicant_Checklist_Job_Application1_idx` (`application_code`),
  UNIQUE KEY `uq_Applicant_Checklist1` (`rsp_checklistId`, `application_code`),
  CONSTRAINT `fk_Applicant_Checklist_RSP_Checklist1` FOREIGN KEY (`rsp_checklistId`) REFERENCES `RSP_Checklist` (`rsp_checklistId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Applicant_Checklist_Job_Application1` FOREIGN KEY (`application_code`) REFERENCES `Job_Application` (`application_code`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Applicant_Evaluation` (
  `evaluationId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `application_code` VARCHAR(50) NOT NULL,
  `initial` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `ierId` BIGINT UNSIGNED NULL COMMENT 'ierId and carId cannot both be set',
  `carId` BIGINT UNSIGNED NULL COMMENT 'ierId and carId cannot both be set',
  PRIMARY KEY (`evaluationId`),
  KEY `fk_Application_Evaluation_Job_Application1_idx` (`application_code`),
  KEY `fk_Application_Evaluation_IER1_idx` (`ierId`),
  KEY `fk_Applicant_Evaluation_CAR1_idx` (`carId`),
  CONSTRAINT `fk_Application_Evaluation_Job_Application1` FOREIGN KEY (`application_code`) REFERENCES `Job_Application` (`application_code`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Application_Evaluation_IER1` FOREIGN KEY (`ierId`) REFERENCES `IER` (`ierId`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_Applicant_Evaluation_CAR1` FOREIGN KEY (`carId`) REFERENCES `CAR` (`carId`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='An applicant evaluation will be generated starting initial evaluation. For successive versions of IER and CAR, applicant evaluations shall also be duplicated before modification.';

CREATE TABLE `IER_Qualification_Snapshot` (
  `ier_snapshotId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ierId` BIGINT UNSIGNED NOT NULL,
  `applicant_code` VARCHAR(50) NOT NULL,
  `qs_type` TINYINT UNSIGNED NOT NULL COMMENT 'Cannot be zero',
  `qs_text` VARCHAR(1000) NOT NULL COMMENT 'Snapshot of QS; Automatically generated from data in the appropriate QS table.',
  `qualified` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `updated_by` VARCHAR(50) NOT NULL,
  `updated_at` DATETIME NOT NULL,
  PRIMARY KEY (`ier_snapshotId`),
  KEY `fk_IER_QS_Snapshot_IER1_idx` (`ierId`),
  KEY `fk_IER_QS_Snapshot_ENUM_QS_Type1_idx` (`qs_type`),
  KEY `fk_IER_QS_Snapshot_Job_Application1_idx` (`applicant_code`),
  KEY `fk_IER_Qualification_Snapshot_Employee1_idx` (`updated_by`),
  CONSTRAINT `fk_IER_QS_Snapshot_IER1` FOREIGN KEY (`ierId`) REFERENCES `IER` (`ierId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_IER_QS_Snapshot_ENUM_QS_Type1` FOREIGN KEY (`qs_type`) REFERENCES `ENUM_QS_Type` (`qs_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_IER_QS_Snapshot_Job_Application1` FOREIGN KEY (`applicant_code`) REFERENCES `Job_Application` (`application_code`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_IER_Qualification_Snapshot_Employee1` FOREIGN KEY (`updated_by`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Snapshots will be recreated everytime a credential is modified. However, they become permanent once the IER is finalized.';

CREATE TABLE `Loyalty_Incentive_Recipient` (
  `loyalty_incentive_recipientId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `year` INT UNSIGNED NOT NULL,
  `payroll_itemId` BIGINT UNSIGNED NULL COMMENT 'Specify if a payroll item has already been generated for this incentive; set to NULL if payroll item is deleted',
  PRIMARY KEY (`loyalty_incentive_recipientId`),
  KEY `fk_Loyalty_Incentive_Recipient_Employee1_idx` (`empno`),
  KEY `fk_Loyalty_Incentive_Recipient_Payroll_Item1_idx` (`payroll_itemId`),
  CONSTRAINT `fk_Loyalty_Incentive_Recipient_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Loyalty_Incentive_Recipient_Payroll_Item1` FOREIGN KEY (`payroll_itemId`) REFERENCES `Payroll_Item` (`payroll_itemId`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Generated for monitoring. Payroll automatically computes compensation based on actual data. ';

CREATE TABLE `PM_Development_Need` (
  `development_needId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `performance_objectiveId` BIGINT UNSIGNED NOT NULL,
  `description_of_needs` VARCHAR(255) NOT NULL COMMENT 'May summarize the need into a few words; useful when the performance objective to be addressed in the need is too long or is too broad.',
  PRIMARY KEY (`development_needId`),
  KEY `fk_PM_Development_Need_Performance_Objective1_idx` (`performance_objectiveId`),
  CONSTRAINT `fk_PM_Development_Need_Performance_Objective1` FOREIGN KEY (`performance_objectiveId`) REFERENCES `Performance_Objective` (`performance_objectiveId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Payroll_Calculation_Audit` (
  `auditId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `payroll_itemId` BIGINT UNSIGNED NOT NULL,
  `formula_expression` LONGTEXT NULL,
  `input_snapshot` JSON NULL,
  `result_amount` DECIMAL(18,4) NOT NULL,
  PRIMARY KEY (`auditId`),
  KEY `fk_Payroll_Calculation_Audit_Payroll_Item1_idx` (`payroll_itemId`),
  CONSTRAINT `fk_Payroll_Calculation_Audit_Payroll_Item1` FOREIGN KEY (`payroll_itemId`) REFERENCES `Payroll_Item` (`payroll_itemId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Performance_Indicator` (
  `performance_indicatorId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `performance_objectiveId` BIGINT UNSIGNED NOT NULL,
  `pm_indicator_type` TINYINT UNSIGNED NOT NULL COMMENT 'The absence of indicators for an indicator type shall mean a blank for that indicator type.',
  `indicator` VARCHAR(1000) NOT NULL COMMENT 'A clear statement of conditions that need to be met for this indicator.',
  `assigned_score` TINYINT UNSIGNED NULL COMMENT 'An assigned score from 1 to 5.',
  `achieved` TINYINT UNSIGNED NULL DEFAULT 0 COMMENT 'Mark as TRUE if achieved. Only one indicator of an indicator type (the highest achieved indicator) may be marked as achieved for scoring purposes.',
  PRIMARY KEY (`performance_indicatorId`),
  KEY `fk_PM_Indicator_ENUM_PM_Indicator_Type1_idx` (`pm_indicator_type`),
  KEY `fk_PM_Indicator_PM_Objective1_idx` (`performance_objectiveId`),
  CONSTRAINT `fk_PM_Indicator_ENUM_PM_Indicator_Type1` FOREIGN KEY (`pm_indicator_type`) REFERENCES `ENUM_PM_Indicator_Type` (`pm_indicator_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_PM_Indicator_PM_Objective1` FOREIGN KEY (`performance_objectiveId`) REFERENCES `Performance_Objective` (`performance_objectiveId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Remittance_Detail` (
  `remittance_detailId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `payroll_itemId` BIGINT UNSIGNED NOT NULL,
  `remittanceId` BIGINT UNSIGNED NOT NULL,
  `empno` VARCHAR(50) NOT NULL,
  `deduction_codeId` INT UNSIGNED NOT NULL,
  `account_number` VARCHAR(50) NOT NULL COMMENT 'Use the same account number as specified in the billing detail',
  `amount` DECIMAL(18,4) UNSIGNED NOT NULL,
  PRIMARY KEY (`remittance_detailId`),
  KEY `fk_Remittance_Detail_Remittance1_idx` (`remittanceId`),
  KEY `fk_Remittance_Detail_Payroll_Item1_idx` (`payroll_itemId`),
  KEY `fk_Remittance_Detail_Employee1_idx` (`empno`),
  KEY `fk_Remittance_Detail_Deduction_Code1_idx` (`deduction_codeId`),
  CONSTRAINT `fk_Remittance_Detail_Remittance1` FOREIGN KEY (`remittanceId`) REFERENCES `Remittance` (`remittanceId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Remittance_Detail_Payroll_Item1` FOREIGN KEY (`payroll_itemId`) REFERENCES `Payroll_Item` (`payroll_itemId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Remittance_Detail_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Remittance_Detail_Deduction_Code1` FOREIGN KEY (`deduction_codeId`) REFERENCES `Deduction_Code` (`deduction_codeId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Step_Increment_Recipient` (
  `step_increment_recipientId` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `empno` VARCHAR(50) NOT NULL,
  `year` INT UNSIGNED NOT NULL,
  `step_increment_reason` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'If TRUE, the step increment is given in recognition of ',
  `payroll_itemId` BIGINT UNSIGNED NULL COMMENT 'Specify if a payroll item has already been generated for this incentive; set to NULL if payroll item is deleted',
  PRIMARY KEY (`step_increment_recipientId`),
  KEY `fk_Step_Increment_Recipient_ENUM_Step_Increment_Reason1_idx` (`step_increment_reason`),
  KEY `fk_Step_Increment_Recipient_Employee1_idx` (`empno`),
  KEY `fk_Step_Increment_Recipient_Payroll_Item1_idx` (`payroll_itemId`),
  CONSTRAINT `fk_Step_Increment_Recipient_ENUM_Step_Increment_Reason1` FOREIGN KEY (`step_increment_reason`) REFERENCES `ENUM_Step_Increment_Reason` (`step_increment_reason`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Step_Increment_Recipient_Employee1` FOREIGN KEY (`empno`) REFERENCES `Employee` (`empno`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Step_Increment_Recipient_Payroll_Item1` FOREIGN KEY (`payroll_itemId`) REFERENCES `Payroll_Item` (`payroll_itemId`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Generated for monitoring. Payroll automatically computes compensation based on actual data.';

CREATE TABLE `Applicant_Checklist_Item` (
  `applicant_checklist_itemId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `applicant_checklistId` INT UNSIGNED NOT NULL,
  `rsp_checklist_itemId` INT UNSIGNED NOT NULL,
  `submitted` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `reviewed` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `resourceId` BIGINT UNSIGNED NULL COMMENT 'Attached if document is uploaded in system',
  `remarks` LONGTEXT NULL,
  PRIMARY KEY (`applicant_checklist_itemId`),
  KEY `fk_Applicant_Checklist_Items_Applicant_Checklist1_idx` (`applicant_checklistId`),
  KEY `fk_Applicant_Checklist_Items_RSP_Checklist_Items1_idx` (`rsp_checklist_itemId`),
  KEY `fk_Applicant_Checklist_Items_Resource1_idx` (`resourceId`),
  UNIQUE KEY `uq_Applicant_Checklist_Items1` (`applicant_checklistId`, `rsp_checklist_itemId`),
  CONSTRAINT `fk_Applicant_Checklist_Items_Applicant_Checklist1` FOREIGN KEY (`applicant_checklistId`) REFERENCES `Applicant_Checklist` (`applicant_checklistId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Applicant_Checklist_Items_RSP_Checklist_Items1` FOREIGN KEY (`rsp_checklist_itemId`) REFERENCES `RSP_Checklist_Item` (`rsp_checklist_itemId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Applicant_Checklist_Items_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Applicant_Evaluation_History` (
  `app_eval_histId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `evaluationId` BIGINT UNSIGNED NOT NULL,
  `memberId` BIGINT UNSIGNED NOT NULL COMMENT 'RSP team member who viewed or modified the record',
  `update` TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT 'FALSE: Viewed evaluation record
TRUE: Edited/saved evaluation record',
  `timestamp` DATETIME NOT NULL,
  PRIMARY KEY (`app_eval_histId`),
  KEY `fk_Application_Evaluation_History_Application_Evaluation1_idx` (`evaluationId`),
  KEY `fk_Applicant_Evaluation_History_Team_Member1_idx` (`memberId`),
  CONSTRAINT `fk_Application_Evaluation_History_Application_Evaluation1` FOREIGN KEY (`evaluationId`) REFERENCES `Applicant_Evaluation` (`evaluationId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Applicant_Evaluation_History_Team_Member1` FOREIGN KEY (`memberId`) REFERENCES `Team_Member` (`memberId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Applicant_Score` (
  `scoreId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `evaluationId` BIGINT UNSIGNED NOT NULL,
  `criterionId` BIGINT UNSIGNED NOT NULL,
  `raw_score` DECIMAL(18,4) NULL,
  `max` DECIMAL(18,4) NULL COMMENT 'Ignores max in criterion of this is defined',
  `final_score` DECIMAL(18,4) NULL COMMENT 'Required for finalized CAR',
  PRIMARY KEY (`scoreId`),
  KEY `fk_Applicant_Score_Application_Evaluation1_idx` (`evaluationId`),
  KEY `fk_Applicant_Score_RSP_Criterion1_idx` (`criterionId`),
  CONSTRAINT `fk_Applicant_Score_Application_Evaluation1` FOREIGN KEY (`evaluationId`) REFERENCES `Applicant_Evaluation` (`evaluationId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Applicant_Score_RSP_Criterion1` FOREIGN KEY (`criterionId`) REFERENCES `Criterion` (`criterionId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `LD_Need` (
  `needId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `need_summaryId` BIGINT UNSIGNED NOT NULL,
  `development_needId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`needId`),
  KEY `fk_LD_Need_LD_Need_Summary1_idx` (`need_summaryId`),
  KEY `fk_LD_Need_PM_Development_Need1_idx` (`development_needId`),
  UNIQUE KEY `uq_LD_Need_Unique1` (`need_summaryId`, `development_needId`),
  CONSTRAINT `fk_LD_Need_LD_Need_Summary1` FOREIGN KEY (`need_summaryId`) REFERENCES `LD_Needs_Summary` (`needs_summaryId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_LD_Need_PM_Development_Need1` FOREIGN KEY (`development_needId`) REFERENCES `PM_Development_Need` (`development_needId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `PM_Action_Plan` (
  `action_planId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `development_needId` BIGINT UNSIGNED NOT NULL,
  `learning_objective` VARCHAR(1000) NOT NULL,
  `intervention` VARCHAR(1000) NOT NULL,
  `timeline` VARCHAR(100) NOT NULL,
  `resources_needed` VARCHAR(1000) NOT NULL,
  PRIMARY KEY (`action_planId`),
  KEY `fk_PM_Action_Plan_PM_Development_Need1_idx` (`development_needId`),
  CONSTRAINT `fk_PM_Action_Plan_PM_Development_Need1` FOREIGN KEY (`development_needId`) REFERENCES `PM_Development_Need` (`development_needId`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `RSP_Classroom_Observation` (
  `rsp_coId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `application_code` VARCHAR(50) NOT NULL,
  `evaluationId` BIGINT UNSIGNED NOT NULL,
  `classroom_observationId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`rsp_coId`),
  KEY `fk_PM_Classroom_Observation_Classroom_Observation1_idx` (`classroom_observationId`),
  KEY `fk_RSP_Classroom_Observation_Applicant_Evaluation1_idx` (`evaluationId`),
  UNIQUE KEY `uq_RSP_Classroom_Observation1` (`evaluationId`, `classroom_observationId`),
  KEY `fk_RSP_Classroom_Observation_Job_Application1_idx` (`application_code`),
  CONSTRAINT `fk_PM_Classroom_Observation_Classroom_Observation10` FOREIGN KEY (`classroom_observationId`) REFERENCES `Classroom_Observation` (`classroom_observationId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_RSP_Classroom_Observation_Applicant_Evaluation1` FOREIGN KEY (`evaluationId`) REFERENCES `Applicant_Evaluation` (`evaluationId`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_RSP_Classroom_Observation_Job_Application1` FOREIGN KEY (`application_code`) REFERENCES `Job_Application` (`application_code`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Relevant_Competency` (
  `relevant_educationId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `application_code` VARCHAR(50) NOT NULL,
  `competency_description` LONGTEXT NOT NULL COMMENT 'Describe competency of applicant based on presented documents',
  `qsId` BIGINT UNSIGNED NOT NULL,
  `evaluationId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`relevant_educationId`),
  KEY `fk_Relevant_Competency_Job_Application1_idx` (`application_code`),
  KEY `fk_Relevant_Competency_Position_QS1_idx` (`qsId`),
  KEY `fk_Relevant_Competency_Application_Evaluation1_idx` (`evaluationId`),
  CONSTRAINT `fk_Relevant_Competency_Job_Application1` FOREIGN KEY (`application_code`) REFERENCES `Job_Application` (`application_code`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Competency_Position_QS1` FOREIGN KEY (`qsId`) REFERENCES `Position_QS` (`qsId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Competency_Application_Evaluation1` FOREIGN KEY (`evaluationId`) REFERENCES `Applicant_Evaluation` (`evaluationId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Relevant_Education` (
  `relevant_educationId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `application_code` VARCHAR(50) NOT NULL,
  `educId` BIGINT UNSIGNED NOT NULL,
  `qsId` BIGINT UNSIGNED NOT NULL,
  `evaluationId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`relevant_educationId`),
  KEY `fk_Relevant_Education_Job_Application1_idx` (`application_code`),
  KEY `fk_Relevant_Education_Education1_idx` (`educId`),
  KEY `fk_Relevant_Education_Position_QS1_idx` (`qsId`),
  KEY `fk_Relevant_Education_Application_Evaluation1_idx` (`evaluationId`),
  UNIQUE KEY `uq_Relevant_Education1` (`application_code`, `educId`),
  CONSTRAINT `fk_Relevant_Education_Job_Application1` FOREIGN KEY (`application_code`) REFERENCES `Job_Application` (`application_code`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Education_Education1` FOREIGN KEY (`educId`) REFERENCES `Education` (`educId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Education_Position_QS1` FOREIGN KEY (`qsId`) REFERENCES `Position_QS` (`qsId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Education_Application_Evaluation1` FOREIGN KEY (`evaluationId`) REFERENCES `Applicant_Evaluation` (`evaluationId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Relevant_Eligibility` (
  `relevant_eligibilityId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `application_code` VARCHAR(50) NOT NULL,
  `eligibilityId` BIGINT UNSIGNED NOT NULL,
  `qsId` BIGINT UNSIGNED NOT NULL,
  `evaluationId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`relevant_eligibilityId`),
  KEY `fk_Relevant_Eligibility_Job_Application1_idx` (`application_code`),
  KEY `fk_Relevant_Eligibility_Eligibility1_idx` (`eligibilityId`),
  KEY `fk_Relevant_Eligibility_Position_QS1_idx` (`qsId`),
  KEY `fk_Relevant_Eligibility_Application_Evaluation1_idx` (`evaluationId`),
  UNIQUE KEY `uq_Relevant_Eligibility1` (`application_code`, `eligibilityId`),
  CONSTRAINT `fk_Relevant_Eligibility_Job_Application1` FOREIGN KEY (`application_code`) REFERENCES `Job_Application` (`application_code`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Eligibility_Eligibility1` FOREIGN KEY (`eligibilityId`) REFERENCES `Eligibility` (`eligibilityId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Eligibility_Position_QS1` FOREIGN KEY (`qsId`) REFERENCES `Position_QS` (`qsId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Eligibility_Application_Evaluation1` FOREIGN KEY (`evaluationId`) REFERENCES `Applicant_Evaluation` (`evaluationId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Relevant_Training` (
  `relevant_trainingId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `application_code` VARCHAR(50) NOT NULL,
  `trainingId` BIGINT UNSIGNED NOT NULL,
  `qsId` BIGINT UNSIGNED NOT NULL,
  `evaluationId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`relevant_trainingId`),
  KEY `fk_Relevant_Training_Job_Application1_idx` (`application_code`),
  KEY `fk_Relevant_Training_Training1_idx` (`trainingId`),
  KEY `fk_Relevant_Training_Position_QS1_idx` (`qsId`),
  KEY `fk_Relevant_Training_Application_Evaluation1_idx` (`evaluationId`),
  UNIQUE KEY `uq_Relevant_Training1` (`application_code`, `trainingId`),
  CONSTRAINT `fk_Relevant_Training_Job_Application1` FOREIGN KEY (`application_code`) REFERENCES `Job_Application` (`application_code`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Training_Training1` FOREIGN KEY (`trainingId`) REFERENCES `Training` (`trainingId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Training_Position_QS1` FOREIGN KEY (`qsId`) REFERENCES `Position_QS` (`qsId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Training_Application_Evaluation1` FOREIGN KEY (`evaluationId`) REFERENCES `Applicant_Evaluation` (`evaluationId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

CREATE TABLE `Relevant_Work` (
  `relevant_workId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `application_code` VARCHAR(50) NOT NULL,
  `work_expId` BIGINT UNSIGNED NOT NULL,
  `qsId` BIGINT UNSIGNED NOT NULL,
  `evaluationId` BIGINT UNSIGNED NOT NULL,
  PRIMARY KEY (`relevant_workId`),
  KEY `fk_Relevant_Work_Job_Application1_idx` (`application_code`),
  KEY `fk_Relevant_Work_Work_Experience1_idx` (`work_expId`),
  KEY `fk_Relevant_Work_Position_QS1_idx` (`qsId`),
  KEY `fk_Relevant_Work_Application_Evaluation1_idx` (`evaluationId`),
  UNIQUE KEY `uq_Relevant_Work1` (`application_code`, `work_expId`),
  CONSTRAINT `fk_Relevant_Work_Job_Application1` FOREIGN KEY (`application_code`) REFERENCES `Job_Application` (`application_code`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Work_Work_Experience1` FOREIGN KEY (`work_expId`) REFERENCES `Work_Experience` (`work_expId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Work_Position_QS1` FOREIGN KEY (`qsId`) REFERENCES `Position_QS` (`qsId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Relevant_Work_Application_Evaluation1` FOREIGN KEY (`evaluationId`) REFERENCES `Applicant_Evaluation` (`evaluationId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

-- ---- seed rows (Workbench Inserts tab; model-canonical) ----
-- Idempotent (ON DUPLICATE KEY UPDATE). Give seed rows explicit
-- stable ids (esp. Role/Right) so reloads converge; blank AI-PK
-- cells are omitted (auto-assign).
INSERT INTO `ENUM_Amount_Strategy` (`amount_strategy`, `name`, `description`) VALUES (0, 'Fixed', 'Fixed amount.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Amount_Strategy` (`amount_strategy`, `name`, `description`) VALUES (1, 'Rate', 'Rate-based amount.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Amount_Strategy` (`amount_strategy`, `name`, `description`) VALUES (2, 'Formula', 'Formula-based amount.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Amount_Strategy` (`amount_strategy`, `name`, `description`) VALUES (3, 'Table', 'Table-based amount.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Amount_Strategy` (`amount_strategy`, `name`, `description`) VALUES (4, 'Manual', 'Manually specified amount.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Amount_Strategy` (`amount_strategy`, `name`, `description`) VALUES (5, 'Ceiling', 'Ceiling-capped amount.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Source` (`source`, `name`, `description`) VALUES (1, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Source` (`source`, `name`, `description`) VALUES (2, 'Biometric', 'Automatically recorded via biometrics') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Source` (`source`, `name`, `description`) VALUES (3, 'Manual Upload', 'Manually uploaded attendance data') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Source` (`source`, `name`, `description`) VALUES (4, 'Self-Reported', 'Self-reported attendance') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Source` (`source`, `name`, `description`) VALUES (5, 'System Computed', 'System-computed attendance') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Status` (`status`, `name`, `description`) VALUES (1, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Status` (`status`, `name`, `description`) VALUES (2, 'Present', 'Employee clocks in on time or within grace period') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Status` (`status`, `name`, `description`) VALUES (3, 'Absent', 'No time in/out recorded, no coverage') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Status` (`status`, `name`, `description`) VALUES (4, 'Late', 'Clocks in after official time or grace period') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Status` (`status`, `name`, `description`) VALUES (5, 'Undertime', 'Clocks out too early') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Status` (`status`, `name`, `description`) VALUES (6, 'Half Day', 'Worked approximately minimum 4 hours') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Status` (`status`, `name`, `description`) VALUES (7, 'Excused', 'Excused by HRMO or top management') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Status` (`status`, `name`, `description`) VALUES (8, 'On Leave', 'Approved leave form') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Status` (`status`, `name`, `description`) VALUES (9, 'On Travel', 'Travel order or travel authority') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Attendance_Status` (`status`, `name`, `description`) VALUES (10, 'On Remote Work', 'Official issuance for remote work') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Auth_Provider` (`provider`, `name`, `description`, `code`) VALUES (0, 'Unknown', 'Unknown authentication provider.', 'UNKNOWN') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Auth_Provider` (`provider`, `name`, `description`, `code`) VALUES (1, 'Local', 'Username/email and password authentication.', 'LOCAL') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Auth_Provider` (`provider`, `name`, `description`, `code`) VALUES (2, 'Google-DepEd', 'Authentication using a DepEd-managed Google account.', 'GOOGLE_DEPED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Auth_Provider` (`provider`, `name`, `description`, `code`) VALUES (3, 'Microsoft 365-DepEd', 'Authentication using a DepEd-managed Microsoft 365 account.', 'MICROSOFT365_DEPED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Base_Amount_Source` (`base_amount_source`, `name`, `description`) VALUES (0, 'Specified amount', 'Fixed amount specified directly.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Base_Amount_Source` (`base_amount_source`, `name`, `description`) VALUES (1, 'Salary/Wage', 'Basic pay only') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Base_Amount_Source` (`base_amount_source`, `name`, `description`) VALUES (2, 'Gross pay', 'Basic plus allowances plus incentives') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Base_Amount_Source` (`base_amount_source`, `name`, `description`) VALUES (3, 'Taxable Income', 'Basic plus taxable allowances and incentives with no tax threshold') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Base_Amount_Source` (`base_amount_source`, `name`, `description`) VALUES (4, 'Net pay (pre-tax)', 'Taxable income minus pre-tax deductions') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Base_Amount_Source` (`base_amount_source`, `name`, `description`) VALUES (5, 'Net pay', 'Net pay after all deductions') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Base_Amount_Source` (`base_amount_source`, `name`, `description`) VALUES (6, 'Annual Salary/Wage', 'Annual salary/wage amount.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Billing_Status` (`billing_status`, `name`, `description`) VALUES (0, 'Imported', 'Billing uploaded into HRIS') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Billing_Status` (`billing_status`, `name`, `description`) VALUES (1, 'Processed', 'Billing has generated payroll items') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Billing_Status` (`billing_status`, `name`, `description`) VALUES (2, 'Cancelled', 'Billing invalidated') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Blood_Type` (`blood_type`, `name`, `description`) VALUES (0, 'Unknown/Not specified', 'Unknown or not specified.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Blood_Type` (`blood_type`, `name`, `description`) VALUES (1, 'A+', 'Type A, Rh positive.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Blood_Type` (`blood_type`, `name`, `description`) VALUES (2, 'B+', 'Type B, Rh positive.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Blood_Type` (`blood_type`, `name`, `description`) VALUES (3, 'AB+', 'Type AB, Rh positive.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Blood_Type` (`blood_type`, `name`, `description`) VALUES (4, 'O+', 'Type O, Rh positive.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Blood_Type` (`blood_type`, `name`, `description`) VALUES (5, 'A-', 'Type A, Rh negative.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Blood_Type` (`blood_type`, `name`, `description`) VALUES (6, 'B-', 'Type B, Rh negative.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Blood_Type` (`blood_type`, `name`, `description`) VALUES (7, 'AB-', 'Type AB, Rh negative.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Blood_Type` (`blood_type`, `name`, `description`) VALUES (8, 'O-', 'Type O, Rh negative.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (0, 'Other', 'Other case category.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (1, 'Attendance', 'Attendance-related cases.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (2, 'Conduct', 'Conduct-related cases.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (3, 'Payroll', 'Payroll-related cases.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (4, 'Benefits', 'Benefits-related cases.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (5, 'Leave', 'Leave-related cases.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (6, 'Promotion', 'Promotion-related cases.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (7, 'Selection', 'Selection-related cases.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (8, 'Designation', 'Designation-related cases.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (9, 'Performance', 'Performance-related cases.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Category` (`case_category`, `name`, `description`) VALUES (10, 'Workplace Relations', 'Workplace relations cases.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Role` (`case_role`, `name`, `description`) VALUES (1, 'Subject', 'Subject of the case.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Role` (`case_role`, `name`, `description`) VALUES (2, 'Complainant', 'Filed the complaint.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Role` (`case_role`, `name`, `description`) VALUES (3, 'Respondent', 'Responds to the complaint.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Role` (`case_role`, `name`, `description`) VALUES (4, 'Grievant', 'Filed the grievance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Role` (`case_role`, `name`, `description`) VALUES (5, 'Appellant', 'Appealed a decision.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Role` (`case_role`, `name`, `description`) VALUES (6, 'Witness', 'Witness to the matter.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Role` (`case_role`, `name`, `description`) VALUES (7, 'Concerned Official', 'Official concerned in the case.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Role` (`case_role`, `name`, `description`) VALUES (8, 'Reporting Officer', 'Officer who reported the matter.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Status` (`case_status`, `name`, `description`) VALUES (1, 'Registered', 'Case registered.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Status` (`case_status`, `name`, `description`) VALUES (2, 'Active', 'Case active.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Status` (`case_status`, `name`, `description`) VALUES (3, 'On Hold', 'Case on hold.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Status` (`case_status`, `name`, `description`) VALUES (4, 'Resolved', 'Case resolved.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Status` (`case_status`, `name`, `description`) VALUES (5, 'Closed', 'Case closed.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Status` (`case_status`, `name`, `description`) VALUES (6, 'Archived', 'Case archived.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Type` (`case_type`, `name`, `description`) VALUES (1, 'Administrative', 'Administrative case.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Type` (`case_type`, `name`, `description`) VALUES (2, 'Grievance', 'Grievance case.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Type` (`case_type`, `name`, `description`) VALUES (3, 'Complaint', 'Complaint case.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Type` (`case_type`, `name`, `description`) VALUES (4, 'Appeal', 'Appeal case.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Case_Type` (`case_type`, `name`, `description`) VALUES (5, 'Other', 'Other case type.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Civil_Status` (`civil_status`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Civil_Status` (`civil_status`, `name`, `description`) VALUES (1, 'Single', 'Unmarried; includes parties of annulled marriages') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Civil_Status` (`civil_status`, `name`, `description`) VALUES (2, 'Married', 'With marriage certificate') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Civil_Status` (`civil_status`, `name`, `description`) VALUES (3, 'Divorced', 'Included to cover cases of divorce that happened outside Philippine jurisdiction') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Civil_Status` (`civil_status`, `name`, `description`) VALUES (4, 'Widow/Widower', 'Spouse is deceased.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Competency_Type` (`competency_type`, `name`, `description`) VALUES (0, 'Unknown', 'Unknown or not specified.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Competency_Type` (`competency_type`, `name`, `description`) VALUES (1, 'Core', 'Core competency.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Competency_Type` (`competency_type`, `name`, `description`) VALUES (2, 'Leadership', 'Leadership competency.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Competency_Type` (`competency_type`, `name`, `description`) VALUES (3, 'Technical/Functional', 'Technical/functional competency.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Criterion_Type` (`criterion_type`, `name`, `description`) VALUES (0, 'Raw', 'Raw score criterion.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Criterion_Type` (`criterion_type`, `name`, `description`) VALUES (1, 'Weighted', 'Weighted criterion.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Criterion_Type` (`criterion_type`, `name`, `description`) VALUES (2, 'Cumulative', 'Cumulative criterion.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Criterion_Type` (`criterion_type`, `name`, `description`) VALUES (3, 'Selection', 'Selection criterion.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Criterion_Type` (`criterion_type`, `name`, `description`) VALUES (4, 'Incremental', 'Incremental criterion.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Data_Type` (`data_type`, `name`, `code`, `description`) VALUES (0, 'Unknown', 'UNKNOWN', 'Unknown or not specified.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Data_Type` (`data_type`, `name`, `code`, `description`) VALUES (1, 'String', 'STRING', 'Text value.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Data_Type` (`data_type`, `name`, `code`, `description`) VALUES (2, 'Integer', 'INTEGER', 'Whole number value.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Data_Type` (`data_type`, `name`, `code`, `description`) VALUES (3, 'Decimal', 'DECIMAL', 'Decimal number value.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Data_Type` (`data_type`, `name`, `code`, `description`) VALUES (4, 'Boolean', 'BOOLEAN', 'True/false value.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Data_Type` (`data_type`, `name`, `code`, `description`) VALUES (5, 'Time', 'TIME', 'Time value.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Data_Type` (`data_type`, `name`, `code`, `description`) VALUES (6, 'Date', 'DATE', 'Date value.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Data_Type` (`data_type`, `name`, `code`, `description`) VALUES (7, 'DateTime', 'DATETIME', 'Date and time value.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Data_Type` (`data_type`, `name`, `code`, `description`) VALUES (8, 'JSON', 'JSON', 'JSON value.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Day_Type` (`day_type`, `name`, `description`) VALUES (1, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Day_Type` (`day_type`, `name`, `description`) VALUES (2, 'Regular Workday', 'Regular workday') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Day_Type` (`day_type`, `name`, `description`) VALUES (3, 'Rest Day', 'Rest day') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Day_Type` (`day_type`, `name`, `description`) VALUES (4, 'Special Non-Working Day', 'Special non-working day') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Day_Type` (`day_type`, `name`, `description`) VALUES (5, 'Regular Holiday', 'Regular holiday') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Day_Type` (`day_type`, `name`, `description`) VALUES (6, 'School Break', 'School break') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Deduction_Category` (`deduction_category`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Deduction_Category` (`deduction_category`, `name`, `description`) VALUES (1, 'Mandatory Contribution', 'Mandatory contribution deduction.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Deduction_Category` (`deduction_category`, `name`, `description`) VALUES (2, 'Voluntary Contribution', 'Voluntary contribution deduction.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Deduction_Category` (`deduction_category`, `name`, `description`) VALUES (3, 'Loan', 'Loan repayment deduction.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Deduction_Category` (`deduction_category`, `name`, `description`) VALUES (4, 'Insurance', 'Insurance premium deduction.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Deduction_Category` (`deduction_category`, `name`, `description`) VALUES (5, 'Cooperative', 'Cooperative deduction.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Deduction_Category` (`deduction_category`, `name`, `description`) VALUES (6, 'Savings', 'Savings deduction.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Deduction_Category` (`deduction_category`, `name`, `description`) VALUES (7, 'Adjustment', 'Deduction adjustment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Deduction_Category` (`deduction_category`, `name`, `description`) VALUES (8, 'Tax', 'Tax deduction.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Disability_Type` (`description`, `disability_type`, `name`) VALUES ('No declared disability', 0, 'No declared disability') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Disability_Type` (`description`, `disability_type`, `name`) VALUES ('Disability not specified by applicant.', 1, 'Disabled (not specified)') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Disability_Type` (`description`, `disability_type`, `name`) VALUES ('Includes recurring, long-term mental or behavioral issues such as bipolar disorder, schizophrenia, severe depression, or ADHD.', 2, 'Psychosocial Disability') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Disability_Type` (`description`, `disability_type`, `name`) VALUES ('Diseases resulting in lasting functional limitations, such as severe diabetes, chronic kidney disease, or cancer.', 3, 'Chronic Illness') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Disability_Type` (`description`, `disability_type`, `name`) VALUES ('Neurological conditions affecting processing, such as dyslexia or dysgraphia.', 4, 'Learning Disability') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Disability_Type` (`description`, `disability_type`, `name`) VALUES ('Severe, irreversible vision impairment or blindness that cannot be corrected with regular eyeglasses or surgery.', 5, 'Visual Disability') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Disability_Type` (`description`, `disability_type`, `name`) VALUES ('Musculoskeletal or physical impairments, including amputations, missing limbs, or dwarfism.', 6, 'Orthopedic/Physical Disability') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Disability_Type` (`description`, `disability_type`, `name`) VALUES ('Long-term intellectual or cognitive impairments such as autism or Down syndrome.', 7, 'Mental Disability') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Disability_Type` (`description`, `disability_type`, `name`) VALUES ('Deaf or severely hard of hearing.', 8, 'Hearing Disability') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Disability_Type` (`description`, `disability_type`, `name`) VALUES ('Conditions affecting the ability to articulate or understand language properly.', 9, 'Speech and Language Impairment') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Disbursement_Status` (`disbursement_status`, `name`, `description`) VALUES (0, 'Not specified', 'Default value') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Disbursement_Status` (`disbursement_status`, `name`, `description`) VALUES (1, 'Prepared', 'Disbursement record created but not yet released') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Disbursement_Status` (`disbursement_status`, `name`, `description`) VALUES (2, 'For Processing', 'Forwarded to Cash Officer, Treasury, Bank, or payment channel') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Disbursement_Status` (`disbursement_status`, `name`, `description`) VALUES (3, 'Partially Disbursed', 'Only part of the intended amount was settled') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Disbursement_Status` (`disbursement_status`, `name`, `description`) VALUES (4, 'Disbursed', 'Successfully settled/disbursed') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Disbursement_Status` (`disbursement_status`, `name`, `description`) VALUES (5, 'Failed', 'Processing failed') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Disbursement_Status` (`disbursement_status`, `name`, `description`) VALUES (6, 'Returned', 'Funds returned or settlement reversed by recipient institution') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Disbursement_Status` (`disbursement_status`, `name`, `description`) VALUES (7, 'Cancelled', 'Disbursement cancelled before settlement') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Default or unspecified action.', 0, 'Not Specified') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Request was submitted by the requester.', 1, 'Requested') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Request was received by the responsible office or personnel.', 2, 'Received') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Request was forwarded to another office, unit, or responsible person.', 3, 'Forwarded') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Requested document was prepared for approval or release.', 4, 'Prepared') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Request was approved by the authorized approver.', 5, 'Approved') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Requested document was released to the requester.', 6, 'Released') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Request was denied.', 7, 'Disapproved') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Request was returned for correction, completion, or additional requirements.', 8, 'Returned') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Request was canceled before completion.', 9, 'Canceled') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Processing was temporarily suspended.', 10, 'On Hold') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Action` (`description`, `document_request_action`, `name`) VALUES ('Processing resumed after resolution of the hold condition.', 11, 'Resumed') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Doc_Req_Status` (`document_request_status`, `name`, `description`) VALUES (0, 'Unknown', 'Unknown or not specified.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Doc_Req_Status` (`document_request_status`, `name`, `description`) VALUES (1, 'Pending', 'Request has been submitted and is awaiting initial processing.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Doc_Req_Status` (`document_request_status`, `name`, `description`) VALUES (2, 'Processing', 'Request is actively being reviewed, routed, approved, or prepared.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Doc_Req_Status` (`document_request_status`, `name`, `description`) VALUES (3, 'On Hold', 'Processing is temporarily suspended pending resolution of an issue, dependency, or external action.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Doc_Req_Status` (`document_request_status`, `name`, `description`) VALUES (4, 'Approved', 'Request has been approved for document issuance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Doc_Req_Status` (`document_request_status`, `name`, `description`) VALUES (5, 'Released', 'Requested document has been released to the requester.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Doc_Req_Status` (`document_request_status`, `name`, `description`) VALUES (6, 'Closed', 'Request has been completed and archived.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Doc_Req_Status` (`document_request_status`, `name`, `description`) VALUES (7, 'Canceled', 'Request has been withdrawn or canceled before completion.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Educ_Level` (`educ_level`, `name`, `description`) VALUES (0, 'None Required', 'No educational requirement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Educ_Level` (`educ_level`, `name`, `description`) VALUES (1, 'Can Read and Write', 'Can read and write.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Educ_Level` (`educ_level`, `name`, `description`) VALUES (2, 'Elementary Graduate', 'Elementary graduate.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Educ_Level` (`educ_level`, `name`, `description`) VALUES (3, 'Completed Junior High School (K to 12)', 'Completed junior high school (K to 12).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Educ_Level` (`educ_level`, `name`, `description`) VALUES (4, 'Senior High School Graduate (K to 12)/High School Graduate (Old Curriculum)', 'Senior high school graduate (K to 12) or high school graduate (old curriculum).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Educ_Level` (`educ_level`, `name`, `description`) VALUES (5, 'Completed 2 years in College', 'Completed two years in college.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Educ_Level` (`educ_level`, `name`, `description`) VALUES (6, 'Bachelor''s Degree', 'Bachelor''s degree holder.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Educ_Level` (`educ_level`, `name`, `description`) VALUES (7, 'Master''s Degree', 'Master''s degree holder.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Educ_Level` (`educ_level`, `name`, `description`) VALUES (8, 'Doctorate', 'Doctorate degree holder.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (0, 'None', 'No eligibility recorded.', 'NONE', 'NONE') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (100, 'Career Service Subprofessional Eligibility', 'Career Service Subprofessional Eligibility. Appropriate for first-level positions, except those requiring professional licensure or special eligibility.', 'CSSE', 'CSSP') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (101, 'Barangay Official Eligibility', 'Granted under RA 7160 and CSC Resolution 1200865 (MC 13, s. 2012). First-level eligibility for qualifying barangay officials who completed their term; excludes board-law, other special-eligibility and Category IV licensed positions.', 'BOE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (102, 'Barangay Health Worker Eligibility', 'Granted under RA 7883 and CSC Resolution 992845. First-level eligibility for accredited barangay health workers with at least two years of college and five years of continuous voluntary service; excludes specified trade-test, licensed, stenographer and board/special-law positions.', 'BHWE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (103, 'Barangay Nutrition Scholar Eligibility', 'Granted under PD 1569 and CSC MC 4, s. 2001. First-level eligibility for barangay nutrition scholars with at least two years of continuous satisfactory service; applicable to positions not requiring written examination, subject to other QS.', 'BNSE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (104, 'Sanggunian Member Eligibility First Level', 'Granted under RA 10156, CSC Resolution 1300486 (MC 12, s. 2013), as amended by MC 9, s. 2019. First-level eligibility requiring six aggregate years of qualifying Sanggunian service and at least 72 bachelor-degree units; excludes specified board/bar, skills and special-law positions.', 'SME-1', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (105, 'Sangguniang Kabataan Officials Eligibility', 'Granted under RA 11768 and CSC Resolution 2500752 (MC 13, s. 2025). First-level eligibility for qualifying elected SK members and appointed SK secretaries/treasurers after prescribed service; excludes board-law, other special-eligibility and Category IV licensed positions. SK chairpersons are covered by BOE, not SKOE.', 'SKOE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (198, 'Historical First-Level Career Service Eligibility', 'Provisional historical first-level Career Service designation; precise credential and equivalence to current CSSE are not established. Retained for legacy-record review.', 'CS-1L-H', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (199, 'Historical Subprofessional Examination Eligibility', 'Provisional historical Subprofessional examination designation; precise credential and equivalence to CSSE are not established. Retained for legacy-record review.', 'CS-SUB-H', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (200, 'Electronic Data Processing Specialist Eligibility', 'Granted under PD 1408 and CSC Resolution 90-083; CSC Resolution 1800403 (MC 13, s. 2018) recognizes specified DICT proficiency tests/courses. Appropriate only for related IT/MIS positions, including programming, systems analysis and data encoding, or others CSC determines.', 'EDPSE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (201, 'Skills Eligibility Category II', 'Granted under CSC MC 11, s. 1996, as amended by MC 10, s. 2013. Category II requires one year of Very Satisfactory actual work performance under temporary appointment for a corresponding skilled position. Not equivalent to Career Service Professional or Subprofessional Eligibility.', 'SKILLS-II', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (202, 'Professional Driver''s License', 'LTO Professional Driver''s License recognized as a Category IV position-specific qualification under CSC MC 10, s. 2013 and MC 12, s. 2019. The license must be valid and authorize the vehicle classes required by the position. A nonprofessional license is not automatically sufficient; not equivalent to general Career Service eligibility.', 'PDL', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (203, 'Electro-Technical Officer Certification', 'MARINA Electro-Technical Officer Certificate of Competency under RA 10635 and STCW Regulation III/6, for qualifying vessels of at least 750 kW propulsion power. Restricted maritime occupational credential; separate general Civil Service or RA 1080 eligibility equivalency is not established.', 'ETO', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (204, 'Respiratory Therapy Technician', 'Respiratory Therapy Technician registration under RA 10024, regulated by PRC. Requires a two-year associate or certificate program in respiratory therapy procedures and valid registration. Performs prescribed duties under a registered Respiratory Therapist within the employing institution. Restricted occupational credential; separate RA 1080 or general Civil Service eligibility remains unverified.', 'RTT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (500, 'Career Service Professional Eligibility', 'Career Service Professional Eligibility from the Professional-level CSC examination or recognized acquisition method. Appropriate for first- and second-level career service positions, except those requiring professional licensure or special eligibility.', 'CSPE', 'CSP') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (501, 'Honor Graduate Eligibility', 'Granted under PD 907 to qualifying baccalaureate honor graduates (cum laude, magna cum laude, summa cum laude), including eligible open-distance-learning graduates under CSC rules. Appropriate for first- and second-level positions excluding regulated professional practice and other special-law positions.', 'HGE', 'PD907') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (502, 'Foreign School Honor Graduate Eligibility', 'Granted under CSC Resolution 1302714 to qualifying Filipino honor graduates of reputable foreign baccalaureate programs, subject to prescribed authentication/apostille requirements and amendments under CSC Resolution 2000349. Appropriate for first- and second-level positions excluding regulated professional practice and other special-law positions.', 'FSHGE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (503, 'Sanggunian Member Eligibility Second Level', 'Granted under RA 10156 and CSC Resolution 1300486 (MC 12, s. 2013), as amended by MC 9, s. 2019. Second-level eligibility requiring nine aggregate years of qualifying Sanggunian service and a completed bachelor degree; appropriate for first and second levels subject to exclusions.', 'SME-2', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (504, 'Scientific and Technological Specialist Eligibility', 'Granted under Presidential Decree No. 997 and its implementing rules, as revised in 2009. Conferred on qualified scientific and technological specialists possessing at least a bachelor''s degree in a recognized field and the prescribed research, teaching, advanced education, or other qualifying accomplishments. Appropriate for first- and second-level government positions that do not involve regulated professional practice and are not covered by Bar, Board, or other special laws. Does not substitute for a specifically required professional license or special eligibility.', 'STSE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (598, 'Historical Second-Level Career Service Eligibility', 'Provisional historical second-level Career Service designation; precise credential and equivalence to current CSPE are not established. Retained for legacy-record review.', 'CS-2L-H', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (599, 'Historical Professional Examination Eligibility', 'Provisional historical Professional examination designation; precise credential and equivalence to CSPE are not established. Retained for legacy-record review.', 'CS-PRO-H', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (600, 'RA 1080 General Bar/Board Eligibility', 'General Bar/Board Eligibility under RA 1080, as amended. Used when the specific profession is unidentified in a historical record; the underlying credential must be checked and this marker does not replace profession-specific licensure.', 'RA1080', 'RA1080') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (601, 'RA 1080 (Registered Master Electrician)', 'RA 1080 eligibility for Registered Master Electricians under RA 7920. PRC recognizes vocational or high-school pathways with prescribed experience; distinct from REE and PEE. Proposed first-level equivalent.', 'RME', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (602, 'RA 1080 (Electronics Technician)', 'RA 1080 eligibility for Electronics Technicians under RA 9292. Separate examination and recognized two-year technical/vocational education pathway; proposed first-level equivalent.', 'ECT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (603, 'RA 1080 (Certified Plant Mechanic)', 'RA 1080 eligibility for Certified Plant Mechanics under RA 8495. Recognized two-year vocational/trade education with prescribed experience; distinct from mechanical engineer registration.', 'CPM', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (604, 'RA 1080 (Registered Midwife)', 'RA 1080 eligibility for Registered Midwives under RA 7392; non-baccalaureate educational pathways recognized. First-level classification follows general CSC rules.', 'RM', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (605, 'RA 1080 (Registered Master Plumber)', 'RA 1080 eligibility for Registered Master Plumbers under RA 1378; non-degree pathways with prescribed experience recognized.', 'RMP', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (606, 'RA 1080 (X-Ray Technologist)', 'RA 1080 eligibility for X-Ray Technologists under RA 7431, distinct from Radiologic Technologists; associate-level pathway recognized.', 'XRT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (607, 'RA 1080 (Dental Hygienist)', 'RA 1080 eligibility for Dental Hygienists under RA 9484; separate two-year dental hygiene pathway and examination.', 'RDH', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (608, 'RA 1080 (Dental Technologist)', 'RA 1080 eligibility for Dental Technologists under RA 9484; separate two-year dental technology pathway and examination. Earlier PRC requirements document contains inconsistent heading text; confirm source label before import.', 'RDT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (609, 'RA 1080 (Chemical Technician)', 'RA 1080 eligibility for Chemical Technicians under RA 10657, the Chemistry Profession Act. PRC recognizes qualifying chemistry coursework and prescribed alternative experience pathways; classified as a first-level equivalent under applicable CSC rules.', 'RCT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (700, 'RA 1080 (Professional Board Examination for Teachers)', 'Historical Professional Board Examination for Teachers (PBET) credential, preserved under RA 1080 for legacy records. Teacher professionalization was subsequently governed by RA 7836, as amended by RA 9293. Accepted alongside LET in DepEd qualification-standard publications; preserve original examination designation.', 'PBET', 'PBET') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (701, 'RA 1080 (Licensure Examination for Teachers)', 'RA 1080 professional-teacher eligibility associated with the Licensure Examination for Teachers (LET), regulated under RA 7836 as amended by RA 9293. Preserve LET as the historical examination designation; PRC later uses LEPT terminology for the same professional-teacher family.', 'LET', 'LET') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (702, 'RA 1080 (Licensure Examination for Professional Teachers)', 'RA 1080 professional-teacher eligibility associated with the Licensure Examination for Professional Teachers (LEPT), under RA 7836 as amended by RA 9293. Current PRC examination designation; records the same professional-teacher family as historical LET and PBET.', 'LEPT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (703, 'RA 1080 (Certified Public Accountant)', 'RA 1080 professional eligibility for Certified Public Accountants under RA 9298, the Philippine Accountancy Act of 2004. Regulated by PRC; the actual CPA credential must be recorded.', 'CPA', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (704, 'RA 1080 (Philippine Bar)', 'RA 1080 Philippine Bar eligibility based on admission to legal practice under Supreme Court Rule 138, as amended by A.M. No. 24-10-05-SC (2025). Distinct from Shariah Bar eligibility.', 'BAR', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (705, 'RA 1080 (Registered Nurse)', 'RA 1080 professional eligibility for Registered Nurses under RA 9173, the Philippine Nursing Act of 2002. Regulated by PRC.', 'RN', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (706, 'RA 1080 (Civil Engineer)', 'RA 1080 professional eligibility for Civil Engineers under RA 544, as amended by RA 1582. Regulated by PRC.', 'CE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (707, 'RA 1080 (Registered Electrical Engineer)', 'RA 1080 eligibility for Registered Electrical Engineers under RA 7920, the New Electrical Engineering Law. Distinct from Professional Electrical Engineer and Registered Master Electrician registration.', 'REE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (708, 'RA 1080 (Electronics Engineer)', 'RA 1080 eligibility for Electronics Engineers under RA 9292, the Electronics Engineering Law of 2004. Distinct from Professional Electronics Engineer and Electronics Technician classifications.', 'ECE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (709, 'RA 1080 (Mechanical Engineer)', 'RA 1080 eligibility for Mechanical Engineers under RA 8495, the Philippine Mechanical Engineering Act of 1998. Distinct from Professional Mechanical Engineer and Certified Plant Mechanic classifications.', 'ME', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (710, 'RA 1080 (Architect)', 'RA 1080 eligibility for Architects under RA 9266, the Architecture Act of 2004, regulated by PRC.', 'ARCH', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (711, 'RA 1080 (Physician)', 'RA 1080 professional eligibility for Physicians under RA 2382, as amended by RA 4224 and RA 5946. Regulated by PRC.', 'MD', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (712, 'RA 1080 (Registered Social Worker)', 'RA 1080 professional eligibility for Registered Social Workers under RA 4373, as amended by RA 5175 and RA 10847. Regulated by PRC.', 'RSW', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (713, 'RA 1080 (Registered Guidance Counselor)', 'RA 1080 professional eligibility for Registered Guidance Counselors under RA 9258. Regulated by PRC.', 'RGC', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (714, 'RA 1080 (Registered Librarian)', 'RA 1080 professional eligibility for Registered Librarians under RA 9246, succeeding RA 6966. Regulated by PRC.', 'RL', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (715, 'RA 1080 (Registered Psychologist)', 'RA 1080 professional eligibility for Registered Psychologists under RA 10029. Distinct from Registered Psychometrician.', 'RPsy', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (716, 'RA 1080 (Registered Psychometrician)', 'RA 1080 professional eligibility for Registered Psychometricians under RA 10029. Distinct from Registered Psychologist.', 'RPm', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (717, 'RA 1080 (Aeronautical Engineer)', 'RA 1080 professional eligibility for Aeronautical Engineers under Presidential Decree No. 1570. Regulated by the Professional Regulation Commission.', 'AE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (718, 'RA 1080 (Agricultural and Biosystems Engineer)', 'RA 1080 professional eligibility for Agricultural and Biosystems Engineers under RA 10915, succeeding the former Agricultural Engineering framework under RA 8559. Regulated by PRC.', 'ABE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (719, 'RA 1080 (Agriculturist)', 'RA 1080 professional eligibility for Registered Agriculturists under RA 12215, the Philippine Agriculturists Act. Regulated by PRC.', 'AGR', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (720, 'RA 1080 (Chemical Engineer)', 'RA 1080 professional eligibility for Chemical Engineers under RA 9297, which superseded the earlier Chemical Engineering Law, RA 318. Regulated by PRC.', 'ChE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (721, 'RA 1080 (Chemist)', 'RA 1080 professional eligibility for Registered Chemists under RA 10657, the Chemistry Profession Act, which replaced RA 754. Regulated by PRC.', 'RCh', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (722, 'RA 1080 (Environmental Planner)', 'RA 1080 professional eligibility for Environmental Planners under RA 10587, the Environmental Planning Act of 2013, replacing PD 1308. Regulated by PRC.', 'EnP', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (723, 'RA 1080 (Fisheries Professional)', 'RA 1080 professional eligibility for Fisheries Professionals under RA 11398, the Philippine Fisheries Profession Act. Succeeds the framework under RA 8550 and PRC Resolution 2000-664, which used Fisheries Technologist. Regulated by PRC.', 'FP', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (724, 'RA 1080 (Forester)', 'RA 1080 professional eligibility for Foresters under RA 6239, regulated by PRC.', 'RF', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (725, 'RA 1080 (Geodetic Engineer)', 'RA 1080 professional eligibility for Geodetic Engineers under RA 8560, as amended by RA 9200. Superseded earlier RA 4374; transitional treatment of Junior Geodetic Engineers is preserved.', 'GE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (726, 'RA 1080 (Geologist)', 'RA 1080 professional eligibility for Geologists under RA 10166, succeeding the earlier geology framework under RA 4209.', 'RG', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (727, 'RA 1080 (Metallurgical Engineer)', 'RA 1080 professional eligibility for Metallurgical Engineers under PD 1536, regulated by PRC.', 'MetE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (728, 'RA 1080 (Mining Engineer)', 'RA 1080 professional eligibility for Mining Engineers under RA 4274, the Mining Engineering Law of the Philippines.', 'MinE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (729, 'RA 1080 (Naval Architect)', 'RA 1080 professional eligibility for Naval Architects under RA 10698, succeeding the earlier Naval Architecture and Marine Engineering Law, RA 4565.', 'NA', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (730, 'RA 1080 (Sanitary Engineer)', 'RA 1080 professional eligibility for Sanitary Engineers under RA 1364, the Sanitary Engineering Law.', 'SE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (731, 'RA 1080 (Dentist)', 'RA 1080 professional eligibility for Dentists under RA 9484, the Philippine Dental Act of 2007, succeeding the earlier dentistry framework under RA 4419.', 'DMD', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (732, 'RA 1080 (Medical Technologist)', 'RA 1080 professional eligibility for Medical Technologists under RA 5527, as amended by RA 6132, PD 498 and PD 1534. Distinct from Medical Laboratory Technician registration.', 'RMT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (733, 'RA 1080 (Nutritionist-Dietitian)', 'RA 1080 professional eligibility for Nutritionist-Dietitians under RA 10862, the Nutrition and Dietetics Law of 2016, succeeding PD 1286 and RA 2674.', 'RND', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (734, 'RA 1080 (Occupational Therapist)', 'RA 1080 professional eligibility for Occupational Therapists under RA 11241, succeeding the earlier joint Physical and Occupational Therapy Law, RA 5680.', 'OTRP', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (735, 'RA 1080 (Optometrist)', 'RA 1080 professional eligibility for Optometrists under RA 8050, the Revised Optometry Law of 1995, which superseded RA 1998.', 'OD', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (736, 'RA 1080 (Pharmacist)', 'RA 1080 professional eligibility for Pharmacists under RA 10918, the Philippine Pharmacy Act, repealing RA 5921.', 'RPh', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (737, 'RA 1080 (Physical Therapist)', 'RA 1080 professional eligibility for Physical Therapists under RA 5680, the Philippine Physical and Occupational Therapy Law; distinct from Occupational Therapist under RA 11241.', 'PTRP', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (738, 'RA 1080 (Radiologic Technologist)', 'RA 1080 professional eligibility for Radiologic Technologists under RA 7431, the Radiologic Technology Act of 1992. Distinct from X-Ray Technologist registration.', 'RRT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (739, 'RA 1080 (Respiratory Therapist)', 'RA 1080 professional eligibility for Respiratory Therapists under RA 10024, the Philippine Respiratory Therapy Act of 2009. Regulated by PRC.', 'RRT-RT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (740, 'RA 1080 (Speech-Language Pathologist)', 'RA 1080 professional eligibility for Speech-Language Pathologists under RA 11249, the Speech-Language Pathology Act. Regulated by PRC.', 'RSLP', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (741, 'RA 1080 (Veterinarian)', 'RA 1080 professional eligibility for Veterinarians under RA 9268, the Philippine Veterinary Medicine Act of 2004, which repealed RA 382. Regulated by PRC.', 'DVM', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (742, 'RA 1080 (Criminologist)', 'RA 1080 professional eligibility for Registered Criminologists under RA 11131, the Philippine Criminology Profession Act of 2018, repealing RA 6506.', 'RCrim', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (743, 'RA 1080 (Customs Broker)', 'RA 1080 professional eligibility for Customs Brokers under RA 9280, the Customs Brokers Act of 2004.', 'RCB', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (744, 'RA 1080 (Interior Designer)', 'RA 1080 professional eligibility for Interior Designers under RA 10350, succeeding the earlier Philippine Interior Design Act, RA 8534.', 'RID', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (745, 'RA 1080 (Landscape Architect)', 'RA 1080 professional eligibility for Landscape Architects under RA 9053, the Philippine Landscape Architecture Act of 2000.', 'RLA', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (746, 'RA 1080 (Real Estate Broker)', 'Professional credential under RA 9646, the Real Estate Service Act of the Philippines. Regulated by PRC. Distinct from Real Estate Appraiser and Consultant. Registration may arise through licensure examination or qualifying transitional provisions; the acquisition method may be recorded in Eligibility.remarks.', 'REB', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (747, 'RA 1080 (Real Estate Appraiser)', 'Professional credential under RA 9646, the Real Estate Service Act of the Philippines. Regulated by PRC. Distinct from Real Estate Broker and Consultant. Registration may arise through licensure examination or qualifying transitional provisions; the acquisition method may be recorded in Eligibility.remarks.', 'REA', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (748, 'RA 1080 (Medical Laboratory Technician)', 'Medical Laboratory Technician registration under RA 5527, as amended. PRC recognizes registration through qualifying Medical Technologist examination results and other routes. Provisional second-level classification; CSC appropriateness of each registration pathway remains unverified.', 'MLT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (749, 'RA 1080 (Professional Electrical Engineer)', 'Advanced Professional Electrical Engineer registration under RA 7920, distinct from REE and RME. No separate RA 1080 eligibility automatically inferred.', 'PEE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (750, 'RA 1080 (Professional Electronics Engineer)', 'Advanced Professional Electronics Engineer registration under RA 9292, distinct from ECE and ECT. No separate RA 1080 eligibility automatically inferred.', 'PECE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (751, 'RA 1080 (Professional Mechanical Engineer)', 'Advanced Professional Mechanical Engineer registration under RA 8495, distinct from Mechanical Engineer and Certified Plant Mechanic. No separate RA 1080 eligibility automatically inferred.', 'PME', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (752, 'RA 1080 (Real Estate Consultant)', 'Professional credential under RA 9646, the Real Estate Service Act of the Philippines. Regulated by PRC. Distinct from Real Estate Broker and Appraiser. Includes prescribed professional-experience and assessment requirements; transitional registration without examination may be recorded in Eligibility.remarks.', 'REC', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (753, 'RA 1080 (Professional Food Technologist)', 'RA 1080 professional eligibility for Professional Food Technologists under RA 11052, the Philippine Food Technology Act. PRC recognizes prescribed bachelor-degree programs, including equivalents under Resolution 07, s. 2026; historical registration without examination may be documented in Eligibility.remarks.', 'PFT', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (754, 'RA 1080 (Marine Deck Officer)', 'RA 1080 eligibility associated with Marine Deck Officer qualifications administered by MARINA under RA 10635 and STCW requirements. Preserve the actual certificate, capacity, and limitations; CSC recognizes MARINA-licensed deck officers.', 'MDO', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (755, 'RA 1080 (Marine Engineer Officer)', 'RA 1080 eligibility associated with Marine Engineer Officer qualifications administered by MARINA under RA 10635 and STCW requirements. Preserve the actual certificate, capacity, and limitations; CSC recognizes MARINA-licensed engine officers.', 'MEO', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (756, 'Shari''ah Bar Eligibility', 'Specialized Shari''ah Bar eligibility arising from Supreme Court Shari''ah Special Bar Examinations under applicable rules, including B.M. No. 5067. Distinct from the regular Philippine Bar. CSC recognizes qualifying Shari''ah Bar examination eligibility for first- and second-level positions, subject to applicable rules.', 'SHBAR', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (900, 'RA 4670 (Public School Teacher)', 'RA 4670, Magna Carta for Public School Teachers. Retained solely as a legacy DepEd/DBM PSIPOP appointment reference; it governs public-school teacher rights and welfare and does not independently confer Civil Service eligibility or professional licensure.', 'RA4670', 'RA4670') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (1000, 'Career Executive Service Eligibility', 'Career Executive Service eligibility.', 'CESE', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (0, 'Unknown', 'Unknown or not specified.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (1, 'Permanent', 'Permanent appointment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (2, 'Provisional', 'Provisional appointment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (3, 'Temporary', 'Temporary appointment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (4, 'Substitute', 'Substitute appointment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (5, 'Coterminous', 'Coterminous appointment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (6, 'Fixed Term', 'Fixed-term appointment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (7, 'Contractual', 'Contractual employment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (8, 'Casual', 'Casual employment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (9, 'Elective', 'Elective position.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (10, 'Presidential Appointment', 'Presidential appointment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (11, 'Designation', 'Serving in a designated capacity.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (12, 'Contract of Service (COS)', 'Contract of service (individual service provider).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (13, 'Job Order (JO)', 'Job order.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (14, 'Local School Board - Job Order (LSB)', 'Deployed from Local School Board') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (15, 'Government Internship Program (GIP)', 'Deployed from the Department of Labor and Employment') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (16, 'Internship/On-the-Job Training (OJT)', 'College internship') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Emp_Status` (`employment_status`, `name`, `description`) VALUES (17, 'Immersion (SHS)', 'Senior high school field immersion') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Engagement_Term` (`engagement_term`, `name`, `description`) VALUES (0, 'Unknown', 'Unknown or not specified.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Engagement_Term` (`engagement_term`, `name`, `description`) VALUES (1, 'Appointment', 'Appointment-based engagement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Engagement_Term` (`engagement_term`, `name`, `description`) VALUES (2, 'Contract', 'Contract-based engagement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Engagement_Term` (`engagement_term`, `name`, `description`) VALUES (3, 'Contract of Service', 'Contract of service engagement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Engagement_Term` (`engagement_term`, `name`, `description`) VALUES (4, 'Job Order', 'Job order engagement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Engagement_Term` (`engagement_term`, `name`, `description`) VALUES (5, 'Government Internship Program (GIP)', 'Government internship program engagement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Engagement_Term` (`engagement_term`, `name`, `description`) VALUES (6, 'College Internship/On-the-Job Training (OJT)', 'College internship/OJT engagement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Engagement_Term` (`engagement_term`, `name`, `description`) VALUES (7, 'Workplace/Industry Immersion (SHS)', 'SHS workplace immersion engagement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_File_Transport_Type` (`file_transport_type`, `name`, `description`) VALUES (0, 'Not specified', 'Transport unknown, not applicable, or unavailable in migrated records.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_File_Transport_Type` (`file_transport_type`, `name`, `description`) VALUES (1, 'Local', 'Direct filesystem access on the application host.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_File_Transport_Type` (`file_transport_type`, `name`, `description`) VALUES (2, 'SMB/CIFS', 'Transfer through an SMB network file-sharing connection.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_File_Transport_Type` (`file_transport_type`, `name`, `description`) VALUES (3, 'SFTP', 'Transfer through the SSH File Transfer Protocol.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_File_Transport_Type` (`file_transport_type`, `name`, `description`) VALUES (4, 'SSH/SCP', 'Transfer through the approved SSH-based file-handling mechanism.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Fund_Source` (`position_classification`, `name`, `description`) VALUES (0, 'None', 'No fund source.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Fund_Source` (`position_classification`, `name`, `description`) VALUES (1, 'MOOE', 'MOOE-funded.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Fund_Source` (`position_classification`, `name`, `description`) VALUES (2, 'Sub-ARO', 'Sub-ARO-funded.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Fund_Source` (`position_classification`, `name`, `description`) VALUES (3, 'Special Education Fund (SEF)', 'Unmanaged') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Fund_Source` (`position_classification`, `name`, `description`) VALUES (4, 'Government Internship Program (GIP)', 'Unmanaged') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (0, 'Unknown', 'Unknown or not specified.', 0, 0, 0, 0, 0, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (1, 'Original Appointment', 'Original appointment.', 1, 0, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (2, 'Promotion', 'Promotion appointment.', 1, 0, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (3, 'Transfer', 'Transfer appointment.', 1, 0, 0, 0, 1, 0, 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (4, 'Reemployment', 'Reemployment appointment.', 1, 0, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (5, 'Reappointment', 'Reappointment.', 1, 0, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (6, 'Reinstatement to Comparable Position/Item', 'Reinstatement to a comparable position/item.', 1, 0, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (7, 'Demotion (Reorganization/Voluntary)', 'Demotion due to reorganization or voluntary.', 1, 0, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (8, 'Reclassification', 'Reclassification of position/item.', 1, 0, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (9, 'Change in Item Number', 'Change in item number.', 0, 1, 0, 0, 0, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (10, 'Salary Adjustment', 'Salary adjustment.', 0, 1, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (11, 'Step Increment', 'Step increment.', 0, 1, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (12, 'Reinstatement to the Same Position/Item', 'Reinstatement to the same position/item.', 0, 1, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (13, 'Demotion (Disciplinary Action)', 'Demotion as disciplinary action.', 0, 1, 0, 0, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (14, 'Coterminous to the Incumbent (CTI)', 'Coterminous to incumbent (CTI).', 0, 1, 0, 0, 0, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (15, 'Reassignment', 'Reassignment.', 0, 0, 1, 0, 0, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (16, 'Detail', 'Detail assignment.', 0, 0, 1, 0, 0, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (17, 'Designation', 'Designation.', 0, 0, 1, 0, 0, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (18, 'Secondment', 'Secondment.', 0, 0, 1, 1, 1, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (19, 'Resignation', 'Resignation separation.', 0, 0, 0, 0, 1, 1, 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (20, 'Dismissal', 'Dismissal separation.', 0, 1, 0, 0, 1, 1, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (21, 'Dropped from the Roll', 'Dropped from the rolls.', 0, 1, 0, 0, 1, 1, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (22, 'Termination', 'Termination of service.', 0, 1, 0, 0, 1, 1, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (23, 'Expiration of Appointment', 'Appointment expiration.', 0, 1, 0, 0, 1, 1, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (24, 'Retirement', 'Retirement.', 0, 0, 0, 0, 1, 1, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (25, 'Death', 'Death of incumbent.', 0, 0, 0, 0, 1, 1, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (26, 'Invalidated Appointment', 'Invalidated appointment.', 0, 1, 0, 0, 0, 1, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_HR_Action` (`hr_action`, `name`, `description`, `appointment`, `notice`, `office_order`, `moa`, `service_record`, `separation`, `request`) VALUES (27, 'Revocation of Office Order/Special Order', 'Revocation of office order.', 0, 0, 1, 0, 0, 0, 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `appointment`=VALUES(`appointment`), `notice`=VALUES(`notice`), `office_order`=VALUES(`office_order`), `moa`=VALUES(`moa`), `service_record`=VALUES(`service_record`), `separation`=VALUES(`separation`), `request`=VALUES(`request`);
INSERT INTO `ENUM_Half_Day_Type` (`half_day_type`, `name`, `description`) VALUES (0, 'Not authorized', 'Late and/or undertime minutes within half day thresholds but no verbal approval or leave has been filed.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Half_Day_Type` (`half_day_type`, `name`, `description`) VALUES (1, 'Authorized', 'Supervisor has been notified and has verbally approved the half-day work.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Half_Day_Type` (`half_day_type`, `name`, `description`) VALUES (2, 'Filed', 'A leave has been filed and approved for the half day absence.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (0, 'Unknown', 'ID type is unknown') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (1, 'Internal', 'ID is internal to the organization') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (2, 'PhilSys Number (PSN)', 'National ID') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (3, 'UMID ID No.', 'UMID') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (4, 'BP Number (GSIS)', 'GSIS') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (5, 'SS Number (SSS)', 'SSS') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (6, 'TIN (BIR)', 'Taxpayer Identification Number') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (7, 'PIN (PhilHealth)', 'PhilHealth Identification Number') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (8, 'Pag-IBIG/HDMF ID No.', 'Pag-IBIG') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (9, 'Voter''s ID', 'Voter''s ID.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (10, 'Postal ID', 'Postal ID.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (11, 'NBI Clearance', 'NBI clearance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_ID_Type` (`id_type`, `name`, `description`) VALUES (12, 'Police Clearance', 'Police clearance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (0, 'Vacated', 'Incumbent ceases to occupy the item') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (1, 'Filled', 'An incumbent is appointed to occupy the item') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (2, 'Created', 'Creation of item') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (3, 'Opened', 'Previously frozen or closed item becomes fillable again') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (4, 'Frozen', 'Item cannot be used temporarily') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (5, 'Split', 'One item is terminated while two or more replace it, usually splitting the funding') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (6, 'Merged', 'Two or more items are terminated, while only one is created in their place, combining the funding of the dissolved items') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (7, 'Transferred', 'Ownership or jurisdiction of the item is transferred to another organizational unit') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (8, 'Closed', 'Seldom used; Item is removed from active use and cannot currently be filled') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (9, 'Abolished', 'Item is permanently removed from the staffing pattern') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (10, 'Pre-existed', 'Item existed prior to system implementation and was recorded during initial migration') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (11, 'Retitled', 'Original item is replaced by another item with a different title and the same SG') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (12, 'Reclassified', 'Original item is replaced by another item with higher SG on the same career line') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (13, 'Replaced', 'Seldom used; Original item is replaced by another item not otherwise covered by a more specific action') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (14, 'Upgraded', 'Seldom used; Original item is replaced by another item associated with a higher-level position') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (15, 'Downgraded', 'Seldom used; Original item is replaced by another item associated with a lower-level position') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (16, 'Converted', 'Original item is replaced with an entry-level position in the same career line, typically to improve fillability') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Action` (`item_action`, `name`, `description`) VALUES (17, 'Renumbered', 'Original item is replaced solely to change the item number while retaining organizational continuity') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Status` (`item_status`, `name`, `description`) VALUES (0, 'Active', 'Item is in use, whether active or vacant') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Status` (`item_status`, `name`, `description`) VALUES (1, 'Frozen', 'Item remains vacant until unfrozen') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Status` (`item_status`, `name`, `description`) VALUES (2, 'Closed', 'Seldom used; Item cannot be used indefinitely but may be reinstated anytime') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Item_Status` (`item_status`, `name`, `description`) VALUES (3, 'Terminated', 'Permanent') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Delivery_Type` (`delivery_type`, `name`, `description`) VALUES (0, 'Other', 'Other delivery type.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Delivery_Type` (`delivery_type`, `name`, `description`) VALUES (1, 'Seminar/Workshop', 'Seminar or workshop session.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Delivery_Type` (`delivery_type`, `name`, `description`) VALUES (2, 'In-Service Training (INSET)', 'In-service training for personnel.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Delivery_Type` (`delivery_type`, `name`, `description`) VALUES (3, 'Learning Action Cell (LAC) Session', 'Learning action cell (LAC) session.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Plan_Action` (`ld_plan_action`, `name`, `description`) VALUES (0, 'Not Specified', 'Default value used when no action has been recorded.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Plan_Action` (`ld_plan_action`, `name`, `description`) VALUES (1, 'Prepared', 'A new plan is created or an existing draft is updated.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Plan_Action` (`ld_plan_action`, `name`, `description`) VALUES (2, 'Submitted for Review', 'The plan is formally forwarded to the designated reviewer.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Plan_Action` (`ld_plan_action`, `name`, `description`) VALUES (3, 'Returned for Rework', 'The reviewer requires revisions before the plan can proceed.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Plan_Action` (`ld_plan_action`, `name`, `description`) VALUES (4, 'Submitted for Approval', 'The reviewed plan is forwarded to the approving authority.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Plan_Action` (`ld_plan_action`, `name`, `description`) VALUES (5, 'Approved', 'The approving authority approves the plan.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Plan_Action` (`ld_plan_action`, `name`, `description`) VALUES (6, 'Disapproved', 'The approving authority rejects the plan.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Plan_Action` (`ld_plan_action`, `name`, `description`) VALUES (7, 'Canceled', 'The plan is withdrawn or terminated.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Plan_Action` (`ld_plan_action`, `name`, `description`) VALUES (8, 'Completed', 'The plan implementation is finished and formally closed.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_LD_Plan_Status` (`ld_plan_status`, `name`, `description`, `is_terminal`) VALUES (0, 'Not Specified', 'Default value used when no status has been assigned.', 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `is_terminal`=VALUES(`is_terminal`);
INSERT INTO `ENUM_LD_Plan_Status` (`ld_plan_status`, `name`, `description`, `is_terminal`) VALUES (1, 'Draft', 'The plan is being prepared or edited and is not yet formally submitted.', 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `is_terminal`=VALUES(`is_terminal`);
INSERT INTO `ENUM_LD_Plan_Status` (`ld_plan_status`, `name`, `description`, `is_terminal`) VALUES (2, 'For Review', 'The plan has been submitted and is awaiting evaluation by the designated reviewer or HR personnel.', 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `is_terminal`=VALUES(`is_terminal`);
INSERT INTO `ENUM_LD_Plan_Status` (`ld_plan_status`, `name`, `description`, `is_terminal`) VALUES (3, 'For Approval', 'The plan has passed review and is awaiting approval by the authorized approving authority.', 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `is_terminal`=VALUES(`is_terminal`);
INSERT INTO `ENUM_LD_Plan_Status` (`ld_plan_status`, `name`, `description`, `is_terminal`) VALUES (4, 'Approved', 'The plan has been approved and may proceed to implementation.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `is_terminal`=VALUES(`is_terminal`);
INSERT INTO `ENUM_LD_Plan_Status` (`ld_plan_status`, `name`, `description`, `is_terminal`) VALUES (5, 'Disapproved', 'The plan has been rejected and will not proceed unless a new or revised plan is prepared.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `is_terminal`=VALUES(`is_terminal`);
INSERT INTO `ENUM_LD_Plan_Status` (`ld_plan_status`, `name`, `description`, `is_terminal`) VALUES (6, 'Canceled', 'The plan has been withdrawn or terminated before completion.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `is_terminal`=VALUES(`is_terminal`);
INSERT INTO `ENUM_LD_Plan_Status` (`ld_plan_status`, `name`, `description`, `is_terminal`) VALUES (7, 'Completed', 'All activities and objectives covered by the plan have been accomplished and the plan is considered closed.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `is_terminal`=VALUES(`is_terminal`);
INSERT INTO `ENUM_Leave_Status` (`leave_status`, `name`, `description`) VALUES (1, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Status` (`leave_status`, `name`, `description`) VALUES (2, 'Requested', 'Leave request submitted') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Status` (`leave_status`, `name`, `description`) VALUES (3, 'Recommended', 'Recommended by approver') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Status` (`leave_status`, `name`, `description`) VALUES (4, 'Approved', 'Leave approved') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Status` (`leave_status`, `name`, `description`) VALUES (5, 'Disapproved', 'Leave disapproved') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Status` (`leave_status`, `name`, `description`) VALUES (6, 'Cancelled', 'Leave cancelled') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Status` (`leave_status`, `name`, `description`) VALUES (7, 'Withdrawn', 'Leave withdrawn') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Transaction` (`transaction`, `name`, `description`) VALUES (1, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Transaction` (`transaction`, `name`, `description`) VALUES (2, 'Earned', 'Leave credits earned') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Transaction` (`transaction`, `name`, `description`) VALUES (3, 'Deducted', 'Leave credits deducted') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Transaction` (`transaction`, `name`, `description`) VALUES (4, 'Adjusted', 'Leave credits adjusted') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Transaction` (`transaction`, `name`, `description`) VALUES (5, 'Converted', 'Leave credits converted') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Transaction` (`transaction`, `name`, `description`) VALUES (6, 'Cancelled', 'Leave credits cancelled') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Leave_Transaction` (`transaction`, `name`, `description`) VALUES (7, 'Restored', 'Leave credits restored') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Location_Type` (`location_type`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Location_Type` (`location_type`, `name`, `description`) VALUES (1, 'House Number/Floor/Building/Block/Lot', 'May specify door number or floor for apartment residences') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Location_Type` (`location_type`, `name`, `description`) VALUES (2, 'Street', 'Street name only') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Location_Type` (`location_type`, `name`, `description`) VALUES (3, 'Phase', 'Sub-area within an area or subdivision') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Location_Type` (`location_type`, `name`, `description`) VALUES (4, 'Subdivision/Area', 'Purok, barrios, and sitios that do not have a barangay status may be tagged as this type') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Location_Type` (`location_type`, `name`, `description`) VALUES (5, 'Barangay', 'Should be established barangays') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Location_Type` (`location_type`, `name`, `description`) VALUES (6, 'City/Municipality/Town', 'Cities should have ''City'' as part of their name') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Location_Type` (`location_type`, `name`, `description`) VALUES (7, 'State/Province', 'State or province.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Location_Type` (`location_type`, `name`, `description`) VALUES (8, 'Country', 'Country.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Org_Level` (`org_level`, `name`, `description`) VALUES (0, 'Unknown', 'Unknown organizational level') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Org_Level` (`org_level`, `name`, `description`) VALUES (1, 'International', 'International country, organization, or body.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Org_Level` (`org_level`, `name`, `description`) VALUES (2, 'National', 'Government hierarchy outside or above the Department of Education') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Org_Level` (`org_level`, `name`, `description`) VALUES (3, 'Department of Education', 'National level of the DepEd') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Org_Level` (`org_level`, `name`, `description`) VALUES (4, 'Bureau', 'A national education bureau, typically under the management of the DepEd Undersecretaries') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Org_Level` (`org_level`, `name`, `description`) VALUES (5, 'Regional Office', 'A regional office') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Org_Level` (`org_level`, `name`, `description`) VALUES (6, 'Division Office', 'A schools division office') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Org_Level` (`org_level`, `name`, `description`) VALUES (7, 'District/Cluster Office', 'A sub-office under a Division') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Org_Level` (`org_level`, `name`, `description`) VALUES (8, 'School', 'A school under a Division') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Org_Type` (`description`, `org_type`, `name`) VALUES ('An organizational unit outside of the main office. May be a another office of the same or higher hierarchy. May also refer to a completely different organization.', 0, 'External') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Org_Type` (`description`, `org_type`, `name`) VALUES ('The main office', 1, 'Head Office') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Org_Type` (`description`, `org_type`, `name`) VALUES ('A major division inside the main office', 2, 'Functional Division/Office Unit') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Org_Type` (`description`, `org_type`, `name`) VALUES ('Any office unit', 3, 'Office Unit') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Org_Type` (`description`, `org_type`, `name`) VALUES ('A special unit for educational administration', 4, 'School') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_Org_Type` (`description`, `org_type`, `name`) VALUES ('A school sub-unit', 5, 'School Department') ON DUPLICATE KEY UPDATE `description`=VALUES(`description`), `name`=VALUES(`name`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (0, 'Other', 'Should specify action taken in remarks') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (1, 'Drafted', 'The target indicators and objectives are chosen and prepared by either rater or ratee or prepared based on issuance. The original rater and approver are also specified in the remarks.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (2, 'Agreed', 'Rater and ratee finalizes the indicators to be targetted during the performance management cycle') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (3, 'Received Coaching', 'Ratee receives any form of coaching/mentoring') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (4, 'Provided Coaching', 'Rater provides any form of coaching/mentoring') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (5, 'Redrafted/Edited', 'Rater and ratee agree on minor changes to the indicators targetted; Commonly done during mid-cycle review') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (6, 'Replaced', 'Rater and ratee agree to use a different set of target indicators; A new Performance record is drafted to succeed the older one.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (7, 'Self-Reviewed', 'Ratee rates own performance') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (8, 'Reviewed', 'Rater and ratee affixes their signatures on duly accomplished performance rating forms') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (9, 'Approved', 'The performance rating is approved by an approving authority') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (10, 'Rater Replaced', 'The rater was replaced.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Action` (`pm_action`, `name`, `description`) VALUES (11, 'Approver Replaced', 'The approver was replaced.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Indicator_Type` (`pm_indicator_type`, `name`, `description`) VALUES (0, 'Unspecified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Indicator_Type` (`pm_indicator_type`, `name`, `description`) VALUES (1, 'Quality', 'Quality indicator.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Indicator_Type` (`pm_indicator_type`, `name`, `description`) VALUES (2, 'Efficiency', 'Efficiency indicator.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Indicator_Type` (`pm_indicator_type`, `name`, `description`) VALUES (3, 'Timeliness', 'Timeliness indicator.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Phase` (`pm_phase`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Phase` (`pm_phase`, `name`, `description`) VALUES (1, 'Performance Planning and Commitment', 'Planning and commitment phase.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Phase` (`pm_phase`, `name`, `description`) VALUES (2, 'Performance Monitoring and Coaching', 'Monitoring and coaching phase.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Phase` (`pm_phase`, `name`, `description`) VALUES (3, 'Performance Review and Evaluation', 'Review and evaluation phase.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Phase` (`pm_phase`, `name`, `description`) VALUES (4, 'Performance Rewarding and Development', 'Rewarding and development phase.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Role` (`pm_role`, `name`, `description`) VALUES (0, 'Ratee', 'Employee being rated.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Role` (`pm_role`, `name`, `description`) VALUES (1, 'Rater', 'Rates the employee''s performance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_PM_Role` (`pm_role`, `name`, `description`) VALUES (2, 'Approver', 'Approves performance ratings.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (1, 'Prepared', 'Payroll created/prepared') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (2, 'Edited', 'Payroll modified') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (3, 'Submitted for Audit', 'Payroll submitted for audit/review') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (4, 'Returned for Rework', 'Payroll returned to preparer') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (5, 'Reworked', 'Payroll corrected after return') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (6, 'Audited', 'Payroll passed audit/review') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (7, 'Certified', 'Certified for budget/accounting') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (8, 'Submitted for Approval', 'Payroll submitted to approving authority') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (9, 'Approved', 'Payroll and DV approved') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (10, 'Disapproved', 'Payroll or DV disapproved') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (11, 'Cancelled', 'Payroll processing terminated') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (12, 'Disbursement Generated', 'Disbursement documents prepared') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (13, 'Payment Partially Disbursed', 'Employee credits partially released') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (14, 'Payment Fully Disbursed', 'Employee credits fully released') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (15, 'Remittances Generated', 'All remittance documents have been generated') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (16, 'Remittance Partially Disbursed', 'Remittances partially submitted to entities') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (17, 'Remittance Fully Disbursed', 'Remittances fully submitted to entities') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (18, 'Completed', 'Payroll lifecycle completed') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (19, 'Reopened', 'Completed payroll reopened for correction') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Action` (`payroll_action`, `name`, `description`) VALUES (20, 'Adjusted', 'Retroactive adjustment applied') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Attendance_Basis` (`attendance_basis`, `name`, `description`) VALUES (0, 'Assumed Full Attendance', 'No attendance data was available; payroll assumed complete attendance for the covered payroll period.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Attendance_Basis` (`attendance_basis`, `name`, `description`) VALUES (1, 'Actual Attendance', 'Payroll used attendance records originating from the attendance subsystem or approved attendance summary.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Attendance_Basis` (`attendance_basis`, `name`, `description`) VALUES (2, 'Manual Summary', 'Payroll used manually encoded or summarized attendance values.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Component_Type` (`component_type`, `name`, `code`, `description`) VALUES (0, 'Not specified', 'NS', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Component_Type` (`component_type`, `name`, `code`, `description`) VALUES (1, 'Earning', 'EARN', 'Salary, wages, allowances, incentives, etc.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Component_Type` (`component_type`, `name`, `code`, `description`) VALUES (2, 'Deduction', 'DED', 'Employee contributions, loan repayments, insurance premiums, savings, etc.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Component_Type` (`component_type`, `name`, `code`, `description`) VALUES (3, 'Employer Contribution', 'ECONT', 'Employer contribution component.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Disbursement_Type` (`disbursement_type`, `name`, `description`) VALUES (0, 'Other', 'Other disbursement type.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Disbursement_Type` (`disbursement_type`, `name`, `description`) VALUES (1, 'Salary', 'Salary disbursement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Disbursement_Type` (`disbursement_type`, `name`, `description`) VALUES (2, 'Remittance', 'Remittance disbursement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Disbursement_Type` (`disbursement_type`, `name`, `description`) VALUES (3, 'Refund', 'Refund disbursement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Disbursement_Type` (`disbursement_type`, `name`, `description`) VALUES (4, 'Adjustment', 'Adjustment disbursement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Disbursement_Type` (`disbursement_type`, `name`, `description`) VALUES (5, 'Reversal', 'Reversal disbursement.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (1, 'Preparing', 'Payroll being prepared') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (2, 'For Audit', 'Waiting for audit/review') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (3, 'For Rework', 'Returned for correction') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (4, 'For Certification', 'For budget/accounting certification') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (5, 'For Approval', 'Waiting for approving authority') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (6, 'For Disbursement', 'Approved and awaiting payroll release') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (7, 'For Remittance', 'Employee payments released; remittances pending') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (8, 'Completed', 'Payroll fully processed') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (9, 'Cancelled', 'Payroll cancelled') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Status` (`payroll_status`, `name`, `description`) VALUES (10, 'Reopened', 'Completed payroll reopened for adjustment') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (0, 'Other', 'OTH', 'Other payroll type.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (1, 'Regular Payroll', 'REG', 'Regular payroll run.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (2, 'Supplementary Payroll', 'SUP', 'Supplementary payroll run.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (3, 'Clothing Allowance', 'CLO', 'Clothing allowance payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (4, 'Medical Allowance', 'MED', 'Medical allowance payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (5, 'Teaching Allowance', 'TCH', 'Teaching allowance payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (6, 'Mid-Year Bonus', 'MYB', 'Mid-year bonus payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (7, 'Year-End Bonus', 'YEB', 'Year-end bonus payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (8, 'Cash Gift', 'CGF', 'Cash gift payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (9, 'Performance-Based Bonus', 'PBB', 'Performance-based bonus payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (10, 'Performance Enhancement Incentive', 'PEI', 'Performance enhancement incentive payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (11, 'Service Recognition Incentive', 'SRI', 'Service recognition incentive payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (12, 'Collective Negotiation Agreement (CNA) Incentive', 'CNA', 'Collective negotiation agreement incentive payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (13, 'Honorarium', 'HON', 'Honorarium payout.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Payroll_Type` (`payroll_type`, `name`, `code`, `description`) VALUES (14, 'Adjustment Payroll', 'ADJ', 'Payroll adjustment run.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Phone_Type` (`phone_type`, `name`, `description`) VALUES (0, 'Mobile', 'Mobile phone number.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Phone_Type` (`phone_type`, `name`, `description`) VALUES (1, 'Landline', 'Landline phone number.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Phone_Type` (`phone_type`, `name`, `description`) VALUES (2, 'Fax', 'Fax number.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Phone_Type` (`phone_type`, `name`, `description`) VALUES (3, 'Other', 'Other phone type.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (0, 'Vacated', 0, 'Incumbent ceases to occupy the position') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (1, 'Filled', 0, 'Incumbent begins to occupy the position') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (2, 'Created', 1, 'Original creation of position') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (3, 'Opened', 1, 'Position is opened/reopened/unfrozen and is ready to be filled again') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (4, 'Frozen', 1, 'Position temporarily unavailable for filling') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (5, 'Split', 0, 'One position is retired while two or more replace it') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (6, 'Merged', 0, 'Two or more positions are retired, while only one is created in their place') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (7, 'Transferred', 0, 'Ownership or jurisdiction of the position is transferred to another organizational unit') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (8, 'Closed', 1, 'Position is removed from active use and cannot currently be filled') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (9, 'Retired', 1, 'Position is phased-out and is no longer in use') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (10, 'Pre-existed', 1, 'Position existed prior to system implementation and was recorded during initial migration') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (11, 'Retitled', 1, 'Original position is replaced by another with a different position title and the same SG on the same career line') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (12, 'Reclassified', 0, 'Original position is replaced by another position with higher SG on the same career line') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Action` (`position_action`, `name`, `reference_use`, `description`) VALUES (13, 'Superseded', 1, 'Seldom used; Original position is replaced by another position not otherwise covered by a more specific action') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `reference_use`=VALUES(`reference_use`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Category` (`position_category`, `name`, `description`) VALUES (0, 'Unknown', 'Unknown or not specified.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Category` (`position_category`, `name`, `description`) VALUES (1, 'Teaching', 'Teaching position.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Category` (`position_category`, `name`, `description`) VALUES (2, 'School Administration', 'School administration position.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Category` (`position_category`, `name`, `description`) VALUES (3, 'Related-Teaching', 'Related-teaching position.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Category` (`position_category`, `name`, `description`) VALUES (4, 'Non-Teaching (Non-General Services)', 'Non-teaching (non-general services) position.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Category` (`position_category`, `name`, `description`) VALUES (5, 'Non-Teaching (General Services)', 'Non-teaching (general services) position.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Status` (`position_status`, `name`, `description`, `reference_use`) VALUES (0, 'Active', 'May be used normally', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `reference_use`=VALUES(`reference_use`);
INSERT INTO `ENUM_Position_Status` (`position_status`, `name`, `description`, `reference_use`) VALUES (1, 'Frozen', 'Exists but cannot be immediately utilized', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `reference_use`=VALUES(`reference_use`);
INSERT INTO `ENUM_Position_Status` (`position_status`, `name`, `description`, `reference_use`) VALUES (2, 'Closed', 'Temporarily or indefinitely inactive', 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `reference_use`=VALUES(`reference_use`);
INSERT INTO `ENUM_Position_Status` (`position_status`, `name`, `description`, `reference_use`) VALUES (3, 'Retired', 'Permanently discontinued', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `reference_use`=VALUES(`reference_use`);
INSERT INTO `ENUM_Position_Usage_Type` (`position_usage_type`, `name`, `description`) VALUES (0, 'Template/Reference', 'Defines a role that may be referenced by other entities and is not directly filled.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Position_Usage_Type` (`position_usage_type`, `name`, `description`) VALUES (1, 'Non-Plantilla', 'Represents an actual staffable slot or engagement that can be occupied directly') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Proceeding_Type` (`proceeding_type`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Proceeding_Type` (`proceeding_type`, `name`, `description`) VALUES (1, 'Meeting', 'A regular meeting or assembly') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Proceeding_Type` (`proceeding_type`, `name`, `description`) VALUES (2, 'Planning Conference', 'A meeting setup for planning; usually lasts longer than a regular meeting') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Proceeding_Type` (`proceeding_type`, `name`, `description`) VALUES (3, 'Seminar/Workshop/Training', 'A seminar or workshop for learning and professional development') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Proceeding_Type` (`proceeding_type`, `name`, `description`) VALUES (4, 'Assessment/Evaluation', 'Proceedings that predominantly consist of various kinds of assessment') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Proceeding_Type` (`proceeding_type`, `name`, `description`) VALUES (5, 'Mediation', 'A case proceeding to mediate between two or more parties') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Proceeding_Type` (`proceeding_type`, `name`, `description`) VALUES (6, 'Hearing', 'A case proceeding for presentation of evidences, affidavits, and testimonies for investigating cases') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Proceeding_Type` (`proceeding_type`, `name`, `description`) VALUES (7, 'Deliberation', 'A proceeding to discuss results of assessments or investigations') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_QS_Type` (`qs_type`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_QS_Type` (`qs_type`, `name`, `description`) VALUES (1, 'Education', 'Education qualification.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_QS_Type` (`qs_type`, `name`, `description`) VALUES (2, 'Training', 'Training qualification.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_QS_Type` (`qs_type`, `name`, `description`) VALUES (3, 'Work Experience', 'Work experience qualification.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_QS_Type` (`qs_type`, `name`, `description`) VALUES (4, 'Eligibility', 'Eligibility qualification.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_QS_Type` (`qs_type`, `name`, `description`) VALUES (5, 'Competency', 'Competency qualification.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_RSP_Phase` (`rsp_phase`, `name`, `description`) VALUES (0, 'Unknown', 'Unknown phase.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_RSP_Phase` (`rsp_phase`, `name`, `description`) VALUES (1, 'Publication/Posting of Vacancies/Call for Applications', 'Vacancies are posted in the CSC career portal and/or a call for applications is issued') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_RSP_Phase` (`rsp_phase`, `name`, `description`) VALUES (2, 'Submission of Applications', 'Applications are received. During submission, the submitted credentials are checked for completion.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_RSP_Phase` (`rsp_phase`, `name`, `description`) VALUES (3, 'Initial Evaluation', 'Applications are filtered using baseline qualifications. Qualified applicants are then invited to the comparative assessments') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_RSP_Phase` (`rsp_phase`, `name`, `description`) VALUES (4, 'Comparative Assessment', 'Assessments via an open ranking of applicants') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_RSP_Phase` (`rsp_phase`, `name`, `description`) VALUES (5, 'Deliberation and Recommendation of the CAR', 'Results are deliberated by the HRMPSB and recommended for appointment') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_RSP_Phase` (`rsp_phase`, `name`, `description`) VALUES (6, 'Appointment and Onboarding', 'Appointees are selected, appointed, and oriented on their new work') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Remittance_Entity_Type` (`remittance_entity_type`, `name`, `description`) VALUES (0, 'Other', 'Other remittance entity.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Remittance_Entity_Type` (`remittance_entity_type`, `name`, `description`) VALUES (1, 'Government', 'Government remittance entity.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Remittance_Entity_Type` (`remittance_entity_type`, `name`, `description`) VALUES (2, 'Private Lending Institution', 'PLI') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Remittance_Entity_Type` (`remittance_entity_type`, `name`, `description`) VALUES (3, 'Insurance', 'Insurance remittance entity.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Remittance_Entity_Type` (`remittance_entity_type`, `name`, `description`) VALUES (4, 'Cooperative', 'Cooperative remittance entity.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Remittance_Entity_Type` (`remittance_entity_type`, `name`, `description`) VALUES (5, 'Savings Fund', 'Includes the Provident Fund') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Remittance_Status` (`remittance_status`, `name`, `description`) VALUES (0, 'Generated', 'Remittance generated.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Remittance_Status` (`remittance_status`, `name`, `description`) VALUES (1, 'Disbursed', 'Remittance disbursed.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Remittance_Status` (`remittance_status`, `name`, `description`) VALUES (2, 'Canceled', 'Remittance canceled.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (1, 'Miscellaneous/Multimedia/Non-Document', 'Miscellaneous or multimedia/non-document file.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (2, 'Job Application Letter', 'Job application letter.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (3, 'Personal Data Sheet (CS Form No. 212)', 'Personal Data Sheet (CS Form No. 212).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (4, 'Curriculum Vitae', 'Curriculum vitae.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (5, 'Resume', 'Resume.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (6, 'Bio-Data', 'Bio-data form.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (7, 'Birth Certificate', 'Birth certificate.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (8, 'Baptismal Certificate', 'Baptismal certificate.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (9, 'Marriage Certificate', 'Marriage certificate.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (10, 'Barangay Residence Certificate', 'Barangay residence certificate.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (11, 'Voter''s Certificate', 'Voter''s certificate.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (12, 'Identification', 'Identification document.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (13, 'NBI Clearance', 'NBI clearance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (14, 'Police Clearance', 'Police clearance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (15, 'Barangay Clearance', 'Barangay clearance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (16, 'Certificate of Eligibility (CSC)', 'CSC certificate of eligibility.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (17, 'Report of Rating (CSC)', 'CSC report of rating.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (18, 'SF10', 'School Form 10 (learner record).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (19, 'Transcript of Records', 'Transcript of records.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (20, 'Diploma', 'Diploma.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (21, 'Certificate of Completion (graduate/post-graduate units/degrees)', 'Certificate of completion (graduate/post-graduate units/degrees).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (22, 'Certificate of Authenticity and Veracity (CAV)', 'Certificate of authenticity and veracity (CAV).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (23, 'Certificate of Training', 'Certificate of training.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (24, 'Certificate of Employment', 'Certificate of employment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (25, 'Contract of Service', 'Contract of service document.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (26, 'Service Record', 'Service record.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (27, 'CSC Appointment', 'CSC appointment document.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (28, 'Barangay Business Clearance', 'Barangay business clearance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (29, 'DTI Registration', 'DTI registration.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (30, 'Business Permit', 'Business permit.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (31, 'Performance Rating', 'Performance rating document.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (32, 'Research', 'Research document.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (33, 'Research Brief', 'Research brief.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (34, 'Research Proposal', 'Research proposal.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (35, 'Project Proposal', 'Project proposal.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (36, 'Learning Proposal', 'Learning proposal.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (37, 'Accomplishment Report', 'Accomplishment report.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (38, 'Certification of Adoption of Project/Innovation', 'Certification of adoption of project/innovation.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (39, 'Legal Affidavit', 'Legal affidavit.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (40, 'Narrative Report', 'Narrative report.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (41, 'UN Declaration/Regulations', 'UN declaration/regulation.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (42, 'Republic Act', 'Republic Act.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (43, 'Executive Order', 'Executive order.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (44, 'Presidential Decree', 'Presidential decree.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (45, 'Administrative Order', 'Administrative order.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (46, 'Memorandum Circular', 'Memorandum circular.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (47, 'National Budget Circular', 'National budget circular.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (48, 'DepEd Order', 'DepEd Order.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (49, 'DepEd Memorandum', 'DepEd Memorandum.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (50, 'Division Memorandum', 'Division Memorandum.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (51, 'Office Memorandum', 'Office Memorandum.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (52, 'Localized Policy', 'Localized policy.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (53, 'City/Municipal Ordinance', 'City/municipal ordinance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (54, 'Barangay Ordinance', 'Barangay ordinance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (55, 'Issuance', 'General issuance (e.g. NCC memorandum) not otherwise classified.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (56, 'Resolution', 'Joint resolution (e.g. Joint Resolution No. 1, s. 1994).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (1, 'Created', 'Resource created.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (2, 'Metadata Updated', 'Resource metadata updated.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (3, 'Content Replaced', 'Stored content replaced; the previous copy is retained as fallback.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (4, 'Archived', 'Resource archived (logically deleted).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (5, 'Restored', 'Archived resource restored.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (6, 'Purged', 'Resource bytes and metadata permanently removed.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (7, 'Content Reverted', 'Content reverted to the retained fallback copy.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Hosting_Type` (`hosting_type`, `name`, `description`) VALUES (0, 'Local/File Server', 'Uploaded files') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Hosting_Type` (`hosting_type`, `name`, `description`) VALUES (1, 'Generated', 'Files originally auto-generated by the system') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Hosting_Type` (`hosting_type`, `name`, `description`) VALUES (2, 'Web', 'Files/resources hosted in the web') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Request_Status` (`status`, `name`, `description`) VALUES (0, 'Pending', 'Awaiting decision/action.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Request_Status` (`status`, `name`, `description`) VALUES (1, 'Approved', 'Request approved.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Request_Status` (`status`, `name`, `description`) VALUES (2, 'Disapproved', 'Request disapproved.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Request_Type` (`request_type`, `name`, `description`) VALUES (0, 'Employee Request', 'Schedule requested by the employee.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Request_Type` (`request_type`, `name`, `description`) VALUES (1, 'Supervisor Request', 'Schedule requested by a supervisor.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Request_Type` (`request_type`, `name`, `description`) VALUES (2, 'HR Request', 'Schedule requested by HR.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Request_Type` (`request_type`, `name`, `description`) VALUES (3, 'Administrative Assignment', 'Schedule assigned administratively.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Request_Type` (`request_type`, `name`, `description`) VALUES (4, 'Temporary Assignment', 'Temporary schedule assignment.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Type` (`schedule_type`, `name`, `description`) VALUES (0, 'Regular', 'Default 8-hour schedule plus 1-hour lunchbreak from 8am to 5pm; With grace period') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Type` (`schedule_type`, `name`, `description`) VALUES (1, 'Partial Flexi', 'Default 8-hour schedule plus 1-hour lunchbreak; Options: 7am-4pm, 8am-5pm, 9am-6pm; With grace period') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Type` (`schedule_type`, `name`, `description`) VALUES (2, 'Full Flexi', 'Login anytime from 7am to 9am; Should complete 8-hour work and 1-hour lunchbreak; No grace period') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Type` (`schedule_type`, `name`, `description`) VALUES (3, 'Shifting', 'Rotating schedule; Should complete 8-hour work, inclusive of breaktimes; Possibly with grace period') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Schedule_Type` (`schedule_type`, `name`, `description`) VALUES (4, 'Session', 'Variable work schedule; May assign multiple sessions per employee; Breaktimes not included; Use for teachers and part-timers') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (0, 'Unknown', 'Unknown purpose.', 'UNKNOWN') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (1, 'Email Verification', 'Verify ownership of an authentication email address.', 'EMAIL_VERIFICATION') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (2, 'Password Reset', 'Reset account password.', 'PASSWORD_RESET') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (3, 'Email Change', 'Confirm email address replacement.', 'EMAIL_CHANGE') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (4, 'Account Recovery', 'Recover access to account.', 'ACCOUNT_RECOVERY') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (5, 'OAuth Link', 'Confirm OAuth account linking.', 'OAUTH_LINK') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (6, 'OAuth Unlink', 'Confirm OAuth account unlinking.', 'OAUTH_UNLINK') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (7, 'Account Deletion', 'Confirm account deletion request.', 'ACCOUNT_DELETION') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (8, 'Privacy Request', 'Confirm privacy-related requests.', 'PRIVACY_REQUEST') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (9, 'MFA Verification', 'Verify MFA challenge response.', 'MFA_VERIFICATION') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Security_Token_Purpose` (`purpose`, `name`, `description`, `code`) VALUES (10, 'Magic Login Link', 'Passwordless login via emailed link.', 'MAGIC_LINK_LOGIN') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Sex` (`sex`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Sex` (`sex`, `name`, `description`) VALUES (1, 'Male', 'Male.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Sex` (`sex`, `name`, `description`) VALUES (2, 'Female', 'Female.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Step_Increment_Reason` (`step_increment_reason`, `name`, `description`) VALUES (0, 'Length of Service', 'Step increment due to length of service.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Step_Increment_Reason` (`step_increment_reason`, `name`, `description`) VALUES (1, 'Meritorious Performance', 'Step increment for meritorious performance.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Step_Increment_Reason` (`step_increment_reason`, `name`, `description`) VALUES (2, 'Special Authority', 'Step increment by special authority.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (1, 'Pending', 'Awaiting processing.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (2, 'In Progress', 'Currently being processed.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (3, 'Completed', 'Completed successfully.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (4, 'Failed', 'Failed; may be retried.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (5, 'Abandoned', 'Abandoned after retries or manual intervention.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Type` (`operation_type`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Type` (`operation_type`, `name`, `description`) VALUES (1, 'Delete Fallback', 'Delete a superseded fallback object.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Type` (`operation_type`, `name`, `description`) VALUES (2, 'Delete Orphan', 'Delete an unreferenced stored object.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Type` (`operation_type`, `name`, `description`) VALUES (3, 'Verify', 'Verify a stored object against its checksum.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Type` (`operation_type`, `name`, `description`) VALUES (4, 'Reconcile', 'Reconcile storage contents against database references.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Teacher_Career_Stage` (`career_stage`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Teacher_Career_Stage` (`career_stage`, `name`, `description`) VALUES (1, 'Beginning', 'Beginning teacher stage.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Teacher_Career_Stage` (`career_stage`, `name`, `description`) VALUES (2, 'Proficient', 'Proficient teacher stage.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Teacher_Career_Stage` (`career_stage`, `name`, `description`) VALUES (3, 'Highly Proficient', 'Highly proficient teacher stage.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Teacher_Career_Stage` (`career_stage`, `name`, `description`) VALUES (4, 'Distinguished', 'Distinguished teacher stage.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Team_Role` (`team_role`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Team_Role` (`team_role`, `name`, `description`) VALUES (1, 'Chairperson', 'Chairs the team or proceeding.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Team_Role` (`team_role`, `name`, `description`) VALUES (2, 'Member', 'Regular team member.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Team_Role` (`team_role`, `name`, `description`) VALUES (3, 'Secretariat', 'Team secretariat support.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Team_Role` (`team_role`, `name`, `description`) VALUES (4, 'Evaluator', 'Evaluates candidates, nominees, or submissions.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Team_Role` (`team_role`, `name`, `description`) VALUES (5, 'Encoder', 'Encodes data and records.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Team_Role` (`team_role`, `name`, `description`) VALUES (6, 'Technical Support', 'Provides technical support to the team.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Team_Role` (`team_role`, `name`, `description`) VALUES (7, 'General Support', 'Provides general support services.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Team_Role` (`team_role`, `name`, `description`) VALUES (8, 'Focal Person', 'Designated point person for the team.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (0, 'Unknown', 'Unknown or not specified.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (1, 'minute', 'One minute.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (2, 'hour', '60 minutes.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (3, 'day', '24 hours.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (4, 'week', 'Seven days.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (5, 'half month', 'One half of a month.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (6, 'month', 'One month.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (7, 'quarter', 'Three months.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (8, 'trimester', 'Four months.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (9, 'semester', 'Six months.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (10, 'school year', 'One school year.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Time_Unit` (`time_unit`, `name`, `description`) VALUES (11, 'year', '12 months.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Token_Target_Type` (`target_type`, `name`, `description`, `code`) VALUES (0, 'Unknown', 'UNKNOWN', '') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Token_Target_Type` (`target_type`, `name`, `description`, `code`) VALUES (1, 'User', 'USER', '') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Token_Target_Type` (`target_type`, `name`, `description`, `code`) VALUES (2, 'Auth Email', 'AUTH_EMAIL', '') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Token_Target_Type` (`target_type`, `name`, `description`, `code`) VALUES (3, 'OAuth Account', 'OAUTH_ACCOUNT', '') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Token_Target_Type` (`target_type`, `name`, `description`, `code`) VALUES (4, 'User Session', 'USER_SESSION', '') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Token_Target_Type` (`target_type`, `name`, `description`, `code`) VALUES (5, 'Unlink Request', 'UNLINK_REQUEST', '') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Training_Type` (`training_type`, `name`, `description`) VALUES (0, 'Other/Personal Development', 'Other or personal development training.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Training_Type` (`training_type`, `name`, `description`) VALUES (1, 'Managerial', 'Managerial training.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Training_Type` (`training_type`, `name`, `description`) VALUES (2, 'Supervisory', 'Supervisory training.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Training_Type` (`training_type`, `name`, `description`) VALUES (3, 'Technical', 'Technical training.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Training_Type` (`training_type`, `name`, `description`) VALUES (4, 'Curriculum', 'Curriculum training.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Training_Type` (`training_type`, `name`, `description`) VALUES (5, 'Pedagogy', 'Pedagogy training.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Training_Type` (`training_type`, `name`, `description`) VALUES (6, 'Learning Area', 'Learning-area training.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Training_Type` (`training_type`, `name`, `description`) VALUES (7, 'Educational Supervision', 'Educational supervision training.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Unlink_Request_Status` (`status`, `name`, `description`, `code`) VALUES (0, 'Unknown', 'Request status is unknown or unspecified.', 'UNKNOWN') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Unlink_Request_Status` (`status`, `name`, `description`, `code`) VALUES (1, 'Draft', 'Request has been created but not yet submitted.', 'DRAFT') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Unlink_Request_Status` (`status`, `name`, `description`, `code`) VALUES (2, 'Pending Review', 'Request is awaiting review or approval.', 'PENDING_REVIEW') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Unlink_Request_Status` (`status`, `name`, `description`, `code`) VALUES (3, 'Approved', 'Request has been approved and awaits execution.', 'APPROVED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Unlink_Request_Status` (`status`, `name`, `description`, `code`) VALUES (4, 'Rejected', 'Request has been rejected.', 'REJECTED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Unlink_Request_Status` (`status`, `name`, `description`, `code`) VALUES (5, 'Cancelled', 'Request was withdrawn by the requester.', 'CANCELLED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Unlink_Request_Status` (`status`, `name`, `description`, `code`) VALUES (6, 'Completed', 'Requested unlink action has been successfully executed.', 'COMPLETED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Unlink_Request_Status` (`status`, `name`, `description`, `code`) VALUES (7, 'Expired', 'Request expired before a decision or execution occurred.', 'EXPIRED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (0, 'Unknown Event', 'Event type is unknown, unspecified, or no longer recognized by the system.', 'UNKNOWN') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (1, 'Login Attempt', 'User submitted credentials or initiated an authentication attempt.', 'LOGIN_ATTEMPT') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (2, 'Login Successful', 'User successfully authenticated and gained access to the system.', 'LOGIN_SUCCESS') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (3, 'Login Failed', 'Authentication attempt failed due to invalid credentials or other authentication errors.', 'LOGIN_FAILED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (4, 'Logout', 'User voluntarily terminated an authenticated session.', 'LOGOUT') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (5, 'Session Expired', 'User session expired due to inactivity or configured timeout.', 'SESSION_EXPIRED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (6, 'Password Changed', 'User password was successfully changed.', 'PASSWORD_CHANGED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (7, 'Password Reset Requested', 'User initiated a password reset process.', 'PASSWORD_RESET_REQUESTED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (8, 'Password Reset Completed', 'Password reset process was successfully completed.', 'PASSWORD_RESET_COMPLETED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (9, 'Account Locked', 'User account was locked due to security policy, excessive failures, or administrative action.', 'ACCOUNT_LOCKED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (10, 'Account Unlocked', 'User account was unlocked and restored for authentication.', 'ACCOUNT_UNLOCKED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (11, 'User Created', 'New user account was created.', 'USER_CREATED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (12, 'User Updated', 'User account information was modified.', 'USER_UPDATED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (13, 'User Activated', 'User account was activated and permitted to access the system.', 'USER_ACTIVATED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (14, 'User Deactivated', 'User account was deactivated and prevented from accessing the system.', 'USER_DEACTIVATED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (15, 'User Deleted', 'User account was removed from active use in the system.', 'USER_DELETED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (16, 'Email Verified', 'Ownership of an authentication email address was successfully verified.', 'EMAIL_VERIFIED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (17, 'Verification Token Generated', 'Security token was generated for a verification or security-related workflow.', 'TOKEN_GENERATED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (18, 'Verification Token Used', 'Security token was successfully consumed.', 'TOKEN_USED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (19, 'Verification Token Expired', 'Security token expired before successful completion of its intended purpose.', 'TOKEN_EXPIRED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (20, 'OAuth Account Linked', 'External authentication provider account was linked to a user account.', 'OAUTH_LINKED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (21, 'OAuth Account Unlinked', 'External authentication provider account was removed from a user account.', 'OAUTH_UNLINKED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (22, 'Role Granted', 'Security role was assigned to a user.', 'ROLE_GRANTED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (23, 'Role Revoked', 'Security role was removed from a user.', 'ROLE_REVOKED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (24, 'Direct Right Granted', 'System right or privilege was granted directly to a user.', 'RIGHT_GRANTED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (25, 'Direct Right Revoked', 'System right or privilege was revoked directly from a user.', 'RIGHT_REVOKED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (26, 'Access Denied', 'User attempted an action without sufficient permissions.', 'ACCESS_DENIED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (27, 'User Setting Changed', 'User-specific preference or configuration was modified.', 'USER_SETTING_CHANGED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (28, 'System Setting Changed', 'Global system configuration was modified.', 'SYSTEM_SETTING_CHANGED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (29, 'Data Exported', 'User exported data from the system.', 'DATA_EXPORTED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (30, 'Suspicious Activity Detected', 'Potentially abnormal, risky, or suspicious activity was detected.', 'SUSPICIOUS_ACTIVITY') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (31, 'Document Signed', 'User completed a digital document signing operation.', 'DOCUMENT_SIGNED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (32, 'File Uploaded', 'User uploaded a document or file to the system.', 'FILE_UPLOADED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (33, 'File Deleted', 'User removed a document or file from the system.', 'FILE_DELETED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (34, 'API Access Granted', 'API credentials or integration access were issued or enabled.', 'API_ACCESS_GRANTED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (35, 'API Access Revoked', 'API credentials or integration access were revoked or disabled.', 'API_ACCESS_REVOKED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (36, 'Impersonation Started', 'Administrator began operating under another user''s context.', 'IMPERSONATION_STARTED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (37, 'Impersonation Ended', 'Administrator stopped operating under another user''s context.', 'IMPERSONATION_ENDED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (38, 'MFA Enabled', 'Multi-factor authentication was enabled for a user account.', 'MFA_ENABLED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (39, 'MFA Disabled', 'Multi-factor authentication was disabled for a user account.', 'MFA_DISABLED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (40, 'Account Verification Requested', 'Verification process for a user account was initiated.', 'ACCOUNT_VERIFICATION_REQUESTED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (41, 'Account Verification Completed', 'Verification process for a user account was completed successfully.', 'ACCOUNT_VERIFICATION_COMPLETED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (42, 'Security Question Updated', 'Security questions or account recovery information were updated.', 'SECURITY_QUESTION_UPDATED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (43, 'Terms Accepted', 'User accepted terms of use, policies, or agreements.', 'TERMS_ACCEPTED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (44, 'Privacy Consent Updated', 'User updated data privacy consent or related preferences.', 'PRIVACY_CONSENT_UPDATED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (45, 'Bulk User Import', 'User accounts were created or updated through a bulk import process.', 'USER_IMPORT') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (46, 'Bulk User Export', 'User information was exported through a bulk export operation.', 'USER_EXPORT') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (47, 'User Profile Viewed', 'User profile was viewed, typically by an authorized administrator or supervisor.', 'USER_PROFILE_VIEWED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (48, 'Failed Authorization Check', 'Operation failed due to authorization validation failure.', 'AUTHORIZATION_FAILURE') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (49, 'Account Automatically Deactivated', 'System automatically deactivated an account based on configured rules or policies.', 'AUTO_DEACTIVATION') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (50, 'Account Automatically Reactivated', 'System automatically restored an account based on configured rules or administrative policy.', 'AUTO_REACTIVATION') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (51, 'Session Created', 'New authenticated session was established.', 'SESSION_CREATED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (52, 'Session Revoked', 'Existing session was explicitly terminated before expiration.', 'SESSION_REVOKED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (53, 'Session Timeout', 'Session was terminated after exceeding inactivity or duration limits.', 'SESSION_TIMEOUT') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (54, 'Persistent Login Created', 'Persistent authentication session was created through a remember-me or similar mechanism.', 'PERSISTENT_LOGIN_CREATED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Event_Type` (`event_type`, `name`, `description`, `code`) VALUES (55, 'Logout All Sessions', 'User or administrator terminated all active sessions associated with an account.', 'ALL_SESSIONS_REVOKED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Status` (`status`, `name`, `description`, `code`) VALUES (0, 'Unknown', 'User status is unspecified.', 'UNKNOWN') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Status` (`status`, `name`, `description`, `code`) VALUES (1, 'Pending Verification', 'Account created but not yet verified.', 'PENDING_VERIFICATION') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Status` (`status`, `name`, `description`, `code`) VALUES (2, 'Active', 'User account is active and may authenticate.', 'ACTIVE') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Status` (`status`, `name`, `description`, `code`) VALUES (3, 'Locked', 'Account temporarily locked due to security policy.', 'LOCKED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Status` (`status`, `name`, `description`, `code`) VALUES (4, 'Suspended', 'Account suspended by an administrator.', 'SUSPENDED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Status` (`status`, `name`, `description`, `code`) VALUES (5, 'Inactive', 'Account is inactive and cannot authenticate.', 'INACTIVE') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Status` (`status`, `name`, `description`, `code`) VALUES (6, 'Archived', 'Historical account retained for record purposes.', 'ARCHIVED') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Type` (`user_type`, `name`, `description`, `code`) VALUES (0, 'Unknown', 'User type is unspecified or has not yet been determined.', 'UNKNOWN') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Type` (`user_type`, `name`, `description`, `code`) VALUES (1, 'External', 'User is not a regular employee of the organization. Examples include applicants, contractors, consultants, retirees, or other external parties requiring limited system access.', 'EXTERNAL') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_User_Type` (`user_type`, `name`, `description`, `code`) VALUES (2, 'Employee', 'User is recognized as an employee of the organization and may participate in regular HR processes.', 'EMPLOYEE') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `code`=VALUES(`code`);
INSERT INTO `ENUM_Weekday` (`weekday`, `name`, `code`, `description`) VALUES (1, 'Monday', 'MON', 'Monday.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Weekday` (`weekday`, `name`, `code`, `description`) VALUES (2, 'Tuesday', 'TUE', 'Tuesday.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Weekday` (`weekday`, `name`, `code`, `description`) VALUES (3, 'Wednesday', 'WED', 'Wednesday.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Weekday` (`weekday`, `name`, `code`, `description`) VALUES (4, 'Thursday', 'THU', 'Thursday.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Weekday` (`weekday`, `name`, `code`, `description`) VALUES (5, 'Friday', 'FRI', 'Friday.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Weekday` (`weekday`, `name`, `code`, `description`) VALUES (6, 'Saturday', 'SAT', 'Saturday.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Weekday` (`weekday`, `name`, `code`, `description`) VALUES (7, 'Sunday', 'SUN', 'Sunday.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `code`=VALUES(`code`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Workload_Status` (`workload_status`, `name`, `description`) VALUES (0, 'Ongoing', 'Work in progress.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Workload_Status` (`workload_status`, `name`, `description`) VALUES (1, 'Finished', 'Work finished.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Workload_Status` (`workload_status`, `name`, `description`) VALUES (2, 'Waiting for Action', 'Task finished but submitted for supervisor action') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Workload_Status` (`workload_status`, `name`, `description`) VALUES (3, 'Pending', 'Temporarily suspended for another task') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Workload_Status` (`workload_status`, `name`, `description`) VALUES (4, 'Transferred', 'Reassigned/delegated to another employee') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Workload_Status` (`workload_status`, `name`, `description`) VALUES (5, 'Cancelled', 'Work cancelled.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Workload_Type` (`workload_type`, `name`, `description`) VALUES (0, 'Recurring', 'Recurring workload.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Workload_Type` (`workload_type`, `name`, `description`) VALUES (1, 'Non-recurring', 'Non-recurring workload.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Year_Level_Completed` (`level_completed`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Year_Level_Completed` (`level_completed`, `name`, `description`) VALUES (1, '1st year', 'Completed 1st year.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Year_Level_Completed` (`level_completed`, `name`, `description`) VALUES (2, '2nd year', 'Completed 2nd year.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Year_Level_Completed` (`level_completed`, `name`, `description`) VALUES (3, '3rd year', 'Completed 3rd year.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Year_Level_Completed` (`level_completed`, `name`, `description`) VALUES (4, '4th year', 'Completed 4th year.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Year_Level_Completed` (`level_completed`, `name`, `description`) VALUES (5, '5th year', 'Completed 5th year.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (0, 'UNKNOWN', 'Unknown/Unspecified', NULL, NULL, NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (1, 'DOC', 'Microsoft Word Document', '.doc', 'application/msword', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (2, 'DOCX', 'Microsoft Word Document', '.docx', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (3, 'XLS', 'Microsoft Excel Workbook', '.xls', 'application/vnd.ms-excel', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (4, 'XLSX', 'Microsoft Excel Workbook', '.xlsx', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (5, 'PPT', 'Microsoft PowerPoint Presentation', '.ppt', 'application/vnd.ms-powerpoint', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (6, 'PPTX', 'Microsoft PowerPoint Presentation', '.pptx', 'application/vnd.openxmlformats-officedocument.presentationml.presentation', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (7, 'ODT', 'OpenDocument Text Document', '.odt', 'application/vnd.oasis.opendocument.text', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (8, 'ODS', 'OpenDocument Spreadsheet', '.ods', 'application/vnd.oasis.opendocument.spreadsheet', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (9, 'ODP', 'OpenDocument Presentation', '.odp', 'application/vnd.oasis.opendocument.presentation', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (10, 'ODG', 'OpenDocument Graphics', '.odg', 'application/vnd.oasis.opendocument.graphics', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (11, 'ODF', 'OpenDocument Formula', '.odf', 'application/vnd.oasis.opendocument.formula', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (12, 'PDF', 'Portable Document Format', '.pdf', 'application/pdf', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (13, 'PNG', 'Portable Network Graphics', '.png', 'image/png', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (14, 'JPEG', 'JPEG Image', '.jpg', 'image/jpeg', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (15, 'GIF', 'Graphics Interchange Format', '.gif', 'image/gif', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (16, 'BMP', 'Bitmap Image', '.bmp', 'image/bmp', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (17, 'WEBP', 'WebP Image', '.webp', 'image/webp', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (18, 'TXT', 'Text File', '.txt', 'text/plain', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (19, 'HTML', 'HTML Document', '.html', 'text/html', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (20, 'MP3', 'MP3 Audio', '.mp3', 'audio/mpeg', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (21, 'WAV', 'WAV Audio', '.wav', 'audio/wav', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (22, 'OGG', 'OGG Audio', '.ogg', 'audio/ogg', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (23, 'M4A', 'MPEG-4 Audio', '.m4a', 'audio/mp4', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (24, 'MP4', 'MP4 Video', '.mp4', 'video/mp4', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (25, 'MOV', 'QuickTime Video', '.mov', 'video/quicktime', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (26, 'AVI', 'AVI Video', '.avi', 'video/x-msvideo', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (27, 'MKV', 'Matroska Video', '.mkv', 'video/x-matroska', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `File_Format` (`file_formatId`, `code`, `name`, `extension`, `mime_string`, `description`) VALUES (28, 'WEBM', 'WebM Video', '.webm', 'video/webm', NULL) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `extension`=VALUES(`extension`), `mime_string`=VALUES(`mime_string`), `description`=VALUES(`description`);
INSERT INTO `Leave_Type` (`leave_typeId`, `leave_code`, `leave_name`, `description`, `is_paid`, `is_credit_bearing`, `is_convertible`, `max_days_per_year`, `requires_attachment`, `requires_medical_certificate`, `notice_days`, `allow_half_day`, `active`) VALUES (1, 'VL', 'Vacation Leave', 'Vacation leave for personal reasons', 1, 1, 1, 15.00, 0, 0, 5, 1, 1) ON DUPLICATE KEY UPDATE `leave_code`=VALUES(`leave_code`), `leave_name`=VALUES(`leave_name`), `description`=VALUES(`description`), `is_paid`=VALUES(`is_paid`), `is_credit_bearing`=VALUES(`is_credit_bearing`), `is_convertible`=VALUES(`is_convertible`), `max_days_per_year`=VALUES(`max_days_per_year`), `requires_attachment`=VALUES(`requires_attachment`), `requires_medical_certificate`=VALUES(`requires_medical_certificate`), `notice_days`=VALUES(`notice_days`), `allow_half_day`=VALUES(`allow_half_day`), `active`=VALUES(`active`);
INSERT INTO `Leave_Type` (`leave_typeId`, `leave_code`, `leave_name`, `description`, `is_paid`, `is_credit_bearing`, `is_convertible`, `max_days_per_year`, `requires_attachment`, `requires_medical_certificate`, `notice_days`, `allow_half_day`, `active`) VALUES (2, 'SL', 'Sick Leave', 'Sick leave for illness', 1, 1, 0, 15.00, 1, 1, 0, 1, 1) ON DUPLICATE KEY UPDATE `leave_code`=VALUES(`leave_code`), `leave_name`=VALUES(`leave_name`), `description`=VALUES(`description`), `is_paid`=VALUES(`is_paid`), `is_credit_bearing`=VALUES(`is_credit_bearing`), `is_convertible`=VALUES(`is_convertible`), `max_days_per_year`=VALUES(`max_days_per_year`), `requires_attachment`=VALUES(`requires_attachment`), `requires_medical_certificate`=VALUES(`requires_medical_certificate`), `notice_days`=VALUES(`notice_days`), `allow_half_day`=VALUES(`allow_half_day`), `active`=VALUES(`active`);
INSERT INTO `Leave_Type` (`leave_typeId`, `leave_code`, `leave_name`, `description`, `is_paid`, `is_credit_bearing`, `is_convertible`, `max_days_per_year`, `requires_attachment`, `requires_medical_certificate`, `notice_days`, `allow_half_day`, `active`) VALUES (3, 'PL', 'Paternity Leave', 'Paternity leave for married male employees', 1, 1, 0, 7.00, 1, 0, 0, 0, 1) ON DUPLICATE KEY UPDATE `leave_code`=VALUES(`leave_code`), `leave_name`=VALUES(`leave_name`), `description`=VALUES(`description`), `is_paid`=VALUES(`is_paid`), `is_credit_bearing`=VALUES(`is_credit_bearing`), `is_convertible`=VALUES(`is_convertible`), `max_days_per_year`=VALUES(`max_days_per_year`), `requires_attachment`=VALUES(`requires_attachment`), `requires_medical_certificate`=VALUES(`requires_medical_certificate`), `notice_days`=VALUES(`notice_days`), `allow_half_day`=VALUES(`allow_half_day`), `active`=VALUES(`active`);
INSERT INTO `Leave_Type` (`leave_typeId`, `leave_code`, `leave_name`, `description`, `is_paid`, `is_credit_bearing`, `is_convertible`, `max_days_per_year`, `requires_attachment`, `requires_medical_certificate`, `notice_days`, `allow_half_day`, `active`) VALUES (4, 'ML', 'Maternity Leave', 'Maternity leave for female employees', 1, 1, 0, 105.00, 1, 1, 0, 0, 1) ON DUPLICATE KEY UPDATE `leave_code`=VALUES(`leave_code`), `leave_name`=VALUES(`leave_name`), `description`=VALUES(`description`), `is_paid`=VALUES(`is_paid`), `is_credit_bearing`=VALUES(`is_credit_bearing`), `is_convertible`=VALUES(`is_convertible`), `max_days_per_year`=VALUES(`max_days_per_year`), `requires_attachment`=VALUES(`requires_attachment`), `requires_medical_certificate`=VALUES(`requires_medical_certificate`), `notice_days`=VALUES(`notice_days`), `allow_half_day`=VALUES(`allow_half_day`), `active`=VALUES(`active`);
INSERT INTO `Leave_Type` (`leave_typeId`, `leave_code`, `leave_name`, `description`, `is_paid`, `is_credit_bearing`, `is_convertible`, `max_days_per_year`, `requires_attachment`, `requires_medical_certificate`, `notice_days`, `allow_half_day`, `active`) VALUES (5, 'SL', 'Study Leave', 'Study leave for educational purposes', 1, 1, 0, 5.00, 1, 0, 5, 0, 1) ON DUPLICATE KEY UPDATE `leave_code`=VALUES(`leave_code`), `leave_name`=VALUES(`leave_name`), `description`=VALUES(`description`), `is_paid`=VALUES(`is_paid`), `is_credit_bearing`=VALUES(`is_credit_bearing`), `is_convertible`=VALUES(`is_convertible`), `max_days_per_year`=VALUES(`max_days_per_year`), `requires_attachment`=VALUES(`requires_attachment`), `requires_medical_certificate`=VALUES(`requires_medical_certificate`), `notice_days`=VALUES(`notice_days`), `allow_half_day`=VALUES(`allow_half_day`), `active`=VALUES(`active`);
INSERT INTO `Role` (`roleId`, `code`, `name`, `description`, `is_system`, `created_on`) VALUES (0, 'JOB_APPLICANT', 'Job Applicant', 'Default role for new external signups; least rights', 1, CURRENT_TIMESTAMP) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `description`=VALUES(`description`), `is_system`=VALUES(`is_system`), `created_on`=VALUES(`created_on`);
INSERT INTO `Role` (`roleId`, `code`, `name`, `description`, `is_system`, `created_on`) VALUES (1, 'EXT_USER', 'External User', 'Auxiliary personnel and verified externals', 1, CURRENT_TIMESTAMP) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `description`=VALUES(`description`), `is_system`=VALUES(`is_system`), `created_on`=VALUES(`created_on`);
INSERT INTO `Role` (`roleId`, `code`, `name`, `description`, `is_system`, `created_on`) VALUES (2, 'REG_EMP', 'Regular Employee', 'Employee with linked DepEd account', 1, CURRENT_TIMESTAMP) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `description`=VALUES(`description`), `is_system`=VALUES(`is_system`), `created_on`=VALUES(`created_on`);
INSERT INTO `Role` (`roleId`, `code`, `name`, `description`, `is_system`, `created_on`) VALUES (3, 'HRMO', 'Human Resource Management Officer', 'Human Resource Management Officer; full HRM + role assignment', 1, CURRENT_TIMESTAMP) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `description`=VALUES(`description`), `is_system`=VALUES(`is_system`), `created_on`=VALUES(`created_on`);
INSERT INTO `Role` (`roleId`, `code`, `name`, `description`, `is_system`, `created_on`) VALUES (4, 'SYS_ADMIN', 'System Administrator', 'ITO sysadmin; full rights including user linking', 1, CURRENT_TIMESTAMP) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `description`=VALUES(`description`), `is_system`=VALUES(`is_system`), `created_on`=VALUES(`created_on`);
INSERT INTO `Role` (`roleId`, `code`, `name`, `description`, `is_system`, `created_on`) VALUES (5, 'TOP_MGMT', 'Top Management', 'Primary access to Dashboard and Analytics tools; Approver of requests, documents, reports, and actions', 1, CURRENT_TIMESTAMP) ON DUPLICATE KEY UPDATE `code`=VALUES(`code`), `name`=VALUES(`name`), `description`=VALUES(`description`), `is_system`=VALUES(`is_system`), `created_on`=VALUES(`created_on`);
INSERT INTO `ENUM_Award_Type` (`award_type`, `name`, `description`, `cycle`) VALUES (0, 'Not specified', 'Not specified or unknown.', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `cycle`=VALUES(`cycle`);
INSERT INTO `ENUM_Award_Type` (`award_type`, `name`, `description`, `cycle`) VALUES (1, 'Academic', 'Academic award.', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `cycle`=VALUES(`cycle`);
INSERT INTO `ENUM_Award_Type` (`award_type`, `name`, `description`, `cycle`) VALUES (2, 'Non-academic', 'Non-academic award.', NULL) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `cycle`=VALUES(`cycle`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (0, 'Not specified', 'Not specified or unknown.', 0) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (1, 'Self-Management', 'Ability to manage oneself effectively.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (2, 'Professionalism and Ethics', 'Demonstrating professionalism and ethical conduct.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (3, 'Results Focus', 'Focusing on achieving quality results.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (4, 'Teamwork', 'Working effectively with others.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (5, 'Service Orientation', 'Focus on serving clients and the public.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (6, 'Innovation', 'Creating new ideas and improvements.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (7, 'Leading People', 'Leading and inspiring people.', 2) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (8, 'People Performance Management', 'Managing people''s performance.', 2) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (9, 'People Development', 'Developing people''s capabilities.', 2) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency` (`competency`, `name`, `description`, `competency_type`) VALUES (10, 'Gender Sensitivity', 'Respect for gender equality and inclusivity.', 1) ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `competency_type`=VALUES(`competency_type`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (0, NULL, 'Not specified', 'Not specified or unknown.', 0) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (1, 1, 'Sets personal needs, goals, and directions toward personal development.', 'Personal goals and direction.', 1) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (2, 2, 'Undertakes personal actions and behaviors that are clear and purposive and takes into account personal goals and values congruent to that of the organization.', 'Purposive personal actions.', 1) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (3, 3, 'Displays emotional maturity and enthusiasm for and is challenged by higher goals.', 'Emotional maturity and enthusiasm.', 1) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (4, 4, 'Prioritizes work tasks and schedules (through gantt charts, checklists, etc.) to achieve goals.', 'Work prioritization and scheduling.', 1) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (5, 5, 'Sets high quality, challenging, realistic goals for self and others.', 'Goal setting for self and others.', 1) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (6, 1, 'Demonstrates the values and behavior enshrined in the Norms of Conduct and Ethical Standards for public officials and employees (RA 6713)', 'Norms of conduct and ethical standards.', 2) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (7, 2, 'Practices ethical and professional behavior and conduct taking into account the impact of his/her actions and decisions on others.', 'Ethical professional behavior.', 2) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (8, 3, 'Maintains a professional image: being trustworthy, punctual, and regular in attendance, well-groomed and a good communicator.', 'Professional image and reliability.', 2) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (9, 4, 'Makes personal sacrifices (reporting to school on Saturdays and Holidays) to meet the organization''s needs.', 'Personal sacrifice for organizational needs.', 2) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (10, 5, 'Acts with a sense of urgency and responsibility to meet the organization''s needs, improve systems, and help others improve their effectiveness.', 'Urgency and responsibility at work.', 2) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (11, 1, 'Achieves results with optimal use of time and resources most of the time.', 'Results with optimal resource use.', 3) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (12, 2, 'Avoids rework, mistakes, and wastage through effective work methods by placing organizational needs before personal needs.', 'Avoiding rework and wastage.', 3) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (13, 3, 'Delivers error-free outputs most of the time by conforming to standard operating procedures correctly and consistently. Able to produce very satisfactory quality of work in terms of usefulness/acceptability and completeness with no supervision required.', 'Error-free outputs per SOPs.', 3) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (14, 4, 'Expresses desire to do better and drustration at waste or inefficiency. May focus on new or more precise ways of meeting goals set.', 'Desire to improve; efficiency focus.', 3) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (15, 5, 'Makes specific changes in the system or in own work methods to improve performance. Examples may include doing somethign better, faster, at a lower cost, more efficiently; or improving quality, customer satisfaction, morale, without setting any specific goal.', 'Improving work methods and systems.', 3) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (16, 1, 'Willingly does his/her share of responsibility.', 'Shared responsibility.', 4) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (17, 2, 'Promotes collaboration and removes barriers to teamwork and goal accomplishment across the organization.', 'Collaboration and teamwork support.', 4) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (18, 3, 'Applies negotiation principles in arriving at win-win agreements.', 'Win-win negotiation.', 4) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (19, 4, 'Drives consensus and team ownership of decisions.', 'Consensus and team ownership.', 4) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (20, 5, 'Works constructively and collaboratively with others and across organizations to accomplish organizational goals and objectives.', 'Constructive collaboration across organizations.', 4) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (21, 1, 'Can explain and articulate organizational directions, issues, and problems.', 'Articulating organizational directions and issues.', 5) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (22, 2, 'Takes personal responsibility for dealing with and/or correcting customer service issues and concerns.', 'Responsibility for customer service issues.', 5) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (23, 3, 'Initiates activities that promotes advocacy for men and women empowerment.', 'Advocacy for men and women empowerment.', 5) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (24, 4, 'Participates in updating of office vision, mission, mandates, and strategies based on DepEd strategies and directions.', 'Updating vision, mission, and strategies.', 5) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (25, 5, 'Develops and adopts service improvement programs through simplified procedures that will further enhance service delivery.', 'Service improvement programs.', 5) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (26, 1, 'Examines the root cause of problems and suggests effective solutions. Fosters new ideas, processes, and suggests better ways to do things (cost and/or operational efficiency).', 'Root-cause analysis and solutions.', 6) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (27, 2, 'Demonstrates an ability to think "beyond the box". Continuously focuses on improving personal productivity to create higher value and results.', 'Creative, beyond-the-box thinking.', 6) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (28, 3, 'Promotes a creative climate and inspires co-workers to develop original ideas or solutions.', 'Creative climate and original ideas.', 6) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (29, 4, 'Translates creative thinking into tangible changes and solutions that improve the work unit and organization.', 'Creative ideas into tangible solutions.', 6) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (30, 5, 'Uses ingenious methods to accomplish responsibilities. Demonstrates resourcefulness and the ability to succeed with minimal resources.', 'Resourcefulness at work.', 6) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (31, 1, 'Uses basic persuasion techniques in a discussion or presentation, e.g., staff mobilization, appeals to reason, and/or emotions, uses data and examples, visual aids.', 'Persuasion in discussions and presentations.', 7) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (32, 2, 'Persuades, convinces, or influences others in order to have a specific impact or effect.', 'Influencing others effectively.', 7) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (33, 3, '"Sets a good example"; is a credible and respected leader; and demonstrates desired behavior.', 'Leading by example.', 7) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (34, 4, 'Forwards personal, professional, and work unit needs and interests in an issue.', 'Advancing unit interests on issues.', 7) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (35, 5, 'Assumes a pivotal role in promoting the development of an inspiring, relevant vision for the organization and influences others to share ownership of DepEd goals in order to create an effective work environment.', 'Promoting an inspiring organizational vision.', 7) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (36, 1, 'Makes specific changes in the performance management system or in own work methods to improve performance (e.g., does something better, faster, at lower cost, more efficiently; improves quality, customer satisfaction, morale, revenues).', 'Improving performance management systems.', 8) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (37, 2, 'Sets performance standards and measures progress of employees based on office and department targets.', 'Setting standards and measuring progress.', 8) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (38, 3, 'Provides feedback and technical assistance such as coaching for performance improvement and action planning.', 'Feedback and coaching for improvement.', 8) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (39, 4, 'States performance expectations clearly and checks understanding and commitment.', 'Clear expectations and commitment.', 8) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (40, 5, 'Performs all the stages of results-based performance management system supported by evidence and required documents/forms.', 'Results-based performance management stages.', 8) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (41, 1, 'Improves the skills and effectiveness of individuals through employing a range of development strategies.', 'Improving skills through development strategies.', 9) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (42, 2, 'Facilitates workforce effectiveness through coaching and motivating/developing people within a work environment that promotes mutual trust and respect.', 'Coaching and motivating people.', 9) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (43, 3, 'Conceptualizes and implements learning interventions to meet identified training needs.', 'Learning interventions for training needs.', 9) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (44, 4, 'Does long-term coaching or training by arranging appropriate and helpful assignments, formal training, or other experiences for the purpose of supporting a person''s learning and development.', 'Long-term coaching and training assignments.', 9) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);
INSERT INTO `ENUM_Competency_Indicator` (`competency_indicator`, `competency_index`, `name`, `description`, `competency`) VALUES (45, 5, 'Cultivates a learning environment by structuring interactive experiences such as looking for future opportunities that are in support of achieving individual career goals.', 'Cultivating a learning environment.', 9) ON DUPLICATE KEY UPDATE `competency_index`=VALUES(`competency_index`), `name`=VALUES(`name`), `description`=VALUES(`description`), `competency`=VALUES(`competency`);

SET FOREIGN_KEY_CHECKS=1;
