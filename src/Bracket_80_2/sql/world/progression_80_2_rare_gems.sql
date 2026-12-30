-- Rare gems for 10000 honor points, from patch 3.1 until the epic ones replace them in 3.2
DELETE FROM `npc_vendor` WHERE `entry` = 34040 AND `item` IN (36918, 36921, 36924, 36927, 36930, 36933);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `VerifiedBuild`) VALUES
-- Shop list that Lady Palanseer (34043) and Captain O'Neal (34081) share
(34040, 0, 36918, 0, 0, 2588, 0),
(34040, 0, 36921, 0, 0, 2588, 0),
(34040, 0, 36924, 0, 0, 2588, 0),
(34040, 0, 36927, 0, 0, 2588, 0),
(34040, 0, 36930, 0, 0, 2588, 0),
(34040, 0, 36933, 0, 0, 2588, 0);
