-- =====================================================================
-- Section 1: rename Principal I-IV templates to School Principal I-IV
-- Approved migration (2026-12-22). No-op on fresh installs (cleaned bundle
-- already carries the new titles). QS rows link by positionId, unaffected.
-- =====================================================================

UPDATE `Position` SET `position_title` = 'School Principal I' WHERE `position_title` = 'Principal I' AND `position_usage_type` = 0;
UPDATE `Position` SET `position_title` = 'School Principal II' WHERE `position_title` = 'Principal II' AND `position_usage_type` = 0;
UPDATE `Position` SET `position_title` = 'School Principal III' WHERE `position_title` = 'Principal III' AND `position_usage_type` = 0;
UPDATE `Position` SET `position_title` = 'School Principal IV' WHERE `position_title` = 'Principal IV' AND `position_usage_type` = 0;
