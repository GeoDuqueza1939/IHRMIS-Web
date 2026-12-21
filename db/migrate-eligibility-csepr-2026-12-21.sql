-- Eligibility DBM abbreviation + CSEPR flag migration for the deployed
-- IHRMIS database (DBHOST).
-- Generated 2026-12-21 from .docsanddesign/DB-ERD.mwb (268 tables / 460 FKs).
-- Changes:
--   1) ENUM_Eligibility_Type.dbm_abbrev becomes nullable VARCHAR(10) NULL,
--      to accommodate eligibility types with no established DBM
--      abbreviation; existing '-' seed values become NULL.
--   2) Eligibility.is_csepr TINYINT(1) UNSIGNED NOT NULL DEFAULT 0 added —
--      flags CSC eligibility granted via the CS Eligibility Preference
--      Rating (CSEPR) program, which considers length of service.
-- Run in MySQL Workbench SQL Editor (Execute All), NOT File > Run SQL Script
-- (Workbench 8.0 Bug #106892). Idempotent apart from the ADD COLUMN
-- (which errors if re-run; check the PRE-CHECKS first).
--
-- PRE-CHECKS (inspect results before continuing):
--   SELECT dbm_abbrev, COUNT(*) FROM `ENUM_Eligibility_Type` GROUP BY dbm_abbrev;
--     -- expect '-' rows before this runs (NULLs after)
--   SHOW COLUMNS FROM `Eligibility` LIKE 'is_csepr';  -- expect empty before

USE `IHRMIS`;

ALTER TABLE `ENUM_Eligibility_Type`
  MODIFY `dbm_abbrev` VARCHAR(10) NULL COMMENT 'For use in DBM PSIPOP (RA 1080 has no field)';

UPDATE `ENUM_Eligibility_Type` SET `dbm_abbrev` = NULL WHERE `dbm_abbrev` = '-';

ALTER TABLE `Eligibility`
  ADD COLUMN `is_csepr` TINYINT(1) UNSIGNED NOT NULL DEFAULT 0
  COMMENT 'Identifies whether CSC eligibility was granted via the CS Eligibility Preference Rating (CSEPR) program, which considers length of service in the grant of eligibility';

-- POST-CHECKS:
--   SELECT eligibility_type, dbm_abbrev FROM `ENUM_Eligibility_Type`
--     ORDER BY eligibility_type;  -- expect dbm_abbrev NULL on all 7 rows
--   SHOW COLUMNS FROM `Eligibility` LIKE 'is_csepr';
--     -- expect tinyint(1) unsigned, NO, default 0
