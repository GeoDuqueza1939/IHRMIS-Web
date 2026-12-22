-- =====================================================================
-- Section 7: validation queries (read-only SELECTs)
-- =====================================================================

SELECT 'expansion_persons' AS metric, COUNT(*) AS n FROM `Person` WHERE `personId` IN (SELECT `personId` FROM `Employee` WHERE LENGTH(`empno`) = 8) OR `personId` IN (SELECT `personId` FROM `Job_Application`) OR `personId` IN (SELECT `personId` FROM `User`);
SELECT 'expansion_employees' AS metric, COUNT(*) AS n FROM `Employee` WHERE LENGTH(`empno`) = 8 AND `empno` LIKE '000000%';
SELECT 'expansion_incumbencies' AS metric, COUNT(*) AS n FROM `Incumbency` WHERE `empno` LIKE '000000%';
SELECT 'expansion_plantilla' AS metric, COUNT(*) AS n FROM `Plantilla_Item` WHERE `plantilla_item_number` LIKE 'FICT-DECSB-%';
SELECT 'expansion_nonplantilla_positions' AS metric, COUNT(*) AS n FROM `Position` WHERE `position_usage_type` = 1;
SELECT 'job_applications' AS metric, COUNT(*) AS n FROM `Job_Application`; 
SELECT 'external_users' AS metric, COUNT(*) AS n FROM `User` WHERE `user_type` = 1;
SELECT 'eligibility_csepr_total' AS metric, COUNT(*) AS n FROM `Eligibility` WHERE `is_csepr` = 1;
