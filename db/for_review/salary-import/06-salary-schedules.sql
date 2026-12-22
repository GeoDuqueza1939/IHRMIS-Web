-- =====================================================================
-- Section 6: Salary_Schedule rows (26) + fail-fast preflight
-- salary_tag = shortened implementing-resource name (NBC prioritized per
-- workbook; EO No. 389 tag legitimately repeats for the two 1997 schedules,
-- distinguished here by effective_date). Preflight aborts if a tag+date
-- already exists under a different legal basis.
-- =====================================================================

DROP TEMPORARY TABLE IF EXISTS `_salary_schedule_candidates`;
CREATE TEMPORARY TABLE `_salary_schedule_candidates` (`salary_tag` VARCHAR(45) NOT NULL, `effective_date` DATE NOT NULL, `legal_basis_label` VARCHAR(255) NOT NULL);
INSERT INTO `_salary_schedule_candidates` VALUES ('NCC 72', '1989-07-01', 'Salary Schedule 1989');
INSERT INTO `_salary_schedule_candidates` VALUES ('EO No. 164', '1994-01-01', 'Salary Schedule effective January 1, 1994');
INSERT INTO `_salary_schedule_candidates` VALUES ('EO No. 218, s. 1995', '1995-01-01', 'Salary Schedule effective January 1, 1995');
INSERT INTO `_salary_schedule_candidates` VALUES ('EO No. 290, s. 1996', '1996-01-01', 'Salary Schedule effective January 1, 1996');
INSERT INTO `_salary_schedule_candidates` VALUES ('EO No. 389, s. 1996', '1997-01-01', 'Salary Schedule effective January 1, 1997');
INSERT INTO `_salary_schedule_candidates` VALUES ('EO No. 389, s. 1996', '1997-11-01', 'Salary Schedule effective November 1, 1997');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 468', '2000-01-01', 'Salary Schedule 2000');
INSERT INTO `_salary_schedule_candidates` VALUES ('EO No. 22, s. 2001', '2001-07-01', 'Salary Schedule 2001');
INSERT INTO `_salary_schedule_candidates` VALUES ('EO No. 611, s. 2007', '2007-07-01', 'Salary Schedule 2007');
INSERT INTO `_salary_schedule_candidates` VALUES ('EO No. 719, s. 2008', '2008-07-01', 'Salary Schedule 2008');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 521', '2009-07-01', 'SSL First Tranche (2009)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 524', '2010-06-24', 'SSL Second Tranche (2010)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 530', '2011-06-01', 'SSL Third Tranche (2011)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 540', '2012-06-01', 'SSL Fourth Tranche (2012)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 562', '2016-01-01', 'SSL First Tranche (2016)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 568', '2017-01-01', 'SSL Second Tranche (2017)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 572', '2018-01-01', 'SSL Third Tranche (2018)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 575', '2019-01-01', 'SSL Fourth Tranche (2019)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 579', '2020-01-01', 'SSL First Tranche (2020)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 584', '2021-01-01', 'SSL Second Tranche (2021)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 588', '2022-01-01', 'SSL Third Tranche (2022)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 591', '2023-01-01', 'SSL Fourth Tranche (2023)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 594', '2024-01-01', 'SSL First Tranche (2024)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 597', '2025-01-01', 'SSL Second Tranche (2025)');
INSERT INTO `_salary_schedule_candidates` VALUES ('NBC 601', '2026-01-01', 'SSL Third Tranche (2026)');
INSERT INTO `_salary_schedule_candidates` VALUES ('EO No. 64, s. 2024', '2027-01-01', 'SSL Fourth Tranche (2027)');

DELIMITER $$
DROP PROCEDURE IF EXISTS `_salary_schedule_preflight`$$
CREATE PROCEDURE `_salary_schedule_preflight`()
BEGIN
  DECLARE conflict_count INT DEFAULT 0;
  SELECT COUNT(*) INTO conflict_count FROM `_salary_schedule_candidates` c
  JOIN `Salary_Schedule` s ON s.salary_tag = c.salary_tag AND s.effective_date = c.effective_date
  LEFT JOIN `Payroll_Legal_Basis` b ON b.legal_basisId = s.legal_basisId
  WHERE NOT (b.legal_basis_label <=> c.legal_basis_label);
  IF conflict_count > 0 THEN
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Salary schedule preflight failed: existing schedule tag+date under a different legal basis (resolve first; nothing was overwritten)';
  END IF;
END$$
DELIMITER ;

CALL `_salary_schedule_preflight`();
DROP PROCEDURE `_salary_schedule_preflight`;
DROP TEMPORARY TABLE `_salary_schedule_candidates`;

SET @sched_1 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NCC 72' AND `effective_date` = '1989-07-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NCC 72', 6, '1989-07-01', @basis_1, 'Republic Act No. 6758; Original schedule; Source: https://www.dbm.gov.ph/wp-content/uploads/2012/03/RA-No.-6758.pdf' WHERE @sched_1 IS NULL;
SET @sched_1 = IF(@sched_1 IS NULL, LAST_INSERT_ID(), @sched_1);
SET @sched_2 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'EO No. 164' AND `effective_date` = '1994-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'EO No. 164', 6, '1994-01-01', @basis_2, 'Executive Order No. 164, s. 1994; Initial implementation; Source: https://lawphil.net/executive/execord/eo1994/pdf/eo_164_1994.pdf' WHERE @sched_2 IS NULL;
SET @sched_2 = IF(@sched_2 IS NULL, LAST_INSERT_ID(), @sched_2);
SET @sched_3 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'EO No. 218, s. 1995' AND `effective_date` = '1995-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'EO No. 218, s. 1995', 6, '1995-01-01', @basis_3, 'Executive Order No. 218, s. 1995; Second interim salary schedule; Source: https://lawphil.net/executive/execord/eo1995/eo_218_1995.html' WHERE @sched_3 IS NULL;
SET @sched_3 = IF(@sched_3 IS NULL, LAST_INSERT_ID(), @sched_3);
SET @sched_4 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'EO No. 290, s. 1996' AND `effective_date` = '1996-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'EO No. 290, s. 1996', 6, '1996-01-01', @basis_4, 'Executive Order No. 290, s. 1996; Third-year implementation; Source: https://batasnatin.com/laws/eo-290-6' WHERE @sched_4 IS NULL;
SET @sched_4 = IF(@sched_4 IS NULL, LAST_INSERT_ID(), @sched_4);
SET @sched_5 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'EO No. 389, s. 1996' AND `effective_date` = '1997-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'EO No. 389, s. 1996', 6, '1997-01-01', @basis_5, 'Executive Order No. 389, s. 1996; Fourth-year interim schedule; Source: https://www.dbm.gov.ph/wp-content/uploads/OPCCB/OPCCB/salary_standardization/eo_389/eo_389annexes.html' WHERE @sched_5 IS NULL;
SET @sched_5 = IF(@sched_5 IS NULL, LAST_INSERT_ID(), @sched_5);
SET @sched_6 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'EO No. 389, s. 1996' AND `effective_date` = '1997-11-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'EO No. 389, s. 1996', 6, '1997-11-01', @basis_6, 'Executive Order No. 389, s. 1996; Full implementation; Source: https://www.dbm.gov.ph/wp-content/uploads/OPCCB/OPCCB/salary_standardization/eo_389/eo_389annexes.html' WHERE @sched_6 IS NULL;
SET @sched_6 = IF(@sched_6 IS NULL, LAST_INSERT_ID(), @sched_6);
SET @sched_7 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 468' AND `effective_date` = '2000-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 468', 6, '2000-01-01', @basis_7, 'Executive Order No. 219, s. 2000 / NBC No. 468; 10% salary adjustment; Source: https://elibrary.judiciary.gov.ph/thebookshelf/showdocs/10/38219' WHERE @sched_7 IS NULL;
SET @sched_7 = IF(@sched_7 IS NULL, LAST_INSERT_ID(), @sched_7);
SET @sched_8 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'EO No. 22, s. 2001' AND `effective_date` = '2001-07-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'EO No. 22, s. 2001', 6, '2001-07-01', @basis_8, 'Executive Order No. 22, s. 2001; 5% across-the-board adjustment; Source: https://lawphil.net/executive/execord/eo2001/pdf/eo_22_2001.pdf' WHERE @sched_8 IS NULL;
SET @sched_8 = IF(@sched_8 IS NULL, LAST_INSERT_ID(), @sched_8);
SET @sched_9 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'EO No. 611, s. 2007' AND `effective_date` = '2007-07-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'EO No. 611, s. 2007', 6, '2007-07-01', @basis_9, 'Executive Order No. 611, s. 2007; 10% salary adjustment; Source: https://www.dbm.gov.ph/wp-content/uploads/EO/EO611.pdf' WHERE @sched_9 IS NULL;
SET @sched_9 = IF(@sched_9 IS NULL, LAST_INSERT_ID(), @sched_9);
SET @sched_10 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'EO No. 719, s. 2008' AND `effective_date` = '2008-07-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'EO No. 719, s. 2008', 6, '2008-07-01', @basis_10, 'Executive Order No. 719, s. 2008; 10% salary adjustment; Source: https://legaldex.com/laws/compensation-adjustments-for-government-personnel' WHERE @sched_10 IS NULL;
SET @sched_10 = IF(@sched_10 IS NULL, LAST_INSERT_ID(), @sched_10);
SET @sched_11 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 521' AND `effective_date` = '2009-07-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 521', 6, '2009-07-01', @basis_11, 'National Budget Circular No. 521; First tranche; Source: https://www.dbm.gov.ph/wp-content/uploads/Issuances/2009/National%20Budget%20Circular/NBC521/Annex%20A.pdf' WHERE @sched_11 IS NULL;
SET @sched_11 = IF(@sched_11 IS NULL, LAST_INSERT_ID(), @sched_11);
SET @sched_12 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 524' AND `effective_date` = '2010-06-24' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 524', 6, '2010-06-24', @basis_12, 'National Budget Circular No. 524; Second tranche; Source: https://www.dbm.gov.ph/index.php/national-budget-circulars' WHERE @sched_12 IS NULL;
SET @sched_12 = IF(@sched_12 IS NULL, LAST_INSERT_ID(), @sched_12);
SET @sched_13 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 530' AND `effective_date` = '2011-06-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 530', 6, '2011-06-01', @basis_13, 'National Budget Circular No. 530; Third tranche; Source: https://www.dbm.gov.ph/index.php/national-budget-circulars' WHERE @sched_13 IS NULL;
SET @sched_13 = IF(@sched_13 IS NULL, LAST_INSERT_ID(), @sched_13);
SET @sched_14 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 540' AND `effective_date` = '2012-06-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 540', 6, '2012-06-01', @basis_14, 'National Budget Circular No. 540; Fourth tranche; Source: https://www.dbm.gov.ph/index.php/national-budget-circulars' WHERE @sched_14 IS NULL;
SET @sched_14 = IF(@sched_14 IS NULL, LAST_INSERT_ID(), @sched_14);
SET @sched_15 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 562' AND `effective_date` = '2016-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 562', 6, '2016-01-01', @basis_15, 'National Budget Circular No. 562; First tranche; Source: https://www.dbm.gov.ph/wp-content/uploads/Issuances/2016/National%20Budget%20Circular/NBC_562%20s%202016.pdf' WHERE @sched_15 IS NULL;
SET @sched_15 = IF(@sched_15 IS NULL, LAST_INSERT_ID(), @sched_15);
SET @sched_16 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 568' AND `effective_date` = '2017-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 568', 6, '2017-01-01', @basis_16, 'National Budget Circular No. 568; Second tranche; Source: https://www.dbm.gov.ph/index.php/national-budget-circulars' WHERE @sched_16 IS NULL;
SET @sched_16 = IF(@sched_16 IS NULL, LAST_INSERT_ID(), @sched_16);
SET @sched_17 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 572' AND `effective_date` = '2018-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 572', 6, '2018-01-01', @basis_17, 'National Budget Circular No. 572; Third tranche; Source: https://www.dbm.gov.ph/index.php/national-budget-circulars' WHERE @sched_17 IS NULL;
SET @sched_17 = IF(@sched_17 IS NULL, LAST_INSERT_ID(), @sched_17);
SET @sched_18 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 575' AND `effective_date` = '2019-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 575', 6, '2019-01-01', @basis_18, 'National Budget Circular No. 575; Fourth tranche; Source: https://www.dbm.gov.ph/index.php/national-budget-circulars' WHERE @sched_18 IS NULL;
SET @sched_18 = IF(@sched_18 IS NULL, LAST_INSERT_ID(), @sched_18);
SET @sched_19 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 579' AND `effective_date` = '2020-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 579', 6, '2020-01-01', @basis_19, 'National Budget Circular No. 579; First tranche; Source: https://www.dbm.gov.ph/wp-content/uploads/Issuances/2020/National-Budget-Circular/NATIONAL-BUDGET-CIRCULAR-NO-579-dated-January-24-2020.pdf' WHERE @sched_19 IS NULL;
SET @sched_19 = IF(@sched_19 IS NULL, LAST_INSERT_ID(), @sched_19);
SET @sched_20 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 584' AND `effective_date` = '2021-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 584', 6, '2021-01-01', @basis_20, 'National Budget Circular No. 584; Second tranche; Source: https://www.dbm.gov.ph/index.php/national-budget-circulars' WHERE @sched_20 IS NULL;
SET @sched_20 = IF(@sched_20 IS NULL, LAST_INSERT_ID(), @sched_20);
SET @sched_21 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 588' AND `effective_date` = '2022-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 588', 6, '2022-01-01', @basis_21, 'National Budget Circular No. 588; Third tranche; Source: https://www.dbm.gov.ph/index.php/national-budget-circulars' WHERE @sched_21 IS NULL;
SET @sched_21 = IF(@sched_21 IS NULL, LAST_INSERT_ID(), @sched_21);
SET @sched_22 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 591' AND `effective_date` = '2023-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 591', 6, '2023-01-01', @basis_22, 'National Budget Circular No. 591; Fourth tranche; Source: https://www.dbm.gov.ph/index.php/national-budget-circulars?view=article&id=1234:national-budget-circular-no-591&catid=106' WHERE @sched_22 IS NULL;
SET @sched_22 = IF(@sched_22 IS NULL, LAST_INSERT_ID(), @sched_22);
SET @sched_23 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 594' AND `effective_date` = '2024-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 594', 6, '2024-01-01', @basis_23, 'National Budget Circular No. 594; First tranche; Source: https://www.dbm.gov.ph/index.php?view=article&id=2926:national-budget-circular-no-594&catid=334' WHERE @sched_23 IS NULL;
SET @sched_23 = IF(@sched_23 IS NULL, LAST_INSERT_ID(), @sched_23);
SET @sched_24 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 597' AND `effective_date` = '2025-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 597', 6, '2025-01-01', @basis_24, 'National Budget Circular No. 597; Second tranche; Source: https://www.dbm.gov.ph/index.php/national-budget-circulars' WHERE @sched_24 IS NULL;
SET @sched_24 = IF(@sched_24 IS NULL, LAST_INSERT_ID(), @sched_24);
SET @sched_25 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'NBC 601' AND `effective_date` = '2026-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'NBC 601', 6, '2026-01-01', @basis_25, 'National Budget Circular No. 601; Third tranche; Source: https://www.dbm.gov.ph/index.php?view=article&id=3801:national-budget-circular-no-601&catid=428' WHERE @sched_25 IS NULL;
SET @sched_25 = IF(@sched_25 IS NULL, LAST_INSERT_ID(), @sched_25);
SET @sched_26 = (SELECT `salary_scheduleId` FROM `Salary_Schedule` WHERE `salary_tag` = 'EO No. 64, s. 2024' AND `effective_date` = '2027-01-01' ORDER BY `salary_scheduleId` LIMIT 1);
INSERT INTO `Salary_Schedule` (`salary_tag`, `salary_period`, `effective_date`, `legal_basisId`, `remarks`) SELECT 'EO No. 64, s. 2024', 6, '2027-01-01', @basis_26, 'Executive Order No. 64, s. 2024; Fourth and final tranche; Source: https://pco.gov.ph/wp-content/uploads/2024/04/20240802-EO-64-FRM.pdf' WHERE @sched_26 IS NULL;
SET @sched_26 = IF(@sched_26 IS NULL, LAST_INSERT_ID(), @sched_26);
