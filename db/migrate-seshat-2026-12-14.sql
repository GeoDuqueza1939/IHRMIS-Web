-- SESHAT model migration for the deployed IHRMIS database (DBHOST).
-- Generated 2026-12-14 from .docsanddesign/DB-ERD.mwb (267 tables / 457 FKs).
-- Run in MySQL Workbench SQL Editor (Execute All), NOT File > Run SQL Script
-- (Workbench 8.0 Bug #106892).
--
-- PRE-CHECKS (inspect results before continuing):
--   SELECT COUNT(*) FROM `Document_Request_History`;  -- rows get mapped
--   SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES
--     WHERE TABLE_SCHEMA='IHRMIS' AND TABLE_NAME IN
--     ('Resource_History','Resource_Storage_Operation'); -- expect 0
--   SHOW COLUMNS FROM `Resource` LIKE 'checksum_sha256';  -- expect empty

USE `IHRMIS`;
SET FOREIGN_KEY_CHECKS=0;
SET SESSION sql_mode = CONCAT(@@SESSION.sql_mode, ',NO_AUTO_VALUE_ON_ZERO');

-- =====================================================================
-- 1) New ENUM tables + seed rows
-- =====================================================================

CREATE TABLE `ENUM_Res_History_Action` (
  `resource_history_action` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`resource_history_action`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (1, 'Created', 'Resource created.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (2, 'Metadata Updated', 'Resource metadata updated.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (3, 'Content Replaced', 'Stored content replaced; the previous copy is retained as fallback.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (4, 'Archived', 'Resource archived (logically deleted).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (5, 'Restored', 'Archived resource restored.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (6, 'Purged', 'Resource bytes and metadata permanently removed.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_History_Action` (`resource_history_action`, `name`, `description`) VALUES (7, 'Content Reverted', 'Content reverted to the retained fallback copy.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);

CREATE TABLE `ENUM_Storage_Operation_Type` (
  `operation_type` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`operation_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

INSERT INTO `ENUM_Storage_Operation_Type` (`operation_type`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Type` (`operation_type`, `name`, `description`) VALUES (1, 'Delete Fallback', 'Delete a superseded fallback object.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Type` (`operation_type`, `name`, `description`) VALUES (2, 'Delete Orphan', 'Delete an unreferenced stored object.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Type` (`operation_type`, `name`, `description`) VALUES (3, 'Verify', 'Verify a stored object against its checksum.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Type` (`operation_type`, `name`, `description`) VALUES (4, 'Reconcile', 'Reconcile storage contents against database references.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);

CREATE TABLE `ENUM_Storage_Operation_Status` (
  `status` TINYINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) NOT NULL,
  `description` LONGTEXT NULL,
  PRIMARY KEY (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci;

INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (0, 'Not specified', 'Not specified or unknown.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (1, 'Pending', 'Awaiting processing.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (2, 'In Progress', 'Currently being processed.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (3, 'Completed', 'Completed successfully.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (4, 'Failed', 'Failed; may be retried.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Storage_Operation_Status` (`status`, `name`, `description`) VALUES (5, 'Abandoned', 'Abandoned after retries or manual intervention.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);

-- =====================================================================
-- 2) New SESHAT tables (FKs to Resource/User/ENUMs all exist by now)
-- =====================================================================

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
  `storage_backend` VARCHAR(50) NULL,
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
  CONSTRAINT `fk_Resource_History_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_History_ENUM_Res_History_Action1` FOREIGN KEY (`resource_history_action`) REFERENCES `ENUM_Res_History_Action` (`resource_history_action`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_History_User1` FOREIGN KEY (`changed_by`) REFERENCES `User` (`userId`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Immutable metadata snapshots of Resource changes; fallback_* fields are operational storage state maintained by the SESHAT storage worker.';

CREATE TABLE `Resource_Storage_Operation` (
  `operationId` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `resourceId` BIGINT UNSIGNED NOT NULL,
  `storage_backend` VARCHAR(50) NULL,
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
  CONSTRAINT `fk_Resource_Storage_Operation_Resource1` FOREIGN KEY (`resourceId`) REFERENCES `Resource` (`resourceId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_Storage_Operation_ENUM_Storage_Operation_Type1` FOREIGN KEY (`operation_type`) REFERENCES `ENUM_Storage_Operation_Type` (`operation_type`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Resource_Storage_Operation_ENUM_Storage_Operation_Status1` FOREIGN KEY (`status`) REFERENCES `ENUM_Storage_Operation_Status` (`status`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_general_ci COMMENT='Persistent queue for deferred storage operations (fallback/orphan cleanup, verification, reconciliation) so remote-storage work survives crashes.';

-- =====================================================================
-- 3) Resource: new lifecycle/integrity columns + FKs
-- =====================================================================
ALTER TABLE `Resource`
  ADD COLUMN `checksum_sha256` CHAR(64) NULL COMMENT 'SHA-256 of stored bytes; integrity/backup verification',
  ADD COLUMN `storage_backend` VARCHAR(50) NULL COMMENT 'Storage driver holding the current object: local, smb, sftp, ssh',
  ADD COLUMN `deleted_on` DATETIME NULL COMMENT 'Logical deletion; bytes retained until authorized purge',
  ADD COLUMN `deleted_by` BIGINT UNSIGNED NULL,
  ADD COLUMN `updated_on` DATETIME NULL,
  ADD COLUMN `updated_by` BIGINT UNSIGNED NULL;
ALTER TABLE `Resource`
  ADD CONSTRAINT `fk_Resource_User2` FOREIGN KEY (`deleted_by`) REFERENCES `User` (`userId`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_Resource_User3` FOREIGN KEY (`updated_by`) REFERENCES `User` (`userId`) ON DELETE RESTRICT ON UPDATE CASCADE;

-- =====================================================================
-- 4) Document_Request_History: Employee(empno) actor -> User(userId)
--    Data-preserving: old empno values are mapped through
--    Employee.personId -> User.personId before the old column is dropped.
-- =====================================================================
ALTER TABLE `Document_Request_History`
  DROP FOREIGN KEY `fk_Document_Request_History_Employee1`;
ALTER TABLE `Document_Request_History`
  DROP INDEX `fk_Document_Request_History_Employee1_idx`;
ALTER TABLE `Document_Request_History`
  ADD COLUMN `acted_by_userId` BIGINT UNSIGNED NULL AFTER `document_request_action`;
UPDATE `Document_Request_History` h
  JOIN `Employee` e ON e.`empno` = h.`processed_by`
  JOIN `User` u ON u.`personId` = e.`personId`
   SET h.`acted_by_userId` = u.`userId`;
-- Rows that could not be mapped (inspect; they become NULL actors):
SELECT h.`doc_req_histId`, h.`processed_by`
  FROM `Document_Request_History` h
 WHERE h.`processed_by` IS NOT NULL AND h.`acted_by_userId` IS NULL;
ALTER TABLE `Document_Request_History` DROP COLUMN `processed_by`;
ALTER TABLE `Document_Request_History`
  CHANGE COLUMN `acted_by_userId` `acted_by` BIGINT UNSIGNED NULL,
  CHANGE COLUMN `processed_on` `acted_on` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE `Document_Request_History`
  ADD CONSTRAINT `fk_Document_Request_History_User1` FOREIGN KEY (`acted_by`)
  REFERENCES `User` (`userId`) ON DELETE RESTRICT ON UPDATE CASCADE;

SET FOREIGN_KEY_CHECKS=1;

-- =====================================================================
-- 5) POST-CHECKS (expected values in comments)
-- =====================================================================
-- SELECT COUNT(*) FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_SCHEMA='IHRMIS';               -- 267
-- SELECT COUNT(*) FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS WHERE CONSTRAINT_SCHEMA='IHRMIS'; -- 457
-- SELECT COUNT(*) FROM ENUM_Res_History_Action;      -- 8
-- SELECT COUNT(*) FROM ENUM_Storage_Operation_Type;  -- 5
-- SELECT COUNT(*) FROM ENUM_Storage_Operation_Status;-- 6
-- SHOW COLUMNS FROM Document_Request_History LIKE 'acted%';

