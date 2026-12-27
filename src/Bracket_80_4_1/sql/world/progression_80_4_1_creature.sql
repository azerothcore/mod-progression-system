-- 80 level range - Tier 10 & Wrathful Gladiator
-- restore Toravon at Vaulth of Archavon
UPDATE `creature` SET `phaseMask` = 1 WHERE `id` = 38433;

-- restore the Season 8 armor quartermasters hidden in 80_1_2
UPDATE `creature` SET `phaseMask` = 1 WHERE `guid` IN (
133920, -- Captain Dirgehammer
133917, -- Knight-Lieutenant T'Maire Sydes
125693, -- Sergeant Thunderhorn
125691  -- Blood Guard Zar'shi
);
