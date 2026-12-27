-- 80 level range - Arena Season 8
-- restore the armor quartermasters in Stormwind and Orgrimmar
UPDATE `creature_template` SET `npcflag` = `npcflag`|128|4096 WHERE `entry` IN (
34075, -- Captain Dirgehammer
34078, -- Lieutenant Tristia
40607, -- Knight-Lieutenant T'Maire Sydes
34038, -- Sergeant Thunderhorn
34060, -- Doris Volanthius
34063  -- Blood Guard Zar'shi
);
