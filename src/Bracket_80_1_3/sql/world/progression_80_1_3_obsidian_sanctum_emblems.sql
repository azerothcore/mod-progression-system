-- Obsidian Sanctum 25-man drakes: Heroism -> Valor
-- Shadron 25M: 31520, Vesperon 25M: 31535, Tenebron 25M: 31534, Sartharion 25M: 31311
-- (10-man drakes remain at Heroism from Bracket_80_1_2 blanket conversion)
UPDATE `creature_loot_template`
SET `Item` = 40753, `Comment` = 'Emblem of Valor'
WHERE `Entry` IN (31520, 31535, 31534, 31311)
AND `Item` = 40752;

-- Realms that ran an earlier version of this file have the emblem row of
-- reference 34349 sitting under reference id 40753, which nothing points at.
-- Move it back before touching it.
UPDATE `reference_loot_template`
SET `Entry` = 34349
WHERE `Entry` = 40753 AND `Item` IN (40752, 40753, 47241);

-- Sartharion (25M) bonus emblem per drake left up: Heroism -> Valor
UPDATE `reference_loot_template`
SET `Item` = 40753, `Comment` = 'Emblem of Valor'
WHERE `Entry` = 34349 AND `Item` IN (40752, 47241);

-- Satchel of Spoils (10M): Emblem of Heroism
UPDATE `item_loot_template`
SET `Item` = 40752, `Comment` = 'Satchel of Spoils - Emblem of Heroism'
WHERE `Entry` = 43347
AND `Item` IN (40752, 47241);

-- Large Satchel of Spoils (25M): Emblem of Valor
UPDATE `item_loot_template`
SET `Item` = 40753, `Comment` = 'Large Satchel of Spoils - Emblem of Valor'
WHERE `Entry` = 43346
AND `Item` IN (40752, 47241);

-- Sartharion (10M) bonus emblem per drake left up: Emblem of Heroism.
-- 10-man links its drake loot modes 2/4/8 to reference 34349 too (azerothcore-wotlk#28666),
-- but that reference is shared with 25-man and turned into Valor above. Give 10-man its own.
SET @REF_OS10_HEROISM = 80130;
DELETE FROM `reference_loot_template` WHERE `Entry` = @REF_OS10_HEROISM;
INSERT INTO `reference_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(@REF_OS10_HEROISM, 40752, 0, 100, 0, 1, 0, 1, 1, 'Emblem of Heroism');

UPDATE `creature_loot_template`
SET `Reference` = @REF_OS10_HEROISM
WHERE `Entry` = 28860 AND `Reference` = 34349 AND `LootMode` IN (2, 4, 8);
