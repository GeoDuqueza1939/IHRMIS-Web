-- Person.spouse_name semantics migration for the deployed IHRMIS
-- database (DBHOST).
-- Generated 2026-12-23 from .docsanddesign/DB-ERD.mwb (269 tables / 462 FKs).
-- spouse_name holds the husband's surname and is set only for women whose
-- civil status is Married or Widow/Widower (women retain their maiden
-- middle and family names; Philippine law allows married women to keep
-- using their maiden surname in daily life, and divorced women are
-- treated like single for this field in this model). Also adds the model
-- column comment documenting the rule.
-- Run in MySQL Workbench SQL Editor (Execute All), NOT File > Run SQL Script
-- (Workbench 8.0 Bug #106892). Idempotent: safe to re-run.
--
-- PRE-CHECKS (inspect results before continuing):
--   SELECT sex, civil_status, COUNT(*) FROM `Person`
--     WHERE `spouse_name` IS NOT NULL GROUP BY sex, civil_status;
--     -- expect rows for men / single / divorced / unspecified to be nulled below

USE `IHRMIS`;

ALTER TABLE `Person`
  MODIFY `spouse_name` VARCHAR(100) NULL
  COMMENT 'Last name of spouse; only for women who are married or widowed (civil status Married or Widow/Widower). Women retain their maiden middle and family names.';

-- Only women with civil status Married (2) or Widow/Widower (4) may carry it.
UPDATE `Person` SET `spouse_name` = NULL
 WHERE NOT (`sex` = 2 AND `civil_status` IN (2, 4));

-- Reduce remaining values to the husband's surname (last token).
UPDATE `Person` SET `spouse_name` = SUBSTRING_INDEX(TRIM(`spouse_name`), ' ', -1)
 WHERE `spouse_name` IS NOT NULL;

-- POST-CHECKS:
--   SELECT COUNT(*) FROM `Person` WHERE `spouse_name` IS NOT NULL
--     AND NOT (`sex` = 2 AND `civil_status` IN (2, 4));   -- expect 0
--   SELECT family_name, spouse_name FROM `Person`
--     WHERE `spouse_name` IS NOT NULL LIMIT 10;           -- maiden family_name + husband surname
