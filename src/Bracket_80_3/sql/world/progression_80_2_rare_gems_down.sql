-- Rare gems for honor points: patch 3.2 replaces them with the epic ones
DELETE FROM `npc_vendor` WHERE `entry` = 34040 AND `item` IN (36918, 36921, 36924, 36927, 36930, 36933);
