-- Incumbency.org_unit_name migration for the deployed IHRMIS database (DBHOST).
-- Generated 2026-12-23 from .docsanddesign/DB-ERD.mwb (269 tables / 462 FKs).
-- Adds a nullable free-text office/unit name for uploaded historical
-- incumbency records that lack Plantilla item number data (the school or
-- main office unit cannot otherwise be resolved for such rows).
-- Run in MySQL Workbench SQL Editor (Execute All), NOT File > Run SQL Script
-- (Workbench 8.0 Bug #106892). One-time migration: do not re-run after applying.
--
-- PRE-CHECKS (inspect results before continuing):
--   SHOW COLUMNS FROM `Incumbency` LIKE 'org_unit_name';  -- expect empty before

USE `IHRMIS`;

ALTER TABLE `Incumbency`
  ADD COLUMN `org_unit_name` VARCHAR(255) NULL
  COMMENT 'Name of the school or main office unit for uploaded historical records that lack Plantilla item number data; ignored when a plantilla item is referenced.';

-- POST-CHECKS:
--   SHOW COLUMNS FROM `Incumbency` LIKE 'org_unit_name';
--     -- expect varchar(255), NULL, no default
