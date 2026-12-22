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
