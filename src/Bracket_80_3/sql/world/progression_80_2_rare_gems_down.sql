-- Rare gems, sold since 80_1_3 (emblems) and 80_2 (honor): patch 3.2 replaces them with the epic ones
DELETE FROM `npc_vendor` WHERE `entry` IN (31580, 31582, 32172, 34040) AND `item` IN (36918, 36921, 36924, 36927, 36930, 36933);
