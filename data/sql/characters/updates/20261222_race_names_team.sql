-- Each race's faction beside its name (team: 0 Alliance, 1 Horde,
-- 2 neither), so the bridge's faction filters take races added through
-- ChrRaces. The worldserver fills it at startup.
-- Adds the column only when it is missing; safe to run again.

SET @col_exists = (
    SELECT COUNT(*) FROM information_schema.COLUMNS
    WHERE TABLE_SCHEMA = DATABASE()
      AND TABLE_NAME   = 'llm_chatter_race_names'
      AND COLUMN_NAME  = 'team'
);
SET @sql = IF(@col_exists = 0,
    'ALTER TABLE `llm_chatter_race_names` ADD COLUMN `team` TINYINT UNSIGNED NOT NULL DEFAULT 2 AFTER `name`',
    'SELECT 1');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;
