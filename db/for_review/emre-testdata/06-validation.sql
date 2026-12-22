-- =====================================================================
-- Section 6: validation queries (read-only SELECTs)
-- =====================================================================

SELECT 'persons' AS metric, COUNT(*) AS n FROM `Person` p JOIN `Employee` e ON e.personId = p.personId WHERE e.empno LIKE '000000%' AND LENGTH(e.empno) = 8;
SELECT 'employees' AS metric, COUNT(*) AS n FROM `Employee` WHERE empno LIKE '000000%' AND LENGTH(empno) = 8;
SELECT 'incumbencies_current' AS metric, COUNT(*) AS n FROM `Incumbency` WHERE empno LIKE '000000%' AND end_date IS NULL;
SELECT 'incumbencies_total' AS metric, COUNT(*) AS n FROM `Incumbency` WHERE empno LIKE '000000%';
SELECT 'education' AS metric, COUNT(*) AS n FROM `Education` WHERE personId IN (SELECT personId FROM `Employee` WHERE empno LIKE '000000%');
SELECT 'training' AS metric, COUNT(*) AS n FROM `Training` WHERE personId IN (SELECT personId FROM `Employee` WHERE empno LIKE '000000%');
SELECT 'work_experience' AS metric, COUNT(*) AS n FROM `Work_Experience` WHERE personId IN (SELECT personId FROM `Employee` WHERE empno LIKE '000000%');
SELECT 'eligibility' AS metric, COUNT(*) AS n FROM `Eligibility` WHERE personId IN (SELECT personId FROM `Employee` WHERE empno LIKE '000000%');
SELECT 'eligibility_csepr' AS metric, COUNT(*) AS n FROM `Eligibility` WHERE is_csepr = 1 AND personId IN (SELECT personId FROM `Employee` WHERE empno LIKE '000000%');
SELECT 'voluntary_work' AS metric, COUNT(*) AS n FROM `Voluntary_Work` WHERE personId IN (SELECT personId FROM `Employee` WHERE empno LIKE '000000%');
SELECT 'awards' AS metric, COUNT(*) AS n FROM `Award` WHERE personId IN (SELECT personId FROM `Employee` WHERE empno LIKE '000000%');
SELECT 'orphan_persons_no_employee' AS metric, COUNT(*) AS n FROM `Person` p LEFT JOIN `Employee` e ON e.personId = p.personId WHERE e.empno IS NULL AND p.family_name IN ('Villanueva','Santos','Mendoza','Garcia','Torres','Fernandez','Ramos','Lim','Aquino','Sy','Corpuz');
