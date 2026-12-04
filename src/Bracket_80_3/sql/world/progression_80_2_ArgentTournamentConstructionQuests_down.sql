UPDATE `creature_template` SET `npcflag` = `npcflag`&~2 WHERE `entry` IN (33434, 33435);

DELETE FROM `creature_queststarter` WHERE `quest` IN (13820, 13681, 13627);

DELETE FROM `creature_questender` WHERE `quest` IN (13820, 13681, 13627);

-- 3.2 removed the construction dailies' world targets.
DELETE FROM `creature` WHERE `id` = 33308 AND `guid` BETWEEN 25984 AND 25995;
DELETE FROM `gameobject` WHERE `id` = 194461 AND `guid` BETWEEN 5684 AND 5757;
