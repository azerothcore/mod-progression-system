-- Season 4 honor gear vendors in Stormwind (Lieutenant Rachel Vaccar) and Orgrimmar (Legionnaire Teena)
-- restore the vendor and repair flags that Bracket_0 removes
UPDATE `creature_template` SET `npcflag` = `npcflag`|128|4096 WHERE `entry` IN (12778, 12788);
