-- =====================================================================
-- Section 2: ENUM_Res_Doc_Type seeds 55/56 (Issuance / Resolution)
-- Model-first: also present in model seeds (schema.sql). Upsert idempotent.
-- =====================================================================

INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (55, 'Issuance', 'General issuance (e.g. NCC memorandum) not otherwise classified.') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
INSERT INTO `ENUM_Res_Doc_Type` (`doc_type`, `name`, `description`) VALUES (56, 'Resolution', 'Joint resolution (e.g. Joint Resolution No. 1, s. 1994).') ON DUPLICATE KEY UPDATE `name`=VALUES(`name`), `description`=VALUES(`description`);
