-- Backfill Incumbency.org_unit_name for historical records lacking plantilla data.
-- Generated 2026-12-23 from the approved dry-run derivation: each affected
-- incumbency matched to the same person's Work_Experience row (title+date,
-- or exact start date for generic prior-appointment rows); employer org
-- resolved to its overseeing implementing unit (non-IU schools and division
-- units -> Schools Division Office of Sto. Tomas City).
-- The EPSup OIC-designation incumbency is intentionally excluded (designations
-- are handled separately). Idempotent: only fills NULL org_unit_name.
-- Run in MySQL Workbench SQL Editor (Execute All), NOT File > Run SQL Script
-- (Workbench 8.0 Bug #106892).

USE `IHRMIS`;
START TRANSACTION;

UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 4 AND `org_unit_name` IS NULL; -- emp 00000004 Teacher I 2010-06-01 <- San Roque Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 5 AND `org_unit_name` IS NULL; -- emp 00000004 Teacher III 2016-06-01 <- Sto. Tomas South Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 41 AND `org_unit_name` IS NULL; -- emp 00000038 Teacher I 2016-06-01 <- San Roque Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 43 AND `org_unit_name` IS NULL; -- emp 00000039 Teacher II 2008-06-01 <- San Agustin Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 45 AND `org_unit_name` IS NULL; -- emp 00000040 Teacher II 2002-06-01 <- San Isidro Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 48 AND `org_unit_name` IS NULL; -- emp 00000042 Teacher I 2019-06-01 <- Sto. Tomas North Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 50 AND `org_unit_name` IS NULL; -- emp 00000043 Teacher I 2013-06-01 <- Sto. Tomas South Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 52 AND `org_unit_name` IS NULL; -- emp 00000044 Teacher II 2006-06-01 <- San Roque Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 54 AND `org_unit_name` IS NULL; -- emp 00000045 Teacher II 1998-06-01 <- San Agustin Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 57 AND `org_unit_name` IS NULL; -- emp 00000047 Teacher I 2020-06-01 <- Sta. Clara Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 59 AND `org_unit_name` IS NULL; -- emp 00000048 Teacher I 2015-06-01 <- Sto. Tomas North Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 61 AND `org_unit_name` IS NULL; -- emp 00000049 Teacher II 2010-06-01 <- Sto. Tomas South Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 63 AND `org_unit_name` IS NULL; -- emp 00000050 Teacher II 2003-06-01 <- San Roque Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 66 AND `org_unit_name` IS NULL; -- emp 00000052 Teacher I 2017-06-01 <- San Isidro Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 68 AND `org_unit_name` IS NULL; -- emp 00000053 Teacher II 2011-06-01 <- Sta. Clara Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 70 AND `org_unit_name` IS NULL; -- emp 00000054 Teacher II 2000-06-01 <- Sto. Tomas North Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 72 AND `org_unit_name` IS NULL; -- emp 00000055 Teacher II 1995-06-01 <- Sto. Tomas South Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 75 AND `org_unit_name` IS NULL; -- emp 00000057 Teacher I 2018-06-01 <- Sto. Tomas South Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 77 AND `org_unit_name` IS NULL; -- emp 00000058 Teacher II 2009-06-01 <- San Roque Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 79 AND `org_unit_name` IS NULL; -- emp 00000059 Teacher II 2001-06-01 <- San Agustin Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 82 AND `org_unit_name` IS NULL; -- emp 00000061 Teacher I 2020-06-01 <- Sta. Clara Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 84 AND `org_unit_name` IS NULL; -- emp 00000062 Teacher I 2014-06-01 <- Sto. Tomas North Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 86 AND `org_unit_name` IS NULL; -- emp 00000063 Teacher II 2005-06-01 <- Sto. Tomas South Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 88 AND `org_unit_name` IS NULL; -- emp 00000064 Teacher II 1997-06-01 <- San Roque Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 91 AND `org_unit_name` IS NULL; -- emp 00000066 Teacher I 2016-06-01 <- San Isidro Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 93 AND `org_unit_name` IS NULL; -- emp 00000067 Teacher II 2011-06-01 <- Sta. Clara Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 95 AND `org_unit_name` IS NULL; -- emp 00000068 Teacher II 2003-06-01 <- Sto. Tomas North Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 98 AND `org_unit_name` IS NULL; -- emp 00000070 Teacher I 2019-06-01 <- San Roque Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 100 AND `org_unit_name` IS NULL; -- emp 00000071 Teacher II 2012-06-01 <- San Agustin Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 102 AND `org_unit_name` IS NULL; -- emp 00000072 Teacher II 2007-06-01 <- San Isidro Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 104 AND `org_unit_name` IS NULL; -- emp 00000073 Teacher II 1999-06-01 <- Sta. Clara Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 107 AND `org_unit_name` IS NULL; -- emp 00000075 Teacher II 1994-06-01 <- Sto. Tomas South Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 110 AND `org_unit_name` IS NULL; -- emp 00000077 Teacher I 2020-06-01 <- Sto. Tomas South Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 112 AND `org_unit_name` IS NULL; -- emp 00000078 Teacher II 2015-06-01 <- San Roque Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 114 AND `org_unit_name` IS NULL; -- emp 00000079 Teacher II 2006-06-01 <- San Agustin Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 116 AND `org_unit_name` IS NULL; -- emp 00000080 Teacher II 1999-06-01 <- San Isidro Elementary School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 119 AND `org_unit_name` IS NULL; -- emp 00000082 Teacher I 2011-06-01 <- Sto. Tomas North Central School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 122 AND `org_unit_name` IS NULL; -- emp 00000084 Teacher I 2017-06-01 <- San Pedro National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 124 AND `org_unit_name` IS NULL; -- emp 00000085 Teacher II 2008-06-01 <- Sta. Anastacia-San Rafael NHS
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 126 AND `org_unit_name` IS NULL; -- emp 00000086 Teacher II 2002-06-01 <- Sta. Clara Integrated National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 128 AND `org_unit_name` IS NULL; -- emp 00000087 Teacher I 2019-06-01 <- San Jose National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 130 AND `org_unit_name` IS NULL; -- emp 00000088 Teacher II 2014-06-01 <- San Pedro National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 133 AND `org_unit_name` IS NULL; -- emp 00000090 Teacher I 2010-06-01 <- Sta. Clara Integrated National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 135 AND `org_unit_name` IS NULL; -- emp 00000091 Teacher II 1998-06-01 <- San Jose National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 138 AND `org_unit_name` IS NULL; -- emp 00000093 Teacher I 2016-06-01 <- Sta. Anastacia-San Rafael NHS
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 140 AND `org_unit_name` IS NULL; -- emp 00000094 Teacher II 2005-06-01 <- Sta. Clara Integrated National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 142 AND `org_unit_name` IS NULL; -- emp 00000095 Teacher II 1995-06-01 <- San Jose National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 145 AND `org_unit_name` IS NULL; -- emp 00000097 Teacher I 2019-06-01 <- San Pedro National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 147 AND `org_unit_name` IS NULL; -- emp 00000098 Teacher II 2014-06-01 <- Sta. Anastacia-San Rafael NHS
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 149 AND `org_unit_name` IS NULL; -- emp 00000099 Teacher II 2007-06-01 <- Sta. Clara Integrated National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 151 AND `org_unit_name` IS NULL; -- emp 00000100 Teacher II 1999-06-01 <- San Jose National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 154 AND `org_unit_name` IS NULL; -- emp 00000102 Teacher I 2017-06-01 <- Sta. Anastacia-San Rafael NHS
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 156 AND `org_unit_name` IS NULL; -- emp 00000103 Teacher II 2010-06-01 <- Sta. Clara Integrated National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 158 AND `org_unit_name` IS NULL; -- emp 00000104 Teacher II 2003-06-01 <- San Jose National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 160 AND `org_unit_name` IS NULL; -- emp 00000105 Teacher II 1996-06-01 <- San Pedro National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 163 AND `org_unit_name` IS NULL; -- emp 00000107 Teacher I 2020-06-01 <- Sta. Clara Integrated National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 165 AND `org_unit_name` IS NULL; -- emp 00000108 Teacher II 2012-06-01 <- San Jose National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 167 AND `org_unit_name` IS NULL; -- emp 00000109 Teacher II 2005-06-01 <- San Pedro National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 169 AND `org_unit_name` IS NULL; -- emp 00000110 Teacher II 1998-06-01 <- Sta. Anastacia-San Rafael NHS
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 171 AND `org_unit_name` IS NULL; -- emp 00000111 Teacher I 2015-06-01 <- Sta. Clara Integrated National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 173 AND `org_unit_name` IS NULL; -- emp 00000112 Teacher III 2009-06-01 <- San Pedro National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 175 AND `org_unit_name` IS NULL; -- emp 00000113 Teacher III 2001-06-01 <- Sta. Clara Integrated National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 177 AND `org_unit_name` IS NULL; -- emp 00000114 Administrative Assistant II 2004-06-01 <- Curriculum Implementation Division (CID)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 179 AND `org_unit_name` IS NULL; -- emp 00000115 Administrative Assistant II 2013-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 181 AND `org_unit_name` IS NULL; -- emp 00000116 School Principal I 2008-06-01 <- San Pedro National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 184 AND `org_unit_name` IS NULL; -- emp 00000118 Administrative Officer I 2018-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 186 AND `org_unit_name` IS NULL; -- emp 00000119 Teacher III 2003-06-01 <- Schools Division Office of Sto. Tomas City
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 188 AND `org_unit_name` IS NULL; -- emp 00000120 (prior appointment) 2014-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 190 AND `org_unit_name` IS NULL; -- emp 00000121 Education Program Specialist I 2010-06-01 <- School Governance and Operations Division (SGOD)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 192 AND `org_unit_name` IS NULL; -- emp 00000122 School Principal III 1997-06-01 <- Sta. Clara Integrated National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 194 AND `org_unit_name` IS NULL; -- emp 00000123 (prior appointment) 2012-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 196 AND `org_unit_name` IS NULL; -- emp 00000124 Education Program Specialist I 2006-06-01 <- Curriculum Implementation Division (CID)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 199 AND `org_unit_name` IS NULL; -- emp 00000126 School Principal I 2005-06-01 <- San Jose National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 202 AND `org_unit_name` IS NULL; -- emp 00000128 Administrative Officer I 2015-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 204 AND `org_unit_name` IS NULL; -- emp 00000129 (prior appointment) 2007-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 206 AND `org_unit_name` IS NULL; -- emp 00000130 School Principal III 2000-06-01 <- Sta. Anastacia-San Rafael NHS
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 208 AND `org_unit_name` IS NULL; -- emp 00000131 Education Program Specialist I 2011-06-01 <- Curriculum Implementation Division (CID)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 210 AND `org_unit_name` IS NULL; -- emp 00000132 Administrative Officer I 2017-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 212 AND `org_unit_name` IS NULL; -- emp 00000133 (prior appointment) 2013-06-01 <- School Governance and Operations Division (SGOD)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 214 AND `org_unit_name` IS NULL; -- emp 00000134 Teacher III 1995-06-01 <- Schools Division Office of Sto. Tomas City
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 216 AND `org_unit_name` IS NULL; -- emp 00000135 (prior appointment) 1998-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 218 AND `org_unit_name` IS NULL; -- emp 00000136 School Principal I 2007-06-01 <- San Jose National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 220 AND `org_unit_name` IS NULL; -- emp 00000137 (prior appointment) 2011-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 222 AND `org_unit_name` IS NULL; -- emp 00000138 (prior appointment) 2015-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 224 AND `org_unit_name` IS NULL; -- emp 00000139 (prior appointment) 2018-06-01 <- School Governance and Operations Division (SGOD)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 226 AND `org_unit_name` IS NULL; -- emp 00000140 (prior appointment) 2009-06-01 <- Curriculum Implementation Division (CID)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 228 AND `org_unit_name` IS NULL; -- emp 00000141 School Principal III 2001-06-01 <- San Pedro National High School
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 230 AND `org_unit_name` IS NULL; -- emp 00000142 (prior appointment) 2004-06-01 <- Curriculum Implementation Division (CID)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 232 AND `org_unit_name` IS NULL; -- emp 00000143 (prior appointment) 2014-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 234 AND `org_unit_name` IS NULL; -- emp 00000144 (prior appointment) 2017-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 236 AND `org_unit_name` IS NULL; -- emp 00000145 (prior appointment) 1998-06-01 <- Schools Division Office of Sto. Tomas City
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 239 AND `org_unit_name` IS NULL; -- emp 00000147 (prior appointment) 2002-06-01 <- Curriculum Implementation Division (CID)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 242 AND `org_unit_name` IS NULL; -- emp 00000149 (prior appointment) 2006-06-01 <- Office of the Schools Division Superintendent (OSDS)
UPDATE `Incumbency` SET `org_unit_name` = 'Schools Division Office of Sto. Tomas City' WHERE `incumbencyId` = 244 AND `org_unit_name` IS NULL; -- emp 00000150 (prior appointment) 2013-06-01 <- School Governance and Operations Division (SGOD)
COMMIT;

-- POST-CHECKS:
--   SELECT COUNT(*) FROM `Incumbency` WHERE `org_unit_name` IS NOT NULL;  -- expect 94
--   SELECT COUNT(*) FROM `Incumbency` i LEFT JOIN `Plantilla_Item` pl
--     ON pl.plantilla_item_number = i.plantilla_item_number
--     LEFT JOIN `Position` pos ON pos.positionId = i.positionId
--    WHERE i.plantilla_item_number IS NULL AND i.org_unit_name IS NULL
--      AND pos.orgId IS NULL;  -- expect 1 (the excluded designation row)
