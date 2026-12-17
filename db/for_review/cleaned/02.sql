-- IHRMIS: SDO Sto. Tomas City school reference data (33 schools, 4 IUs)
-- CLEANED IMPORT CANDIDATE (2026-12-17): audited against db/schema.sql (School.schoolId/orgId/implementing_unit) and ENUM seeds ENUM_Org_Type=4 (School), ENUM_Org_Level=8 (School).
-- Names and IDs supplied by Geo; IU flags supplied by Geo.
-- Requires the current schema with School(schoolId, orgId, implementing_unit) and exactly one Organization named 'Schools Division Office of Sto. Tomas City' (run cleaned 01.sql first if needed).
-- School IDs are authoritative keys in School.schoolId, not stored in org_description.
-- Existing Organization rows are reused by exact name; this script does not overwrite them.
-- Before running, the preflight below must return zero conflicts and division_matches=1; conflicting associations are NOT overwritten.
USE `IHRMIS`;
DROP TEMPORARY TABLE IF EXISTS `_seed_sto_tomas_schools`;
CREATE TEMPORARY TABLE `_seed_sto_tomas_schools` (`schoolId` BIGINT UNSIGNED PRIMARY KEY, `org_name` VARCHAR(255) NOT NULL, `level` VARCHAR(4) NOT NULL, `implementing_unit` TINYINT(1) NOT NULL);
INSERT INTO `_seed_sto_tomas_schools` (`schoolId`, `org_name`, `level`, `implementing_unit`) VALUES
  (107720, 'Sto. Tomas North Central School', 'ELEM', 0),
  (107714, 'Sta. Anastacia Elementary School', 'ELEM', 0),
  (107707, 'Dona Tiburcia Carpio Malvar Elementary School', 'ELEM', 0),
  (107697, 'San Antonio Elementary School', 'ELEM', 0),
  (107698, 'San Bartolome Elementary School', 'ELEM', 0),
  (107711, 'San Vicente Elementary School', 'ELEM', 0),
  (107712, 'Santiago Elementary School', 'ELEM', 0),
  (107716, 'Sta. Cruz Elementary School', 'ELEM', 0),
  (107710, 'San Roque Elementary School', 'ELEM', 0),
  (107719, 'Sta. Teresita Elementary School', 'ELEM', 0),
  (301146, 'Sta. Anastacia-San Rafael NHS', 'JHS', 1),
  (342219, 'Sto. Tomas Senior High School', 'SHS', 0),
  (107709, 'Sto. Tomas South Central School', 'ELEM', 0),
  (107696, 'San Agustin Elementary School', 'ELEM', 0),
  (107699, 'San Felix Elementary School', 'ELEM', 0),
  (107700, 'San Fernando Elementary School', 'ELEM', 0),
  (107701, 'San Francisco Elementary School', 'ELEM', 0),
  (107702, 'San Isidro Elementary School', 'ELEM', 0),
  (107703, 'San Joaquin Elementary School', 'ELEM', 0),
  (107704, 'San Jose Elementary School', 'ELEM', 0),
  (107705, 'San Juan Elementary School', 'ELEM', 0),
  (107706, 'San Luis Elementary School', 'ELEM', 0),
  (107708, 'San Pablo Elementary School', 'ELEM', 0),
  (107713, 'Sta. Ana Elementary School', 'ELEM', 0),
  (107715, 'Sta. Clara Elementary School', 'ELEM', 0),
  (107717, 'Sta. Elena Elementary School', 'ELEM', 0),
  (107718, 'Sta. Maria Elementary School', 'ELEM', 0),
  (301147, 'Sta. Clara Integrated National High School', 'JHS', 1),
  (301141, 'San Jose National High School', 'JHS', 1),
  (301143, 'San Pedro National High School', 'JHS', 1),
  (306243, 'Sto. Tomas City National High School', 'JHS', 0),
  (137309, 'Gerardo A. Masarap Elementary School', 'ELEM', 0),
  (137408, 'Villa de Pio Elementary School', 'ELEM', 0);
-- Preflight: examine conflicts before import (should return zero rows).
SELECT s.schoolId, s.org_name, o.orgId, existing.schoolId AS existing_schoolId, existing.orgId AS existing_orgId FROM `_seed_sto_tomas_schools` s LEFT JOIN `Organization` o ON o.org_name=s.org_name LEFT JOIN `School` existing ON existing.schoolId=s.schoolId WHERE (existing.orgId IS NOT NULL AND o.orgId IS NOT NULL AND existing.orgId<>o.orgId) OR (o.orgId IS NOT NULL AND o.org_type IS NOT NULL AND o.org_type<>4);
-- Preflight: parent organization must already exist, exactly once.
SELECT COUNT(*) AS division_matches FROM `Organization` WHERE org_name='Schools Division Office of Sto. Tomas City';
-- Stop if division_matches is not 1, or if conflicts are reported.
DELIMITER $$
DROP PROCEDURE IF EXISTS `_seed_school_preflight`$$
CREATE PROCEDURE `_seed_school_preflight`() BEGIN
  IF (SELECT COUNT(*) FROM `Organization` WHERE org_name='Schools Division Office of Sto. Tomas City') <> 1 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Expected exactly one SDO Sto. Tomas City Organization'; END IF;
  IF EXISTS (SELECT 1 FROM `_seed_sto_tomas_schools` s JOIN `Organization` o ON o.org_name=s.org_name WHERE o.org_type IS NOT NULL AND o.org_type<>4) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing organization type conflict'; END IF;
  IF EXISTS (SELECT 1 FROM `_seed_sto_tomas_schools` s JOIN `Organization` o ON o.org_name=s.org_name WHERE o.parent_orgId IS NOT NULL AND o.parent_orgId<>(SELECT orgId FROM `Organization` WHERE org_name='Schools Division Office of Sto. Tomas City')) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing school parent conflict'; END IF;
  IF EXISTS (SELECT 1 FROM `_seed_sto_tomas_schools` s JOIN `School` sc ON sc.schoolId=s.schoolId JOIN `Organization` o ON o.orgId=sc.orgId WHERE o.org_name<>s.org_name) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing school ID maps to different organization'; END IF;
  IF EXISTS (SELECT 1 FROM `_seed_sto_tomas_schools` s JOIN `Organization` o ON o.org_name=s.org_name JOIN `School` sc ON sc.orgId=o.orgId WHERE sc.schoolId<>s.schoolId) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing organization maps to different school ID'; END IF;
  IF EXISTS (SELECT 1 FROM `_seed_sto_tomas_schools` s JOIN `Organization` o ON o.org_name=s.org_name GROUP BY s.org_name HAVING COUNT(*) > 1) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Ambiguous organization name: more than one Organization with a school name'; END IF;
  IF EXISTS (SELECT 1 FROM `School` sc WHERE sc.orgId IS NULL) THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Existing School row with NULL orgId'; END IF;
END$$
DELIMITER ;
CALL `_seed_school_preflight`();
DROP PROCEDURE `_seed_school_preflight`;
START TRANSACTION;
SET @division_orgId := (SELECT MIN(orgId) FROM `Organization` WHERE org_name='Schools Division Office of Sto. Tomas City');
-- Create only missing organizations. No temporary school-ID data in org_description.
INSERT INTO `Organization` (`org_name`, `org_type`, `org_level`, `parent_orgId`, `org_description`) SELECT s.org_name, 4, 8, @division_orgId, CONCAT('Public school; level ',s.level,'.') FROM `_seed_sto_tomas_schools` s WHERE @division_orgId IS NOT NULL AND NOT EXISTS (SELECT 1 FROM `Organization` o WHERE o.org_name=s.org_name);
-- Link school IDs to their existing/new Organization records; preserve existing School associations.
INSERT INTO `School` (`schoolId`, `orgId`, `implementing_unit`) SELECT s.schoolId, o.orgId, s.implementing_unit FROM `_seed_sto_tomas_schools` s JOIN `Organization` o ON o.org_name=s.org_name AND o.parent_orgId=@division_orgId ON DUPLICATE KEY UPDATE `implementing_unit`=IF(`School`.`orgId`=VALUES(`orgId`),VALUES(`implementing_unit`),`School`.`implementing_unit`), `orgId`=COALESCE(`School`.`orgId`,VALUES(`orgId`));
COMMIT;
-- Validation: should return 33 linked schools, 4 implementing units, 0 missing.
SELECT COUNT(*) AS linked_schools, SUM(sc.implementing_unit=1) AS implementing_units FROM `_seed_sto_tomas_schools` s JOIN `School` sc ON sc.schoolId=s.schoolId JOIN `Organization` o ON o.orgId=sc.orgId WHERE o.org_name=s.org_name AND o.parent_orgId=@division_orgId;
SELECT s.schoolId,s.org_name FROM `_seed_sto_tomas_schools` s LEFT JOIN `School` sc ON sc.schoolId=s.schoolId LEFT JOIN `Organization` o ON o.orgId=sc.orgId WHERE o.orgId IS NULL OR o.org_name<>s.org_name OR o.parent_orgId<>@division_orgId;
DROP TEMPORARY TABLE `_seed_sto_tomas_schools`;
