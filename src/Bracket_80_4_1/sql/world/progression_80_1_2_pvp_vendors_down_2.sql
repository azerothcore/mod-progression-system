-- Arena Season 8 armor quartermasters: show again the four that 80_1_2 hides
UPDATE `creature` SET `phaseMask` = 1 WHERE `id` IN (34075, 40607, 34038, 34063) AND `guid` IN (
133920, -- Captain Dirgehammer
133917, -- Knight-Lieutenant T'Maire Sydes
125693, -- Sergeant Thunderhorn
125691  -- Blood Guard Zar'shi
);
