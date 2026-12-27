-- restore NPC vendor of Arena Season 4 in BRD (Grim Guzzler)
UPDATE `creature_template` SET `npcflag`=`npcflag`|128 WHERE `entry` = 28225;

-- restore the Season 4 honor gear vendors in Stormwind (Lieutenant Rachel Vaccar) and Orgrimmar (Legionnaire Teena)
UPDATE `creature_template` SET `npcflag` = `npcflag`|128|4096 WHERE `entry` IN (12778, 12788);
