-- Lady Palanseer and Captain O'Neal <Jewelcrafting Quartermaster>: sell again, Bracket_0 takes their vendor flag away
UPDATE `creature_template` SET `npcflag` = `npcflag`|128 WHERE `entry` IN (34043, 34081);
