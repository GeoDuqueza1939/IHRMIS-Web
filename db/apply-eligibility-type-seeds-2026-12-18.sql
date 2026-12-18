-- ENUM_Eligibility_Type marker seeds (model-first, then apply to live DBHOST).
-- Added 2026-12-18: the six range-base entries from the table comment
-- (100/101/500/501/600/1000) join the existing 0=None, made possible by
-- the eligibility_type widening to SMALLINT UNSIGNED. Idempotent
-- (INSERT ... ON DUPLICATE KEY UPDATE). Run in SQL Editor (Execute All),
-- NOT File > Run SQL Script (Workbench Bug #106892).
-- Verify after applying: SELECT * FROM `ENUM_Eligibility_Type`
-- ORDER BY eligibility_type;  -- expect 7 rows (0,100,101,500,501,600,1000)

USE `IHRMIS`;
SET FOREIGN_KEY_CHECKS=0;

INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (0, 'None', 'No eligibility requirement applies.', '-', '-') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (100, 'Career Sub-Professional Eligibility', 'First-level eligibility.', 'CS Sub-Pro', '-') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (101, 'Barangay Official Eligibility (CSC MC No. 13, s. 2012)', 'Special first-level eligibility under CSC MC No. 13, s. 2012.', 'Barangay Official', '-') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (500, 'Career Professional Eligibility', 'Second-level eligibility.', 'CS Pro', '-') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (501, 'Honor Graduate Eligibility', 'Special eligibility related to the second level.', 'Honor Graduate', '-') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (600, 'RA 1080', 'General RA 1080 classification.', 'RA 1080', '-') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);
INSERT INTO `ENUM_Eligibility_Type` (`eligibility_type`, `name`, `description`, `abbrev`, `dbm_abbrev`) VALUES (1000, 'Career Executive Service Eligibility', 'Career Executive Service eligibility.', 'CESE', '-') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`), `abbrev`=VALUES(`abbrev`), `dbm_abbrev`=VALUES(`dbm_abbrev`);

SET FOREIGN_KEY_CHECKS=1;
