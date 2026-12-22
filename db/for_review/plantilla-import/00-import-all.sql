-- =====================================================================
-- IHRMIS fictional plantilla fixtures (consolidated)
-- Generated 2026-12-22 patterned on PSIPOP-2025-SAMPLE.xlsx plantilla
-- data (structure only — no actual item numbers or incumbent data).
-- Item numbers: FICT-DECSB-<family><rank>-<serial>-2026 (OSEC- replaced).
-- Prerequisites: current schema + cleaned reference bundle imported
-- (positions incl. School Principal titles, organizations); FK checks on.
-- Idempotent: safe to re-run. Expected after import: 21 lineage rows,
-- 21 Plantilla_Item rows (15 pioneer-employee items + 6 supervisor items).
-- =====================================================================

USE `IHRMIS`;


-- =====================================================================
-- SECTION 1/2: 01-plantilla-lineage.sql
-- =====================================================================
-- =====================================================================
-- Section 1: Plantilla_Item_Lineage rows (21, one per fictional item)
-- Patterned on PSIPOP-2025 sample plantilla data (structure only; no actual
-- item numbers or incumbent data carried over). Lookup-or-insert by
-- (original_item, created_on).
-- =====================================================================

SET @lin_1 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-SDS-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-SDS-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_1 IS NULL;
SET @lin_1 = IF(@lin_1 IS NULL, LAST_INSERT_ID(), @lin_1);
SET @lin_2 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-ASDS-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-ASDS-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_2 IS NULL;
SET @lin_2 = IF(@lin_2 IS NULL, LAST_INSERT_ID(), @lin_2);
SET @lin_3 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-CES-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-CES-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_3 IS NULL;
SET @lin_3 = IF(@lin_3 IS NULL, LAST_INSERT_ID(), @lin_3);
SET @lin_4 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-CAO-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-CAO-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_4 IS NULL;
SET @lin_4 = IF(@lin_4 IS NULL, LAST_INSERT_ID(), @lin_4);
SET @lin_5 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-SP1-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-SP1-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_5 IS NULL;
SET @lin_5 = IF(@lin_5 IS NULL, LAST_INSERT_ID(), @lin_5);
SET @lin_6 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-SP1-000102-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-SP1-000102-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_6 IS NULL;
SET @lin_6 = IF(@lin_6 IS NULL, LAST_INSERT_ID(), @lin_6);
SET @lin_7 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-TCH1-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-TCH1-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_7 IS NULL;
SET @lin_7 = IF(@lin_7 IS NULL, LAST_INSERT_ID(), @lin_7);
SET @lin_8 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-TCH3-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-TCH3-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_8 IS NULL;
SET @lin_8 = IF(@lin_8 IS NULL, LAST_INSERT_ID(), @lin_8);
SET @lin_9 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-MTCHR1-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-MTCHR1-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_9 IS NULL;
SET @lin_9 = IF(@lin_9 IS NULL, LAST_INSERT_ID(), @lin_9);
SET @lin_10 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-MTCHR2-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-MTCHR2-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_10 IS NULL;
SET @lin_10 = IF(@lin_10 IS NULL, LAST_INSERT_ID(), @lin_10);
SET @lin_11 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-SP1-000103-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-SP1-000103-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_11 IS NULL;
SET @lin_11 = IF(@lin_11 IS NULL, LAST_INSERT_ID(), @lin_11);
SET @lin_12 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-SP3-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-SP3-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_12 IS NULL;
SET @lin_12 = IF(@lin_12 IS NULL, LAST_INSERT_ID(), @lin_12);
SET @lin_13 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-PSDS-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-PSDS-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_13 IS NULL;
SET @lin_13 = IF(@lin_13 IS NULL, LAST_INSERT_ID(), @lin_13);
SET @lin_14 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-EPSVR-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-EPSVR-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_14 IS NULL;
SET @lin_14 = IF(@lin_14 IS NULL, LAST_INSERT_ID(), @lin_14);
SET @lin_15 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-ADOF1-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-ADOF1-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_15 IS NULL;
SET @lin_15 = IF(@lin_15 IS NULL, LAST_INSERT_ID(), @lin_15);
SET @lin_16 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-A1-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-A1-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_16 IS NULL;
SET @lin_16 = IF(@lin_16 IS NULL, LAST_INSERT_ID(), @lin_16);
SET @lin_17 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-ITO1-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-ITO1-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_17 IS NULL;
SET @lin_17 = IF(@lin_17 IS NULL, LAST_INSERT_ID(), @lin_17);
SET @lin_18 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-PLO2-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-PLO2-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_18 IS NULL;
SET @lin_18 = IF(@lin_18 IS NULL, LAST_INSERT_ID(), @lin_18);
SET @lin_19 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-ADA1-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-ADA1-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_19 IS NULL;
SET @lin_19 = IF(@lin_19 IS NULL, LAST_INSERT_ID(), @lin_19);
SET @lin_20 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-ADA5-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-ADA5-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_20 IS NULL;
SET @lin_20 = IF(@lin_20 IS NULL, LAST_INSERT_ID(), @lin_20);
SET @lin_21 = (SELECT `item_lineageId` FROM `Plantilla_Item_Lineage` WHERE `original_item` = 'FICT-DECSB-ADAS2-000101-2026' AND `created_on` = '2026-01-01' ORDER BY `item_lineageId` LIMIT 1);
INSERT INTO `Plantilla_Item_Lineage` (`original_item`, `created_on`, `remarks`) SELECT 'FICT-DECSB-ADAS2-000101-2026', '2026-01-01', 'Fictional test plantilla item (pioneer dataset).' WHERE @lin_21 IS NULL;
SET @lin_21 = IF(@lin_21 IS NULL, LAST_INSERT_ID(), @lin_21);

-- =====================================================================
-- SECTION 2/2: 02-plantilla-items.sql
-- =====================================================================
-- =====================================================================
-- Section 2: Plantilla_Item rows (21 fictional items, chain order)
-- Item numbers: FICT-DECSB-<family><rank>-<serial>-2026 (PSIPOP pattern with
-- OSEC- replaced by FICT-). Supervisors are inserted before dependents
-- (SDS root is self-supervised). dbm_pos_area_code/type/level from PSIPOP
-- columns J/K/L modal values (school: 1422/M/T; division: 22/P/A; SDS: 22/P/K).
-- Preflight aborts if an item number already exists with a different
-- position/org/supervisor. Position resolved by title (post-rename).
-- =====================================================================

DROP TEMPORARY TABLE IF EXISTS `_plantilla_candidates`;
CREATE TEMPORARY TABLE `_plantilla_candidates` (`plantilla_item_number` VARCHAR(50) NOT NULL, `position_title` VARCHAR(100) NOT NULL, `orgId` BIGINT UNSIGNED NOT NULL, `supervisor_item_number` VARCHAR(50) NOT NULL);
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-SDS-000101-2026', 'Schools Division Superintendent', 3, 'FICT-DECSB-SDS-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-ASDS-000101-2026', 'Assistant Schools Division Superintendent', 3, 'FICT-DECSB-SDS-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-CES-000101-2026', 'Chief Education Supervisor', 3, 'FICT-DECSB-ASDS-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-CAO-000101-2026', 'Chief Administrative Officer', 3, 'FICT-DECSB-ASDS-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-SP1-000101-2026', 'School Principal I', 20, 'FICT-DECSB-ASDS-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-SP1-000102-2026', 'School Principal I', 21, 'FICT-DECSB-ASDS-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-TCH1-000101-2026', 'Teacher I', 34, 'FICT-DECSB-SP3-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-TCH3-000101-2026', 'Teacher III', 21, 'FICT-DECSB-SP1-000102-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-MTCHR1-000101-2026', 'Master Teacher I', 31, 'FICT-DECSB-SP1-000103-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-MTCHR2-000101-2026', 'Master Teacher II', 20, 'FICT-DECSB-SP1-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-SP1-000103-2026', 'School Principal I', 31, 'FICT-DECSB-ASDS-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-SP3-000101-2026', 'School Principal III', 34, 'FICT-DECSB-ASDS-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-PSDS-000101-2026', 'Public Schools District Supervisor', 3, 'FICT-DECSB-CES-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-EPSVR-000101-2026', 'Education Program Supervisor', 3, 'FICT-DECSB-CES-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-ADOF1-000101-2026', 'Administrative Officer I', 3, 'FICT-DECSB-CAO-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-A1-000101-2026', 'Accountant I', 3, 'FICT-DECSB-CAO-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-ITO1-000101-2026', 'Information Technology Officer I', 3, 'FICT-DECSB-CAO-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-PLO2-000101-2026', 'Planning Officer II', 3, 'FICT-DECSB-ASDS-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-ADA1-000101-2026', 'Administrative Aide I', 31, 'FICT-DECSB-SP1-000103-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-ADA5-000101-2026', 'Administrative Aide V', 34, 'FICT-DECSB-SP3-000101-2026');
INSERT INTO `_plantilla_candidates` VALUES ('FICT-DECSB-ADAS2-000101-2026', 'Administrative Assistant II', 3, 'FICT-DECSB-CAO-000101-2026');

DELIMITER $$
DROP PROCEDURE IF EXISTS `_plantilla_preflight`$$
CREATE PROCEDURE `_plantilla_preflight`()
BEGIN
  DECLARE conflict_count INT DEFAULT 0;
  SELECT COUNT(*) INTO conflict_count FROM `_plantilla_candidates` c
  JOIN `Plantilla_Item` p ON p.plantilla_item_number = c.plantilla_item_number
  JOIN `Position` pos ON pos.positionId = p.position_templateId
  WHERE NOT (pos.position_title = c.position_title AND p.orgId = c.orgId AND p.supervisor_item_number = c.supervisor_item_number);
  IF conflict_count > 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Plantilla preflight failed: existing item number with different position/org/supervisor (resolve first; nothing was overwritten)';
  END IF;
END$$
DELIMITER ;

CALL `_plantilla_preflight`();
DROP PROCEDURE `_plantilla_preflight`;
DROP TEMPORARY TABLE `_plantilla_candidates`;

INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-SDS-000101-2026', @lin_1, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Schools Division Superintendent' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 4, NULL, 'FICT-DECSB-SDS-000101-2026', 1, 0, 0, 'Division supervisor item (root).', '22', 'P', 'K', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-SDS-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-ASDS-000101-2026', @lin_2, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Assistant Schools Division Superintendent' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 4, NULL, 'FICT-DECSB-SDS-000101-2026', 1, 0, 0, 'Division supervisor item.', '22', 'P', 'A', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-ASDS-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-CES-000101-2026', @lin_3, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Chief Education Supervisor' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 6, NULL, 'FICT-DECSB-ASDS-000101-2026', 1, 0, 0, 'Division supervisor item (CID).', '22', 'P', 'A', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-CES-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-CAO-000101-2026', @lin_4, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Chief Administrative Officer' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 5, NULL, 'FICT-DECSB-ASDS-000101-2026', 1, 0, 0, 'Division supervisor item (SGOD). Family code CAO assumed (absent from PSIPOP sample).', '22', 'P', 'A', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-CAO-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-SP1-000101-2026', @lin_5, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'School Principal I' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 20, 20, NULL, 'FICT-DECSB-ASDS-000101-2026', 1, 0, 0, 'Vacant school-head supervisor item (supervises Master Teacher II).', '1422', 'M', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-SP1-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-SP1-000102-2026', @lin_6, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'School Principal I' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 21, 21, NULL, 'FICT-DECSB-ASDS-000101-2026', 1, 0, 0, 'Vacant school-head supervisor item (supervises Teacher III).', '1422', 'M', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-SP1-000102-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-SP3-000101-2026', @lin_12, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'School Principal III' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 34, 34, NULL, 'FICT-DECSB-ASDS-000101-2026', 2, 0, 0, 'Pioneer employee item.', '1422', 'M', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-SP3-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-TCH1-000101-2026', @lin_7, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Teacher I' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 34, 34, NULL, 'FICT-DECSB-SP3-000101-2026', 1, 0, 0, 'Pioneer employee item.', '1422', 'M', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-TCH1-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-TCH3-000101-2026', @lin_8, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Teacher III' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 21, 21, NULL, 'FICT-DECSB-SP1-000102-2026', 2, 0, 0, 'Pioneer employee item.', '1422', 'M', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-TCH3-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-SP1-000103-2026', @lin_11, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'School Principal I' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 31, 31, NULL, 'FICT-DECSB-ASDS-000101-2026', 1, 0, 0, 'Pioneer employee item.', '1422', 'M', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-SP1-000103-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-MTCHR1-000101-2026', @lin_9, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Master Teacher I' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 31, 31, NULL, 'FICT-DECSB-SP1-000103-2026', 1, 0, 0, 'Pioneer employee item.', '1422', 'M', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-MTCHR1-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-MTCHR2-000101-2026', @lin_10, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Master Teacher II' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 20, 20, NULL, 'FICT-DECSB-SP1-000101-2026', 1, 0, 0, 'Pioneer employee item.', '1422', 'M', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-MTCHR2-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-PSDS-000101-2026', @lin_13, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Public Schools District Supervisor' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 3, NULL, 'FICT-DECSB-CES-000101-2026', 1, 0, 0, 'Pioneer employee item.', '22', 'P', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-PSDS-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-EPSVR-000101-2026', @lin_14, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Education Program Supervisor' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 6, NULL, 'FICT-DECSB-CES-000101-2026', 1, 0, 0, 'Pioneer employee item.', '22', 'P', 'A', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-EPSVR-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-ADOF1-000101-2026', @lin_15, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Administrative Officer I' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 5, NULL, 'FICT-DECSB-CAO-000101-2026', 1, 0, 0, 'Pioneer employee item.', '22', 'P', 'A', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-ADOF1-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-A1-000101-2026', @lin_16, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Accountant I' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 5, NULL, 'FICT-DECSB-CAO-000101-2026', 1, 0, 0, 'Pioneer employee item.', '22', 'P', 'A', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-A1-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-ITO1-000101-2026', @lin_17, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Information Technology Officer I' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 5, NULL, 'FICT-DECSB-CAO-000101-2026', 1, 0, 0, 'Pioneer employee item.', '22', 'P', 'A', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-ITO1-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-PLO2-000101-2026', @lin_18, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Planning Officer II' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 4, NULL, 'FICT-DECSB-ASDS-000101-2026', 1, 0, 0, 'Pioneer employee item.', '22', 'P', 'A', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-PLO2-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-ADA1-000101-2026', @lin_19, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Administrative Aide I' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 31, 31, NULL, 'FICT-DECSB-SP1-000103-2026', 1, 0, 0, 'Pioneer employee item.', '1422', 'M', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-ADA1-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-ADA5-000101-2026', @lin_20, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Administrative Aide V' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 34, 34, NULL, 'FICT-DECSB-SP3-000101-2026', 3, 0, 0, 'Pioneer employee item.', '1422', 'M', 'T', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-ADA5-000101-2026');
INSERT INTO `Plantilla_Item` (`plantilla_item_number`, `item_lineageId`, `position_templateId`, `parenthetical_templateId`, `orgId`, `org_subunitId`, `assigned_unitId`, `supervisor_item_number`, `authorized_salary_step`, `item_status`, `cti`, `remarks`, `dbm_pos_area_code`, `dbm_pos_area_type`, `dbm_pos_level`, `tagsId`) SELECT 'FICT-DECSB-ADAS2-000101-2026', @lin_21, (SELECT `positionId` FROM `Position` WHERE `position_title` = 'Administrative Assistant II' AND `position_usage_type` = 0 ORDER BY `positionId` LIMIT 1), NULL, 3, 5, NULL, 'FICT-DECSB-CAO-000101-2026', 2, 0, 0, 'Pioneer employee item.', '22', 'P', 'A', NULL WHERE NOT EXISTS (SELECT 1 FROM `Plantilla_Item` WHERE `plantilla_item_number` = 'FICT-DECSB-ADAS2-000101-2026');
