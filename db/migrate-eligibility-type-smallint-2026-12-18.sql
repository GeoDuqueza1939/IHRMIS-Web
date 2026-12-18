-- Eligibility type widening migration for the deployed IHRMIS database (DBHOST).
-- Generated 2026-12-18 from .docsanddesign/DB-ERD.mwb (268 tables / 460 FKs).
-- Widens ENUM_Eligibility_Type.eligibility_type and its FK column
-- Eligibility.eligibility_type from TINYINT UNSIGNED to SMALLINT UNSIGNED,
-- to accommodate eligibility codes beyond 255 in the EmRE fictional dataset.
-- Run in MySQL Workbench SQL Editor (Execute All), NOT File > Run SQL Script
-- (Workbench 8.0 Bug #106892). One-time migration: do not re-run after applying.
--
-- PRE-CHECKS (inspect results before continuing):
--   SELECT eligibility_type FROM ENUM_Eligibility_Type;  -- expect only 0
--   SELECT COUNT(*) FROM Eligibility;                    -- expect rows intact
--   SELECT column_type FROM INFORMATION_SCHEMA.COLUMNS
--     WHERE TABLE_SCHEMA='IHRMIS' AND COLUMN_NAME='eligibility_type';
--     -- expect tinyint(3) unsigned on both tables before this runs

USE `IHRMIS`;
SET FOREIGN_KEY_CHECKS=0;

-- The FK must be dropped first: MariaDB refuses to retype a column that is
-- used in a foreign key constraint (error 1833).
ALTER TABLE `Eligibility` DROP FOREIGN KEY `fk_Eligibility_ENUM_Eligibility_Type1`;

ALTER TABLE `ENUM_Eligibility_Type`
  MODIFY `eligibility_type` SMALLINT UNSIGNED NOT NULL;

ALTER TABLE `Eligibility`
  MODIFY `eligibility_type` SMALLINT UNSIGNED NOT NULL DEFAULT 0;

-- ON DELETE is RESTRICT in the model. The clause is omitted here because
-- MariaDB's default delete rule is RESTRICT, while spelling RESTRICT out in
-- an ALTER ... ADD CONSTRAINT normalizes to NO ACTION in the catalog.
ALTER TABLE `Eligibility`
  ADD CONSTRAINT `fk_Eligibility_ENUM_Eligibility_Type1`
  FOREIGN KEY (`eligibility_type`) REFERENCES `ENUM_Eligibility_Type` (`eligibility_type`)
  ON UPDATE CASCADE;

SET FOREIGN_KEY_CHECKS=1;

-- POST-CHECKS:
--   SELECT table_name, column_type, column_default FROM INFORMATION_SCHEMA.COLUMNS
--     WHERE TABLE_SCHEMA='IHRMIS' AND COLUMN_NAME='eligibility_type' ORDER BY table_name;
--     -- expect smallint(5) unsigned on both tables; Eligibility default 0
--   SELECT delete_rule, update_rule FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
--     WHERE CONSTRAINT_SCHEMA='IHRMIS' AND CONSTRAINT_NAME='fk_Eligibility_ENUM_Eligibility_Type1';
--     -- expect RESTRICT / CASCADE
