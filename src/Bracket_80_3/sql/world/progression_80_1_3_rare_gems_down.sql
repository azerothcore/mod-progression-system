-- Rare gems for Emblems of Heroism: patch 3.2 replaces them with the epic ones
DELETE FROM `npc_vendor` WHERE `entry` IN (31580, 31582, 32172) AND `item` IN (36918, 36921, 36924, 36927, 36930, 36933);
