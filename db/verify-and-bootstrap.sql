-- Verification + bootstrap-account SQL for the deployed IHRMIS database.
-- Run in MySQL Workbench (SQL Editor, Execute All) against the deployed
-- schema `IHRMIS`. This file is NOT part of the generated schema; it is an
-- operator checklist to run by hand after each fresh deployment.
--
-- Generated-by note: schema and seed rows live in the MWB model. The
-- bootstrap INSERTs below create the FIRST login account(s), which by
-- definition cannot exist yet (signup arrives in a later phase).

-- =====================================================================
-- 1) POST-DEPLOY VERIFICATION (expected values in comments)
-- =====================================================================

-- Table count (expect 262)
SELECT COUNT(*) AS table_count
  FROM INFORMATION_SCHEMA.TABLES
 WHERE TABLE_SCHEMA = 'IHRMIS';

-- FK count (expect 449)
SELECT COUNT(*) AS fk_count
  FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
 WHERE CONSTRAINT_SCHEMA = 'IHRMIS';

-- FLOAT columns remaining (expect 0 after the DECIMAL conversion script)
SELECT COUNT(*) AS float_columns
  FROM INFORMATION_SCHEMA.COLUMNS
 WHERE TABLE_SCHEMA = 'IHRMIS' AND DATA_TYPE = 'float';

-- ENUM_PPST FK pair intact (expect 1 row)
SELECT CONSTRAINT_NAME
  FROM INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS
 WHERE CONSTRAINT_SCHEMA = 'IHRMIS'
   AND CONSTRAINT_NAME = 'fk_ENUM_PPST_Indicator_ENUM_PPST_Strand1';

-- Seed sanity (expect 7 / 3 / 4 / 6)
SELECT (SELECT COUNT(*) FROM ENUM_User_Status)   AS enum_user_status,
       (SELECT COUNT(*) FROM ENUM_User_Type)     AS enum_user_type,
       (SELECT COUNT(*) FROM ENUM_Auth_Provider) AS enum_auth_provider,
       (SELECT COUNT(*) FROM `Role`)             AS role_rows;

-- =====================================================================
-- 2) BOOTSTRAP FIRST LOGIN ACCOUNT (SYS_ADMIN, local email sign-in)
-- =====================================================================
-- BEFORE running this section:
--   a) Replace <ARGON2_HASH> below with a real argon2id hash of a
--      temporary password you choose. Generate it locally with:
--        cd src && node --input-type=module -e \
--          "import argon2 from 'argon2'; console.log(await argon2.hash(process.argv[1]))" \
--          'your-temporary-password'
--   b) The sign-in email must NOT be a @deped.gov.ph address (DepEd
--      accounts must use Google/Microsoft 365 sign-in).
--   c) Change the password via a later self-service flow once Phase 2
--      (changePassword) is implemented; treat the bootstrap password as
--      a one-time secret and store it in a password manager only.

-- 2.1 Person (only given_name is NOT NULL without a default)
INSERT INTO `Person` (`given_name`) VALUES ('System');
SET @person_id = LAST_INSERT_ID();

-- 2.2 Email address linked to that person
INSERT INTO `Email_Address` (`email_address`, `personId`)
VALUES ('admin@example.org', @person_id);
SET @email_id = LAST_INSERT_ID();

-- 2.3 Login account (user_type=1 External, status=1 Active)
INSERT INTO `User` (`username`, `password_hash`, `personId`, `status`, `user_type`,
                    `initial_login`, `created_on`, `updated_on`)
VALUES ('admin@example.org', '<ARGON2_HASH>', @person_id, 1, 1, 1, NOW(), NOW());
SET @user_id = LAST_INSERT_ID();

-- 2.4 Link the email as this user's verified primary local sign-in
INSERT INTO `Auth_Email` (`userId`, `email_addressId`, `is_primary`, `is_verified`,
                          `added_on`, `verified_on`)
VALUES (@user_id, @email_id, 1, 1, NOW(), NOW());

-- 2.5 Grant the SYS_ADMIN role (Role.roleId = 4 in model seeds)
INSERT INTO `User_Role` (`userId`, `roleId`) VALUES (@user_id, 4);
