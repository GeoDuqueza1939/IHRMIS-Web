-- Eligibility_Type_Resource junction migration for the deployed IHRMIS
-- database (DBHOST).
-- Generated 2026-12-21 from .docsanddesign/DB-ERD.mwb (268 -> 269 tables,
-- 460 -> 462 FKs). Many-to-many link between ENUM_Eligibility_Type and
-- Resource (issuances/documents supporting an eligibility type), with a
-- surrogate PK, a unique (eligibility_type, resourceId) pair, and CASCADE
-- on both FKs (delete/update). Figured on the IHRMIS diagram.
-- Run in MySQL Workbench SQL Editor (Execute All), NOT File > Run SQL Script
-- (Workbench 8.0 Bug #106892). CONSTRAINED by the two FK parents existing
-- (ENUM_Eligibility_Type, Resource) — creates no rows.
--
-- PRE-CHECKS (inspect results before continuing):
--   SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES
--     WHERE TABLE_SCHEMA='IHRMIS' AND TABLE_NAME='Eligibility_Type_Resource';
--     -- expect 0 before this runs

USE `IHRMIS`;
SET FOREIGN_KEY_CHECKS=0;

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

SET FOREIGN_KEY_CHECKS=1;

-- POST-CHECKS:
--   SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES
--     WHERE TABLE_SCHEMA='IHRMIS' AND TABLE_NAME='Eligibility_Type_Resource';
--     -- expect 1
--   SELECT constraint_name, delete_rule, update_rule FROM
--     INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
--     WHERE CONSTRAINT_SCHEMA='IHRMIS'
--       AND TABLE_NAME='Eligibility_Type_Resource';
--     -- expect CASCADE/CASCADE on both FKs
