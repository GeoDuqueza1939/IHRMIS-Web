-- THOTH transport modeling migration for the deployed IHRMIS DB (DBHOST).
-- From the 267-table SESHAT schema to 268 tables / 460 FKs.
-- Run in MySQL Workbench SQL Editor (Execute All), NOT File > Run SQL Script
-- (Workbench Bug #106892).

USE `IHRMIS`;
SET FOREIGN_KEY_CHECKS=0;
SET SESSION sql_mode = CONCAT(@@SESSION.sql_mode, ',NO_AUTO_VALUE_ON_ZERO');

-- 1) New lookup table + seeds
CREATE TABLE `ENUM_File_Transport_Type` (
  `file_transport_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`file_transport_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

INSERT INTO `ENUM_File_Transport_Type` (`file_transport_type`, `name`, `description`) VALUES (0, 'Not specified', 'Transport unknown, not applicable, or unavailable in migrated records.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_File_Transport_Type` (`file_transport_type`, `name`, `description`) VALUES (1, 'Local', 'Direct filesystem access on the application host.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_File_Transport_Type` (`file_transport_type`, `name`, `description`) VALUES (2, 'SMB/CIFS', 'Transfer through an SMB network file-sharing connection.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_File_Transport_Type` (`file_transport_type`, `name`, `description`) VALUES (3, 'SFTP', 'Transfer through the SSH File Transfer Protocol.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_File_Transport_Type` (`file_transport_type`, `name`, `description`) VALUES (4, 'SSH/SCP', 'Transfer through the approved SSH-based file-handling mechanism.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);

-- Map legacy VARCHAR backend names to transport ids before retyping:
UPDATE `Resource` SET `storage_backend` = CASE `storage_backend`
  WHEN 'local' THEN '1' WHEN 'smb' THEN '2' WHEN 'sftp' THEN '3' WHEN 'ssh' THEN '4'
  ELSE NULL END WHERE `storage_backend` IS NOT NULL;
UPDATE `Resource_History` SET `storage_backend` = CASE `storage_backend`
  WHEN 'local' THEN '1' WHEN 'smb' THEN '2' WHEN 'sftp' THEN '3' WHEN 'ssh' THEN '4'
  ELSE NULL END WHERE `storage_backend` IS NOT NULL;
UPDATE `Resource_Storage_Operation` SET `storage_backend` = CASE `storage_backend`
  WHEN 'local' THEN '1' WHEN 'smb' THEN '2' WHEN 'sftp' THEN '3' WHEN 'ssh' THEN '4'
  ELSE NULL END WHERE `storage_backend` IS NOT NULL;

-- 2) Rename + retype to the ENUM-backed transport_used
ALTER TABLE `Resource` CHANGE COLUMN `storage_backend` `transport_used` TINYINT UNSIGNED NULL;
ALTER TABLE `Resource_History` CHANGE COLUMN `storage_backend` `transport_used` TINYINT UNSIGNED NULL;
ALTER TABLE `Resource_Storage_Operation` CHANGE COLUMN `storage_backend` `transport_used` TINYINT UNSIGNED NULL;

-- 3) FKs to ENUM_File_Transport_Type
ALTER TABLE `Resource`
  ADD CONSTRAINT `fk_Resource_ENUM_File_Transport_Type1` FOREIGN KEY (`transport_used`)
  REFERENCES `ENUM_File_Transport_Type` (`file_transport_type`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Resource_History`
  ADD CONSTRAINT `fk_Resource_History_ENUM_File_Transport_Type1` FOREIGN KEY (`transport_used`)
  REFERENCES `ENUM_File_Transport_Type` (`file_transport_type`) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE `Resource_Storage_Operation`
  ADD CONSTRAINT `fk_Resource_Storage_Operation_ENUM_File_Transport_Type1` FOREIGN KEY (`transport_used`)
  REFERENCES `ENUM_File_Transport_Type` (`file_transport_type`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- 4) Orphan/staging cleanup ops may exist without a Resource row
ALTER TABLE `Resource_Storage_Operation` MODIFY COLUMN `resourceId` BIGINT UNSIGNED NULL;

SET FOREIGN_KEY_CHECKS=1;

-- Post-checks (expected): tables=268, fks=460, ENUM_File_Transport_Type rows=5
-- SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA='IHRMIS';
-- SELECT COUNT(*) FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS WHERE CONSTRAINT_SCHEMA='IHRMIS';
