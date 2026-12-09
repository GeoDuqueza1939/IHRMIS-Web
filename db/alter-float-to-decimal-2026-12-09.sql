-- FLOAT -> DECIMAL(18,4) conversion for the deployed test database.
-- Generated from the finalized model (.docsanddesign/DB-ERD.mwb) after
-- converting all 65 FLOAT columns (52 UNSIGNED preserved, 13 signed).
-- Run in MySQL Workbench against the `IHRMIS` database, then verify.
-- NOTE: open this file in the SQL Editor (File > Open SQL Script) and
-- Execute All. Do NOT use File > Run SQL Script: that wizard crashes in
-- Workbench 8.0 with "'>' not supported between 'NoneType' and 'int'"
-- (MySQL Bug #106892, legacy reporter bug, unrelated to script content).
--   SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
--    WHERE TABLE_SCHEMA='IHRMIS' AND DATA_TYPE='float';  -- expect 0

USE `IHRMIS`;
SET FOREIGN_KEY_CHECKS=0;

-- Applicant_Score
ALTER TABLE `Applicant_Score` MODIFY COLUMN `final_score` DECIMAL(18,4) NULL COMMENT 'Required for finalized CAR';
ALTER TABLE `Applicant_Score` MODIFY COLUMN `max` DECIMAL(18,4) NULL COMMENT 'Ignores max in criterion of this is defined';
ALTER TABLE `Applicant_Score` MODIFY COLUMN `raw_score` DECIMAL(18,4) NULL;

-- Billing_Detail
ALTER TABLE `Billing_Detail` MODIFY COLUMN `amount` DECIMAL(18,4) UNSIGNED NOT NULL;

-- Criterion
ALTER TABLE `Criterion` MODIFY COLUMN `ceiling` DECIMAL(18,4) NULL;
ALTER TABLE `Criterion` MODIFY COLUMN `item_score` DECIMAL(18,4) NULL COMMENT 'If criteria item has a fixed score if selected.';
ALTER TABLE `Criterion` MODIFY COLUMN `max` DECIMAL(18,4) NULL;
ALTER TABLE `Criterion` MODIFY COLUMN `min` DECIMAL(18,4) NULL;
ALTER TABLE `Criterion` MODIFY COLUMN `weight` DECIMAL(18,4) NULL;

-- ENUM_PPST_Indicator / ENUM_PPST_Strand (FK pair: drop FK, convert
-- both columns, re-add FK — MODIFY on an FK column fails with ERROR 1832
-- even with FOREIGN_KEY_CHECKS=0)
ALTER TABLE `ENUM_PPST_Indicator` DROP FOREIGN KEY `fk_ENUM_PPST_Indicator_ENUM_PPST_Strand1`;
ALTER TABLE `ENUM_PPST_Indicator` MODIFY COLUMN `ppst_strand` DECIMAL(18,4) UNSIGNED NOT NULL;
ALTER TABLE `ENUM_PPST_Strand` MODIFY COLUMN `ppst_strand` DECIMAL(18,4) UNSIGNED NOT NULL;
ALTER TABLE `ENUM_PPST_Indicator` ADD CONSTRAINT `fk_ENUM_PPST_Indicator_ENUM_PPST_Strand1`
  FOREIGN KEY (`ppst_strand`) REFERENCES `ENUM_PPST_Strand` (`ppst_strand`)
  ON DELETE RESTRICT ON UPDATE CASCADE;

-- Eligibility
ALTER TABLE `Eligibility` MODIFY COLUMN `rating` DECIMAL(18,4) UNSIGNED NULL;

-- Employee_Entitlement
ALTER TABLE `Employee_Entitlement` MODIFY COLUMN `fixed_amount_override` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE `Employee_Entitlement` MODIFY COLUMN `rate_override` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;

-- Employee_Voluntary_Deduction
ALTER TABLE `Employee_Voluntary_Deduction` MODIFY COLUMN `amount` DECIMAL(18,4) UNSIGNED NOT NULL;

-- LD_Program_Proceeding
ALTER TABLE `LD_Program_Proceeding` MODIFY COLUMN `duration` DECIMAL(18,4) UNSIGNED NULL COMMENT 'If specified, this will be the target duration';

-- Nominee_Score
ALTER TABLE `Nominee_Score` MODIFY COLUMN `final_score` DECIMAL(18,4) NULL COMMENT 'Required for finalized CAR';
ALTER TABLE `Nominee_Score` MODIFY COLUMN `max` DECIMAL(18,4) NULL COMMENT 'Ignores max in criterion of this is defined';
ALTER TABLE `Nominee_Score` MODIFY COLUMN `raw_score` DECIMAL(18,4) NULL;

-- Payee_Attendance
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `absent_days` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `actual_work_days` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Non-overtime work units';
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `equivalent_hours_worked` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Authorized non-overtime hours';
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `expected_work_days` DECIMAL(18,4) UNSIGNED NOT NULL;
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `late_minutes` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `leave_with_pay_days` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Days of availed authorized leave';
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `leave_without_pay_days` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Absence is still with permission or notification, but with no approval';
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `night_shift_hours` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `overtime_hours` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `regular_holiday_workdays` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `regular_holiday_workdays_OT` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `special_holiday_workdays` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `special_holiday_workdays_OT` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE `Payee_Attendance` MODIFY COLUMN `undertime_minutes` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;

-- Payroll_Calculation_Audit
ALTER TABLE `Payroll_Calculation_Audit` MODIFY COLUMN `result_amount` DECIMAL(18,4) NOT NULL;

-- Payroll_Component_Version
ALTER TABLE `Payroll_Component_Version` MODIFY COLUMN `base_amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Base amount to be used as multiplicand to the percentage rate; Leave as zero (0) if base amount is variable but has a definite source (identify source in base_amount_source)';
ALTER TABLE `Payroll_Component_Version` MODIFY COLUMN `ceiling_amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Result amount shall be compared to this before recording to payroll item';
ALTER TABLE `Payroll_Component_Version` MODIFY COLUMN `fixed_amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Fixed default value defined in tables, policies, or legal bases; leave as zero (0) if computed from other amounts';
ALTER TABLE `Payroll_Component_Version` MODIFY COLUMN `percentage_rate` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'System should automatically use 100% for salary/wage (from Salary table)';
ALTER TABLE `Payroll_Component_Version` MODIFY COLUMN `tax_threshold` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Zero (0)/no threshold means full amount is taxable. To date, 90,000.00 is the annual threshold for taxable bonuses and incentives. Not applicable if taxable flag is FALSE.';

-- Payroll_Disbursement
ALTER TABLE `Payroll_Disbursement` MODIFY COLUMN `amount` DECIMAL(18,4) UNSIGNED NOT NULL;

-- Payroll_Item
ALTER TABLE `Payroll_Item` MODIFY COLUMN `amount` DECIMAL(18,4) UNSIGNED NOT NULL;
ALTER TABLE `Payroll_Item` MODIFY COLUMN `base_amount` DECIMAL(18,4) UNSIGNED NOT NULL;
ALTER TABLE `Payroll_Item` MODIFY COLUMN `fixed_amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Fixed default value defined in tables, policies, or legal bases; leave as zero (0) if computed from other amounts';
ALTER TABLE `Payroll_Item` MODIFY COLUMN `quantity` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 1 COMMENT 'May specify number of hours, months, year, etc. Default is 1';
ALTER TABLE `Payroll_Item` MODIFY COLUMN `rate` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 1 COMMENT 'Default is 100% of base amount';
ALTER TABLE `Payroll_Item` MODIFY COLUMN `taxable_amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;

-- Payroll_Payee
ALTER TABLE `Payroll_Payee` MODIFY COLUMN `gross_pay` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Includes basic pay, OT pay, allowances, and incentives';
ALTER TABLE `Payroll_Payee` MODIFY COLUMN `net_pay` DECIMAL(18,4) NOT NULL;
ALTER TABLE `Payroll_Payee` MODIFY COLUMN `total_deductions` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;
ALTER TABLE `Payroll_Payee` MODIFY COLUMN `total_employer_contributions` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;

-- Person
ALTER TABLE `Person` MODIFY COLUMN `height` DECIMAL(18,4) UNSIGNED NULL;
ALTER TABLE `Person` MODIFY COLUMN `weight` DECIMAL(18,4) UNSIGNED NULL;

-- Position_QS
ALTER TABLE `Position_QS` MODIFY COLUMN `qs_level` DECIMAL(18,4) UNSIGNED NOT NULL COMMENT 'May refer to: * Education level attained (incremental) * Hours of relevant training * Years of relevant experience * Eligibility id';

-- Remittance_Detail
ALTER TABLE `Remittance_Detail` MODIFY COLUMN `amount` DECIMAL(18,4) UNSIGNED NOT NULL;

-- Remittance_Reconciliation
ALTER TABLE `Remittance_Reconciliation` MODIFY COLUMN `expected_amount` DECIMAL(18,4) UNSIGNED NOT NULL COMMENT 'Total from remittance';
ALTER TABLE `Remittance_Reconciliation` MODIFY COLUMN `settled_amount` DECIMAL(18,4) UNSIGNED NOT NULL COMMENT 'Total from disbursement';
ALTER TABLE `Remittance_Reconciliation` MODIFY COLUMN `variance_amount` DECIMAL(18,4) UNSIGNED NOT NULL;

-- Salary
ALTER TABLE `Salary` MODIFY COLUMN `amount` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0;

-- Schedule_Entry
ALTER TABLE `Schedule_Entry` MODIFY COLUMN `paid_break_minutes` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 30 COMMENT 'Minutes alloted for paid break times; Counted as work time; Will be ignored for rest days';
ALTER TABLE `Schedule_Entry` MODIFY COLUMN `unpaid_break_minutes` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Minutes alloted for unpaid break times; Not counted as work time; Will be ignored for rest days';
ALTER TABLE `Schedule_Entry` MODIFY COLUMN `work_minutes` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 480 COMMENT 'Minutes that should be alloted to work; 480-minute default, equivalent to 8 hours; Will be ignored for rest days';

-- Training
ALTER TABLE `Training` MODIFY COLUMN `cpd_units_earned` DECIMAL(18,4) UNSIGNED NULL;
ALTER TABLE `Training` MODIFY COLUMN `duration` DECIMAL(18,4) UNSIGNED NULL COMMENT 'API should compute duration if start_date and end_date are provided using an 8 hours of training per day standard. It is recommended to always supply this data using the actual traiining certification.';

-- Voluntary_Work
ALTER TABLE `Voluntary_Work` MODIFY COLUMN `number_of_hours` DECIMAL(18,4) UNSIGNED NOT NULL COMMENT 'If unfinished, will use date of signing for end_date in reconning the number of hours. This shall not be automatically calculated';

-- Workload_Transaction
ALTER TABLE `Workload_Transaction` MODIFY COLUMN `result_value` DECIMAL(18,4) UNSIGNED NOT NULL DEFAULT 0 COMMENT 'Capture measurable output';

SET FOREIGN_KEY_CHECKS=1;
