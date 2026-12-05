BEGIN;

INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (9, 'City in the Clouds', NULL, 'Rocío Espin', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '4190517999',
        'ic27010009', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010009_EN_City_in_the_Clouds_Base_6dab93dee9.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Special', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (10, 'Echo Base', NULL, 'Stephen Zavala', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '8762863430',
        'ic27010010', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010010_EN_Echo_Base_Base_148f28b428.png',
        NULL, NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Special', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (11, 'KCM Mining Facility', NULL, 'Adrien Girod', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '0098910510',
        'ic27010011', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010011_EN_KCM_Mining_Facility_Base_42a26b9e5a.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Special', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (12, 'Mos Eisley', NULL, 'Rocío Espin', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '8699414647',
        'ic27010012', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010012_EN_Mos_Eisley_Base_a7634f7a8b.png', NULL, NULL, '<p></p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Special', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (19, 'Dune Sea', NULL, 'Vincent Dutrait', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '3333690969',
        '09010019', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010019_EN_Dune_Sea_Base_ba0cc6b966.png', NULL,
        NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (20, 'Great Grass Plains', NULL, 'Marc Escachx', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '8977825391',
        '09010020', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010020_EN_Great_Grass_Plains_Base_e2395209e2.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (21, 'Kachirho', NULL, 'Reno', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '5618455889', '09010021', TRUE,
        272, 'https://cdn.starwarsunlimited.com//card_09010021_EN_Kachirho_Base_a4a4ae4499.png', NULL, NULL, '<p></p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (22, 'Shield Generator Complex', NULL, 'Marko Fiedler', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE,
        '7600336275', '09010022', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010022_EN_Shield_Generator_Complex_Base_442629b03f.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (23, 'Bright Tree Village', NULL, 'Reno', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '2826528227',
        '09010023', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010023_EN_Bright_Tree_Village_Base_80848c49cb.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (24, 'Origin Tree', NULL, 'Vincent Dutrait', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '0240829409',
        '09010024', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010024_EN_Origin_Tree_Base_9e9fac4168.png',
        NULL, NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (25, 'Theed Palace', NULL, 'Adrien Girod', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '5121440845',
        '09010025', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010025_EN_Theed_Palace_Base_5240f13151.png',
        NULL, NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (26, 'Tusken Camp', NULL, 'Gabriel Gómez Almenzar', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE,
        '7252516684', '09010026', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010026_EN_Tusken_Camp_Base_61c1493e7b.png', NULL, NULL, '<p></p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (27, 'Bioweapons Lab', NULL, 'Johnny Morrow', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '2232746982',
        '09010027', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010027_EN_Bioweapons_Lab_Base_d44945a6bf.png',
        NULL, NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (28, 'Jundland Wastes', NULL, 'Johnny Morrow', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '8087001946',
        '09010028', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010028_EN_Jundland_Wastes_Base_626c2e4983.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (29, 'Dendroid Wilds', NULL, 'Christian Piccolo', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '8235689435',
        '09010029', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010029_EN_Dendroid_Wilds_Base_69271cf18e.png',
        NULL, NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (30, 'Shadowlands', NULL, 'Johnny Morrow', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '6555104126',
        '09010030', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010030_EN_Shadowlands_Base_182a5210c0.png',
        NULL, NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (31, 'Kyyyalstaad Swamp', NULL, 'Johnny Morrow', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '4907839316',
        '09010031', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010031_EN_Kyyyalstaad_Swamp_Base_d153d7e832.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (32, 'Mos Eisley', NULL, 'Rocío Espin', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '7593539273',
        '09010032', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010032_EN_Mos_Eisley_Base_798c31b57d.png',
        NULL, NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (33, 'Otoh Gunga', NULL, 'Aitor Prieto', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '1170187008',
        '09010033', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010033_EN_Otoh_Gunga_Base_4353ee5a4f.png',
        NULL, NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (34, 'Research Station 9', NULL, 'Johnny Morrow', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '2939276465',
        '09010034', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010034_EN_Research_Station_9_Base_7201cfd1e1.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (19, 'Fortress of the Great Mothers', NULL, 'Rocío Espín', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE,
        '7349221421', '08010019', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010019_EN_Fortress_of_the_Great_Mothers_Base_88cb8bca99.png', NULL,
        NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (20, 'Nevarro City, Restored', NULL, 'Natcha Ngamtweerat', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE,
        '3973342702', '08010020', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010020_EN_Nevarro_City_Restored_Base_1aed0bd306.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (21, 'Emperor''s Throne Room', NULL, 'Adrien Girod', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE,
        '2012318453', '08010021', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010021_EN_Emperor_s_Throne_Room_Base_fe19484027.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (22, 'Kryze Castle', NULL, 'Adrien Girod', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '9742372393',
        '08010022', TRUE, 264, 'https://cdn.starwarsunlimited.com//card_08010022_EN_Kryze_Castle_Base_1189497159.png',
        NULL, NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (23, 'Ancient Henge', NULL, 'Natcha Ngamtweerat', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '5672134899',
        '08010023', TRUE, 264, 'https://cdn.starwarsunlimited.com//card_08010023_EN_Ancient_Henge_Base_2b3ecf6b26.png',
        NULL, NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (24, 'Dragonsnake Bog', NULL, 'Marc Escachx', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '9756609647',
        '08010024', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010024_EN_Dragonsnake_Bog_Base_28f48a9ad0.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (25, 'Emperor''s Observatory', NULL, 'Christian Piccolo', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE,
        '6815244860', '08010025', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010025_EN_Emperor_s_Observatory_Base_f3080311d8.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (26, 'Freetown', NULL, 'Natcha Ngamtweerat', NULL, 30, NULL, NULL, NULL, FALSE, FALSE, FALSE, '8082875787',
        '08010026', TRUE, 264, 'https://cdn.starwarsunlimited.com//card_08010026_EN_Freetown_Base_51e5e9bbbd.png', NULL,
        NULL, '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (9, 'First Battle Memorial', NULL, 'Adrien Girod', NULL, 27, NULL, NULL, NULL, FALSE, FALSE, FALSE, '1352374398',
        'ts26010009', TRUE, 84,
        'https://cdn.starwarsunlimited.com//card_TS_26010009_EN_First_Battle_Memorial_Base_b805aaed41.png', NULL,
        'Epic Action: For each friendly leader unit, give an Experience token to a unit.',
        '<p><strong>Epic Action:</strong> For each friendly leader unit, give an Experience token to a unit.</p>', NULL,
        '<p></p>', NULL, '<p></p>', 'Rare', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (10, 'Dooku''s Palace', NULL, 'Henning Ludvigsen', NULL, 27, NULL, NULL, NULL, FALSE, FALSE, FALSE, '4631699773',
        'ts26010010', TRUE, 84,
        'https://cdn.starwarsunlimited.com//card_TS_26010010_EN_Dooku_s_Palace_Base_06f3c90d57.png', NULL,
        'Epic Action: Play a unit from your hand. It costs 1 resource less for each friendly leader unit.',
        '<p><strong>Epic Action:</strong> Play a unit from your hand. It costs <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"> less for each friendly leader unit.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (11, 'Executioner''s Arena', NULL, 'Adrien Girod', NULL, 27, NULL, NULL, NULL, FALSE, FALSE, FALSE, '1546304694',
        'ts26010011', TRUE, 84,
        'https://cdn.starwarsunlimited.com//card_TS_26010011_EN_Executioner_s_Arena_Base_4be6e99be0.png', NULL,
        'Epic Action: For each friendly leader unit, you may deal 2 damage to a unit.',
        '<p><strong>Epic Action:</strong> For each friendly leader unit, you may deal 2 damage to a unit.</p>', NULL,
        '<p></p>', NULL, '<p></p>', 'Rare', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (12, 'Sundari Palace', NULL, 'Christian Piccolo', NULL, 27, NULL, NULL, NULL, FALSE, FALSE, FALSE, '0344986336',
        'ts26010012', TRUE, 84,
        'https://cdn.starwarsunlimited.com//card_TS_26010012_EN_Sundari_Palace_Base_8d3cfdf09d.png', NULL,
        'Epic Action: For each friendly leader unit, you may resource a card from your hand and ready it. If you do, defeat that many friendly resources at the start of the regroup phase.',
        '<p><strong>Epic Action:</strong> For each friendly leader unit, you may resource a card from your hand and ready it. If you do, defeat that many friendly resources at the start of the regroup phase.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (19, 'Alliance Outpost', NULL, 'Natcha Ngamtweerat', NULL, 26, NULL, NULL, NULL, FALSE, FALSE, FALSE,
        '3469239154', '07010019', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_07010019_EN_Alliance_Outpost_Base_c7a5172a6f.png', NULL,
        'Epic Action [defeat a friendly token]: Give an Experience or Shield token to a unit, or create a Credit token.',
        '<p><strong>Epic Action [defeat a friendly token]:</strong> Give an Experience or Shield token to a unit, or create a Credit token.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (20, 'Daimyo''s Palace', NULL, 'Adrien Girod', NULL, 27, NULL, NULL, NULL, FALSE, FALSE, FALSE, '5043366366',
        '07010020', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_07010020_EN_Daimyo_s_Palace_Base_7ebc724de9.png', NULL,
        'Epic Action: Play a card from your hand, ignoring 1 of its Vigilance, Command, Aggression, or Cunning aspect penalties.',
        '<p><strong>Epic Action:</strong> Play a card from your hand, ignoring 1 of its <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_vigilance_cd5c27a54d.png" alt="icon_vigilance.png">, <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_command_7586b7d888.png" alt="icon_command.png">, <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_aggression_847a987450.png" alt="icon_aggression.png">, or <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cunning_9335911968.png" alt="icon_cunning.png"> aspect penalties.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (21, 'Coaxium Mine', NULL, 'Rocio Espin', NULL, 27, NULL, NULL, NULL, FALSE, FALSE, FALSE, '6862472986',
        '07010021', TRUE, 264, 'https://cdn.starwarsunlimited.com//card_07010021_EN_Coaxium_Mine_Base_8469ed0b5f.png',
        NULL,
        'Epic Action: Play a card from your hand, ignoring 1 of its Vigilance, Command, Aggression, or Cunning aspect penalties.',
        '<p><strong>Epic Action:</strong> Play a card from your hand, ignoring 1 of its <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_vigilance_cd5c27a54d.png" alt="icon_vigilance.png">, <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_command_7586b7d888.png" alt="icon_command.png">, <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_aggression_847a987450.png" alt="icon_aggression.png">, or <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cunning_9335911968.png" alt="icon_cunning.png"> aspect penalties.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (22, 'Aldhani Garrison', NULL, 'Henning Ludvigsen', NULL, 27, NULL, NULL, NULL, FALSE, FALSE, FALSE,
        '2248996839', '07010022', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_07010022_EN_Aldhani_Garrison_Base_25519c6486.png', NULL,
        'Epic Action: Play a card from your hand, ignoring 1 of its Vigilance, Command, Aggression, or Cunning aspect penalties.',
        '<p><strong>Epic Action:</strong> Play a card from your hand, ignoring 1 of its <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_vigilance_cd5c27a54d.png" alt="icon_vigilance.png">, <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_command_7586b7d888.png" alt="icon_command.png">, <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_aggression_847a987450.png" alt="icon_aggression.png">, or <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cunning_9335911968.png" alt="icon_cunning.png"> aspect penalties.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (23, 'Great Pit of Carkoon', NULL, 'Marc Escachx', NULL, 27, NULL, NULL, NULL, FALSE, FALSE, FALSE, '7897278827',
        '07010023', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_07010023_EN_Great_Pit_of_Carkoon_Base_c276398f2e.png', NULL,
        'Epic Action [discard a unit from your hand]: Search your deck for a card named The Sarlacc of Carkoon, reveal it, and draw it.',
        '<p><strong>Epic Action [discard a unit from your hand]:</strong> Search your deck for a card named The Sarlacc of Carkoon, reveal it, and draw it.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Special', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (24, 'Imperial Command Complex', NULL, 'Adrien Girod', NULL, 27, NULL, NULL, NULL, FALSE, FALSE, FALSE,
        '7297371836', '07010024', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_07010024_EN_Imperial_Command_Complex_Base_b48267304b.png', NULL,
        'Epic Action: Play a card from your hand, ignoring 1 of its Vigilance, Command, Aggression, or Cunning aspect penalties.',
        '<p><strong>Epic Action:</strong> Play a card from your hand, ignoring 1 of its <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_vigilance_cd5c27a54d.png" alt="icon_vigilance.png">, <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_command_7586b7d888.png" alt="icon_command.png">, <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_aggression_847a987450.png" alt="icon_aggression.png">, or <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cunning_9335911968.png" alt="icon_cunning.png"> aspect penalties.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (25, 'Contested Caverns', NULL, 'Natcha Ngamtweerat', NULL, 27, NULL, NULL, NULL, FALSE, FALSE, FALSE,
        '0121172430', '07010025', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_07010025_EN_Contested_Caverns_Base_0624e41b8f.png', NULL,
        'Epic Action: Play a card from your hand, ignoring 1 of its Vigilance, Command, Aggression, or Cunning aspect penalties.',
        '<p><strong>Epic Action:</strong> Play a card from your hand, ignoring 1 of its <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_vigilance_cd5c27a54d.png" alt="icon_vigilance.png">, <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_command_7586b7d888.png" alt="icon_command.png">, <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_aggression_847a987450.png" alt="icon_aggression.png">, or <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cunning_9335911968.png" alt="icon_cunning.png"> aspect penalties.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (26, 'Shipbreaking Yard', NULL, 'EJ Dela Cruz', NULL, 26, NULL, NULL, NULL, FALSE, FALSE, FALSE, '2034527101',
        '07010026', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_07010026_EN_Shipbreaking_Yard_Base_8cd9e2115d.png', NULL,
        'Epic Action: Discard 3 cards from your deck. You may return a card discarded this way to the top of your deck.',
        '<p><strong>Epic Action:</strong> Discard 3 cards from your deck. You may return a card discarded this way to the top of your deck.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (1, 'Darth Vader', 'No One to Stop Us', 'David Buisán', 7, 7, 5, NULL, NULL, TRUE, FALSE, FALSE, '5222380842',
        'ic27010001', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010001_EN_Darth_Vader_Leader_e38035b2d1.png',
        'https://cdn.starwarsunlimited.com//card_IC_27010001_EN_Darth_Vader_Leader_Unit_9091ef8548.png',
        'Action [1 resource, Exhaust, defeat a friendly unit]: Draw a card and heal 2 damage from your base.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>, defeat a friendly unit]:</strong> Draw a card and heal 2 damage from your base.</p>',
        'On Attack: You may defeat another friendly unit. If you do, draw a card and heal 2 damage from your base.',
        '<p><strong>On Attack:</strong> You may defeat another friendly unit. If you do, draw a card and heal 2 damage from your base.</p>',
        'Epic Action: If you control 7 or more resources, deploy this leader. (Flip him, ready him, and move him to the ground arena.',
        '<p><strong>Epic Action:</strong> If you control 7 or more resources, deploy this leader. <i>(Flip him, ready him, and move him to the ground arena.</p>',
        'Special', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (2, 'Rey', 'In Balance', 'Robynn Frauhn', 5, 6, 3, NULL, NULL, TRUE, FALSE, FALSE, '9168764334', 'ic27010002',
        TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010002_EN_Rey_Leader_c70c98a6c3.png',
        'https://cdn.starwarsunlimited.com//card_IC_27010002_EN_Rey_Leader_Unit_458a7767a5.png',
        'Action [1 resource, Exhaust]: Give an Experience token to a damaged unit.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Give an Experience token to a damaged unit.</p>',
        'On Attack: You may give an Experience token to a damaged unit.',
        '<p><strong>On Attack:</strong> You may give an Experience token to a damaged unit.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (3, 'Kylo Ren', 'Supreme Leader', 'Gabriel Gómez Almenzar', 5, 3, 5, NULL, NULL, TRUE, FALSE, FALSE,
        '4299826378', 'ic27010003', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010003_EN_Kylo_Ren_Leader_ecde5869c5.png',
        'https://cdn.starwarsunlimited.com//card_IC_27010003_EN_Kylo_Ren_Leader_Unit_fc7d351765.png',
        'Action [Exhaust, discard a card from your hand]: Give an Experience token to a unit.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>, discard a card from your hand]:</strong> Give an Experience token to a unit.</p>',
        'When Deployed: You may return a unit from your discard pile to your hand.',
        '<p><strong>When Deployed:</strong> You may return a unit from your discard pile to your hand.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (4, 'Mace Windu', 'Here With Backup', 'David Hovey', 6, 7, 4, NULL, NULL, TRUE, FALSE, FALSE, '5193918770',
        'ic27010004', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010004_EN_Mace_Windu_Leader_b75377ce60.png',
        'https://cdn.starwarsunlimited.com//card_IC_27010004_EN_Mace_Windu_Leader_Unit_cee4efc3d7.png',
        'Action [1 resource, Exhaust]: Attack with a unit. It gains Restore 2 for this attack. (When it attacks, heal 2 damage from your base.)',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Attack with a unit. It gains <strong>Restore 2</strong> for this attack. <i>(When it attacks, heal 2 damage from your base.)</i></p>', 'Restore 2
When Deployed: Resource the top card of your deck.',
        '<p><strong>Restore 2</strong></p><p><strong>When Deployed:</strong> Resource the top card of your deck.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (5, 'Darth Maul', 'Mechanism of Menace', 'Patrick Brown', 5, 5, 4, NULL, NULL, TRUE, FALSE, FALSE, '1806895869',
        'ic27010005', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010005_EN_Darth_Maul_Leader_62ce6a5635.png',
        'https://cdn.starwarsunlimited.com//card_IC_27010005_EN_Darth_Maul_Leader_Unit_c6c3ba0bd1.png',
        'Action [1 resource, Exhaust]: Deal 1 damage to a unit.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Deal 1 damage to a unit.</p>',
        'On Attack: You may deal 1 damage to a unit.',
        '<p><strong>On Attack:</strong> You may deal 1 damage to a unit.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (6, 'Luke Skywalker', 'I Have to Face Him', 'Joshua Cairos', 6, 6, 4, NULL, NULL, TRUE, FALSE, FALSE,
        '9304999994', 'ic27010006', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010006_EN_Luke_Skywalker_Leader_35dab00f2e.png',
        'https://cdn.starwarsunlimited.com//card_IC_27010006_EN_Luke_Skywalker_Leader_Unit_de75510276.png',
        'Draw 2 more cards in your starting hand.', '<p>Draw 2 more cards in your starting hand.</p>', 'Overwhelm (When attacking an enemy unit, deal excess damage to the opponent''s base.)
On Attack: You may discard a card from your hand. If you do, this unit gets +2/+0 for this attack.',
        '<p><strong>Overwhelm</strong> <i>(When attacking an enemy unit, deal excess damage to the opponent''s base.)</i></p><p><strong>On Attack:</strong> You may discard a card from your hand. If you do, this unit gets <strong>+2</strong>/<strong>+0</strong> for this attack.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (7, 'Asajj Ventress', 'Bald and Beautiful', 'Jessi Ochse', 6, 6, 5, NULL, NULL, TRUE, FALSE, FALSE, '4854582613',
        'ic27010007', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010007_EN_Asajj_Ventress_Leader_bb8f15e405.png',
        'https://cdn.starwarsunlimited.com//card_IC_27010007_EN_Asajj_Ventress_Leader_Unit_f0f167239a.png',
        'Action [Exhaust]: Attack with a unit. After completing this attack, if the attacker survived, you may ready a resource.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Attack with a unit. After completing this attack, if the attacker survived, you may ready a resource.</p>', 'Saboteur (When this unit attacks, ignore Sentinel and defeat the defender''s Shields.)
On Attack: You may ready a resource.',
        '<p><strong>Saboteur</strong> <i>(When this unit attacks, ignore Sentinel and defeat the defender''s Shields.)</i></p><p><strong>On Attack:</strong> You may ready a resource.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (8, 'Princess Leia', 'On a Diplomatic Mission', 'David Buisán', 6, 7, 4, NULL, NULL, TRUE, FALSE, FALSE,
        '9505461983', 'ic27010008', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010008_EN_Princess_Leia_Leader_b5f3549844.png',
        'https://cdn.starwarsunlimited.com//card_IC_27010008_EN_Princess_Leia_Leader_Unit_ebc1524673.png', 'Action [1 resource, Exhaust]: Draw a card, 
then put a card from your hand on the top or bottom of your deck.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Draw a card,  then put a card from your hand on the top or bottom of your deck.</p>',
        'On Attack: Draw a card, then put a card from your hand on the top or bottom of your deck.',
        '<p><strong>On Attack:</strong> Draw a card, then put a card from your hand on the top or bottom of your deck.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader. (Flip her, ready her, and move her to the ground arena.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader. <i>(Flip her, ready her, and move her to the ground arena.</p>',
        'Special', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (1, 'Asajj Ventress', 'No Time For Regret', 'Ivan Dedov', 5, 6, 3, NULL, NULL, TRUE, FALSE, FALSE, '8487171598',
        '09010001', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010001_EN_Asajj_Ventress_Leader_124235927c.png',
        'https://cdn.starwarsunlimited.com//card_09010001_EN_Asajj_Ventress_Leader_Unit_550c997cf8.png',
        'Action [Exhaust]: Attack with a unit. For this attack, replace any Raid it has or gains with Restore, or vice versa.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Attack with a unit. For this attack, replace any <strong>Raid</strong> it has or gains with <strong>Restore</strong>, or vice versa.</p>', 'Restore 2
Action: Attack with a unit. For this attack, replace any Raid it has or gains with Restore, or vice versa.',
        '<p><strong>Restore 2</strong></p><p><strong>Action:</strong> Attack with a unit. For this attack, replace any <strong>Raid</strong> it has or gains with Restore, or vice versa.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (2, 'Maz Kanata', 'Eclectic Pirate Queen', 'Gabriel Gómez Almenzar', 6, 4, 4, NULL, NULL, TRUE, FALSE, FALSE,
        '3127897445', '09010002', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010002_EN_Maz_Kanata_Leader_20c31be47d.png',
        'https://cdn.starwarsunlimited.com//card_09010002_EN_Maz_Kanata_Leader_Unit_2f27a9a774.png',
        'Action [Exhaust]: Play a Fringe or Underworld unit from your hand. It costs 1 resource less. Give a Weakness token to it.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]: </strong>Play a <strong><i>Fringe</i></strong> or <strong><i>Underworld</i></strong> unit from your hand. It costs <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"> less. Give a Weakness token to it.</p>', 'Hidden (This unit can''t be attacked if she was deployed this phase.)
Action: Play a Fringe or Underworld unit from your hand. It costs 1 resource less. Give a Weakness token to it.',
        '<p><strong>Hidden</strong> <i>(This unit can''t be attacked if she was deployed this phase.)</i></p><p><strong>Action: </strong>Play a <strong><i>Fringe</i></strong> or <strong><i>Underworld</i></strong> unit from your hand. It costs <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"> less. Give a Weakness token to it.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (3, 'Doctor Hemlock', 'Emotion Has No Place Here', 'Gabriel Gómez Almenzar', 6, 6, 3, NULL, NULL, TRUE, FALSE,
        FALSE, '3060442176', '09010003', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010003_EN_Doctor_Hemlock_Leader_3cd86b1fc8.png',
        'https://cdn.starwarsunlimited.com//card_09010003_EN_Doctor_Hemlock_Leader_Unit_023c7146ec.png',
        'Action [1 resource, Exhaust]: Give a Weakness token to a unit without a Weakness token on it.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]: </strong>Give a Weakness token to a unit without a Weakness token on it.</p>',
        'On Attack: You may give a Weakness token to a unit.',
        '<p><strong>On Attack: </strong>You may give a Weakness token to a unit.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (4, 'Grand Moff Tarkin', 'Tyrant of the Outer Rim', 'Joshua Cairos', 9, 12, 2, NULL, NULL, TRUE, FALSE, FALSE,
        '1535458352', '09010004', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010004_EN_Grand_Moff_Tarkin_Leader_503a149a43.png',
        'https://cdn.starwarsunlimited.com//card_09010004_EN_The_Death_Star_Leader_Unit_408d93e214.png',
        'Ignore the aspect penalties on upgrades with Fortify you play.',
        '<p>Ignore the aspect penalties on upgrades with <strong>Fortify</strong> you play.</p>', 'Ignore the aspect penalties on upgrades with Fortify you play.
When the regroup phase starts: You may defeat a base with 10 or less remaining HP.',
        '<p>Ignore the aspect penalties on upgrades with <strong>Fortify</strong> you play.</p><p><strong>When the regroup phase starts: </strong>You may defeat a base with <strong>10</strong> or less remaining HP.</p>',
        'Epic Action: If you control 9 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 9 or more resources, deploy this leader.</p>', 'Special',
        '''Space''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (5, 'Jar Jar Binks', 'Bombad General', 'Marc Escachx', 6, 5, 4, NULL, NULL, TRUE, FALSE, FALSE, '5606867456',
        '09010005', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010005_EN_Jar_Jar_Binks_Leader_a91846f0c3.png',
        'https://cdn.starwarsunlimited.com//card_09010005_EN_Jar_Jar_Binks_Leader_Unit_1d38541624.png',
        'Action [1 resource, Exhaust]: If you gave a token upgrade to a unit this phase, deal 1 damage to a unit and heal 1 damage from a base.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]: </strong>If you gave a token upgrade to a unit this phase, deal 1 damage to a unit and heal 1 damage from a base.</p>', 'Shielded (When you deploy this leader, give a Shield token to him.)
On Attack: If you gave a token upgrade to a unit this phase, you may deal 1 damage to a unit and heal 1 damage from a base.',
        '<p><strong>Shielded</strong> <i>(When you deploy this leader, give a Shield token to him.)</i></p><p><strong>On Attack: </strong>If you gave a token upgrade to a unit this phase, you may deal 1 damage to a unit and heal 1 damage from a base.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (6, 'Omega', 'Close Your Eyes and Focus', 'Gabriel Gómez Almenzar', 5, 7, 2, NULL, NULL, TRUE, FALSE, FALSE,
        '5495312929', '09010006', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010006_EN_Omega_Leader_64441186d3.png',
        'https://cdn.starwarsunlimited.com//card_09010006_EN_Omega_Leader_Unit_635bb3e94a.png',
        'Action [1 resource, Exhaust]: Attack with a Heroism unit. It gains Grit for this attack. (It gets +1/+0 for each damage on it.)',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]: </strong>Attack with a <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_heroism_895bfc1dc1.png" alt="icon_heroism.png"> unit. It gains <strong>Grit</strong> for this attack. <i>(It gets <strong>+1</strong>/<strong>+0</strong> for each damage on it.)</i></p>',
        'Other friendly Heroism units gain Grit.',
        '<p>Other friendly <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_heroism_895bfc1dc1.png" alt="icon_heroism.png"> units gain <strong>Grit</strong>.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (7, 'Darth Vader', 'Might of the Empire', 'Kyle Petchock', 6, 5, 5, NULL, NULL, TRUE, FALSE, FALSE, '0645623807',
        '09010007', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010007_EN_Darth_Vader_Leader_10e58bc113.png',
        'https://cdn.starwarsunlimited.com//card_09010007_EN_Darth_Vader_Leader_Unit_936e4a4711.png',
        'Friendly units that cost 3 or more gain Raid 1.',
        '<p>Friendly units that cost 3 or more gain <strong>Raid 1</strong>.</p>', 'Raid 1
Other friendly units that cost 3 or more gain Raid 1.',
        '<p><strong>Raid 1</strong></p><p>Other friendly units that cost 3 or more gain Raid 1.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (8, 'General Grievous', 'Separatist Warlord', 'Joshua Cairos', 5, 6, 3, NULL, NULL, TRUE, FALSE, FALSE,
        '8755852999', '09010008', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010008_EN_General_Grievous_Leader_fc88cd185e.png',
        'https://cdn.starwarsunlimited.com//card_09010008_EN_General_Grievous_Leader_Unit_0b141cdd89.png',
        'Action [Exhaust]: Play 2 units from your hand (one at a time, paying their costs).',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Play 2 units from your hand <i>(one at a time, paying their costs)</i>.</p>',
        'While you control more units than an opponent, this unit gets +3/+0.',
        '<p>While you control more units than an opponent, this unit gets <strong>+3</strong>/<strong>+0</strong>.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (9, 'Chewbacca', 'Relentless Rebel', 'David Buisán', 5, 6, 3, NULL, NULL, TRUE, FALSE, FALSE, '8052149677',
        '09010009', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010009_EN_Chewbacca_Leader_941dcc31bd.png',
        'https://cdn.starwarsunlimited.com//card_09010009_EN_Chewbacca_Leader_Unit_87e39524eb.png',
        'Action [2 resources, Exhaust]: Attack with a unit, even if it''s exhausted. It can''t attack bases for this attack.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_2_cd0914a233.png" alt="icon_cost_2.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]: </strong>Attack with a unit, even if it''s exhausted. It can''t attack bases for this attack.</p>',
        'Action: Attack with a unit, even if it''s exhausted. It can''t attack bases for this attack. Use this ability only once each round.',
        '<p><strong>Action: </strong>Attack with a unit, even if it''s exhausted. It can''t attack bases for this attack. Use this ability only once each round.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Special',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (10, 'Tarfful', 'Fighting from the Shadowlands', 'Marc Escachx', 6, 7, 3, NULL, NULL, TRUE, FALSE, FALSE,
        '8831574910', '09010010', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010010_EN_Tarfful_Leader_533779f88e.png',
        'https://cdn.starwarsunlimited.com//card_09010010_EN_Tarfful_Leader_Unit_f48a9cb372.png',
        'Action [2 resources, Exhaust, discard a card from your hand]: Create a Beast token.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_2_cd0914a233.png" alt="icon_cost_2.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>, discard a card from your hand]:</strong> Create a Beast token.</p>', 'Sentinel (Enemy units in this arena must attack a Sentinel when they attack you.)
On Attack: You may pay 1 resource. If you do, create a Beast token.',
        '<p><strong>Sentinel</strong> <i>(Enemy units in this arena must attack a Sentinel when they attack you.)</i></p><p><strong>On Attack: </strong>You may pay <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png">. If you do, create a Beast token.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (11, 'Darth Sidious', 'There Is No Mercy', 'Johnny Morrow', 6, 5, 4, NULL, NULL, TRUE, FALSE, FALSE,
        '9117601313', '09010011', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010011_EN_Darth_Sidious_Leader_3c96c8d0b9.png',
        'https://cdn.starwarsunlimited.com//card_09010011_EN_Darth_Sidious_Leader_Unit_97dab58a45.png',
        'When you deal 4 or more damage to a unit or base: You may exhaust this leader. If you do, deal 1 damage to a different unit or base.',
        '<p><strong>When you deal 4 or more damage to a unit or base: </strong>You may exhaust this leader. If you do, deal 1 damage to a different unit or base.</p>', 'Hidden (This unit can''t be attacked if he was deployed this phase.)
When you deal 4 or more damage to a unit or base: You may deal 1 damage to a different unit or base.',
        '<p><strong>Hidden</strong> <i>(This unit can''t be attacked if he was deployed this phase.)</i></p><p><strong>When you deal 4 or more damage to a unit or base: </strong>You may deal 1 damage to a different unit or base.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (12, 'Poggle the Lesser', 'Let the Executions Begin', 'Aitor Prieto', 5, 6, 1, NULL, NULL, TRUE, FALSE, FALSE,
        '6595435691', '09010012', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010012_EN_Poggle_the_Lesser_Leader_134a7d3bcd.png',
        'https://cdn.starwarsunlimited.com//card_09010012_EN_Poggle_the_Lesser_Leader_Unit_f44ed19623.png',
        'Action [1 resource, Exhaust]: Ready a friendly Creature unit and deal 1 damage to it.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]: </strong>Ready a friendly <strong><i>Creature</i></strong> unit and deal 1 damage to it.</p>', 'When Deployed: Create a Beast token.
On Attack: You may ready a friendly Creature unit and deal 1 damage to it.',
        '<p><strong>When Deployed: </strong>Create a Beast token.</p><p><strong>On Attack: </strong>You may ready a friendly <strong><i>Creature</i></strong> unit and deal 1 damage to it.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (13, 'Cham Syndulla', 'Hammer of Ryloth', 'Ivan Shavrin', 6, 8, 3, NULL, NULL, TRUE, FALSE, FALSE, '2026544379',
        '09010013', TRUE, 272,
        'https://cdn.starwarsunlimited.com//card_09010013_EN_Cham_Syndulla_Leader_bc82c54d40.png',
        'https://cdn.starwarsunlimited.com//card_09010013_EN_Cham_Syndulla_Leader_Unit_ddecaeb3e1.png',
        'When non-combat damage is dealt to a friendly unit or base: You may exhaust this leader. If you do, deal 1 damage to an enemy unit or base.',
        '<p><strong>When non-combat damage is dealt to a friendly unit or base: </strong>You may exhaust this leader. If you do, deal 1 damage to an enemy unit or base.</p>',
        'When non-combat damage is dealt to a friendly unit or base: You may deal 1 damage to an enemy unit or base.',
        '<p><strong>When non-combat damage is dealt to a friendly unit or base:</strong> You may deal 1 damage to an enemy unit or base.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (14, 'Wicket', 'Few Greater Battles to Fight', 'Reno', 4, 5, 2, NULL, NULL, TRUE, FALSE, FALSE, '8333035317',
        '09010014', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010014_EN_Wicket_Leader_2c70850c7b.png',
        'https://cdn.starwarsunlimited.com//card_09010014_EN_Wicket_Leader_Unit_e9f06ed592.png',
        'When a friendly unit attacks a unit that costs more than it: You may exhaust this leader. If you do, draw a card.',
        '<p><strong>When a friendly unit attacks a unit that costs more than it: </strong>You may exhaust this leader. If you do, draw a card.</p>',
        'On Attack: If you control a unit that costs 3 or less, draw a card.',
        '<p><strong>On Attack: </strong>If you control a unit that costs 3 or less, draw a card.</p>',
        'Epic Action: If you control 4 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 4 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (15, 'Bossk', 'Cruel Hunter', 'Kyle Petchock', 5, 5, 4, NULL, NULL, TRUE, FALSE, FALSE, '9900684268', '09010015',
        TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010015_EN_Bossk_Leader_023e2666d9.png',
        'https://cdn.starwarsunlimited.com//card_09010015_EN_Bossk_Leader_Unit_5a1de9bcdc.png',
        'Action [Exhaust]: Heal 1 damage from a damaged enemy unit and give a Weakness token to it.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]: </strong>Heal 1 damage from a damaged enemy unit and give a Weakness token to it.</p>',
        'On Attack: You may deal 2 damage to a unit with a token upgrade on it. (Shield and Weakness tokens are token upgrades.)',
        '<p><strong>On Attack: </strong>You may deal 2 damage to a unit with a token upgrade on it. <i>(Shield and Weakness tokens are token upgrades.)</i></p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (16, 'Maul', 'Old Master', 'Borja Pindado', 7, 6, 5, NULL, NULL, TRUE, FALSE, FALSE, '1565669348', '09010016',
        TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010016_EN_Maul_Leader_bde4764f2f.png',
        'https://cdn.starwarsunlimited.com//card_09010016_EN_Maul_Leader_Unit_ba63e19d39.png',
        'Action [Exhaust]: Play a unit from your hand. It costs 1 resource less. Then, defeat it. (When Played abilities resolve after the unit is defeated.)',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]: </strong>Play a unit from your hand. It costs <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"> less. Then, defeat it. <i>(When Played abilities resolve after the unit is defeated.)</i></p>', 'Shielded
When Deployed: You may play a unit that was defeated this phase from your discard pile. It costs 5 resources less.',
        '<p><strong>Shielded</strong></p><p><strong>When Deployed:</strong> You may play a unit that was defeated this phase from your discard pile. It costs <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_5_8d084f8bb2.png" alt="icon_cost_5.png"> less.</p>',
        'Epic Action: If you control 7 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 7 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (17, 'Osha', 'Haunted By Her Past', 'Robynn Frauhn', 6, 6, 5, NULL, NULL, TRUE, FALSE, FALSE, '9853778959',
        '09010017', TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010017_EN_Osha_Leader_c54f5d9779.png',
        'https://cdn.starwarsunlimited.com//card_09010017_EN_Osha_Leader_Unit_d0784c88c0.png',
        'Action [Exhaust]: If a friendly Heroism unit was defeated this phase, play a Villainy unit from your resources, ignoring its Villainy aspect penalties. If you do, you may resource a card from your hand.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]: </strong>If a friendly <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_heroism_895bfc1dc1.png" alt="icon_heroism.png"> unit was defeated this phase, play a <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_villainy_ea34258f27.png" alt="icon_villainy.png"> unit from your resources, ignoring its <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_villainy_ea34258f27.png" alt="icon_villainy.png"> aspect penalties. If you do, you may resource a card from your hand.</p>', 'Saboteur
Action: Play a Villainy unit from your resources, ignoring its Villainy aspect penalties. If you do, you may resource a card from your hand.',
        '<p><strong>Saboteur</strong></p><p><strong>Action: </strong>Play a <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_villainy_ea34258f27.png" alt="icon_villainy.png"> unit from your resources, ignoring its <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_villainy_ea34258f27.png" alt="icon_villainy.png"> aspect penalties. If you do, you may resource a card from your hand.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action: </strong>If you control 6 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (18, 'The Warrior', 'Deft Duelist', 'Reno', 5, 6, 3, NULL, NULL, TRUE, FALSE, FALSE, '2327086062', '09010018',
        TRUE, 272, 'https://cdn.starwarsunlimited.com//card_09010018_EN_The_Warrior_Leader_d985692530.png',
        'https://cdn.starwarsunlimited.com//card_09010018_EN_The_Warrior_Leader_Unit_a758a2c38c.png',
        'Action [1 resource, Exhaust]: Play a unit with 3 or less power from your hand (paying its cost) and give it Ambush for this phase.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]: </strong>Play a unit with <strong>3</strong> or less power from your hand <i>(paying its cost)</i> and give it <strong>Ambush</strong> for this phase.</p>', 'Ambush (When you deploy this leader, she may immediately attack an enemy unit.)
Raid 1 (This unit gets +1/+0 while attacking.)',
        '<p><strong>Ambush</strong> <i>(When you deploy this leader, she may immediately attack an enemy unit.)</i></p><p><strong>Raid 1</strong> <i>(This unit gets <strong>+1</strong>/<strong>+0</strong> while attacking.)</i></p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (1, 'The Armorer', 'Steel Shapes Us', 'Reno', 5, 6, 4, NULL, NULL, TRUE, FALSE, FALSE, '5191367506', '08010001',
        TRUE, 264, 'https://cdn.starwarsunlimited.com//card_08010001_EN_The_Armorer_Leader_7f473bab82.png',
        'https://cdn.starwarsunlimited.com//card_08010001_EN_The_Armorer_Leader_Unit_9fbc14591b.png',
        'Action [Exhaust]: Play an upgrade from your resources on a unit that entered play this phase (paying its cost). If you do, resource the top card of your deck.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Play an upgrade from your resources on a unit that entered play this phase <i>(paying its cost)</i>. If you do, resource the top card of your deck.</p>',
        'When Attack Ends: You may play an upgrade from your resources on a friendly unit. If you do, resource the top card of your deck.',
        '<p><strong>When Attack Ends:</strong> You may play an upgrade from your resources on a friendly unit. If you do, resource the top card of your deck.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (2, 'Fennec Shand', 'Ready for War', 'Envar Entertainment', 4, 4, 3, NULL, NULL, TRUE, FALSE, FALSE,
        '8844391252', '08010002', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010002_EN_Fennec_Shand_Leader_d3ee03d11a.png',
        'https://cdn.starwarsunlimited.com//card_08010002_EN_Fennec_Shand_Leader_Unit_3c9fdc1a36.png',
        'Action [1 resource, Exhaust, exhaust a friendly unit]: Play a unit from your hand (paying its cost). It enters play ready.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>, exhaust a friendly unit]:</strong> Play a unit from your hand <i>(paying its cost)</i>. It enters play ready.</p>', 'Saboteur
Action [1 resource, exhaust a friendly unit]: Play a unit from your hand. It enters play ready.',
        '<p><strong>Saboteur</strong></p><p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, exhaust a friendly unit]:</strong> Play a unit from your hand. It enters play ready.</p>',
        'Epic Action: If you control 4 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 4 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (3, 'Baylan Skoll', 'Power Beyond Dream', 'Reno', 5, 6, 4, NULL, NULL, TRUE, FALSE, FALSE, '1629218824',
        '08010003', TRUE, 264, 'https://cdn.starwarsunlimited.com//card_08010003_EN_Baylan_Skoll_Leader_b845e7520d.png',
        'https://cdn.starwarsunlimited.com//card_08010003_EN_Baylan_Skoll_Leader_Unit_dcb5a48b65.png',
        'Action [1 resource, Exhaust]: Give a friendly unit +2/+2 for this phase if it''s the only unit you control in its arena.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Give a friendly unit <strong>+2</strong>/<strong>+2</strong> for this phase if it''s the only unit you control in its arena.</p>',
        'On Attack: You may give a friendly unit +2/+2 and Sentinel for this phase if it''s the only non-leader unit you control in its arena. (Enemy units in its arena must attack a Sentinel when they attack you.)',
        '<p><strong>On Attack:</strong> You may give a friendly unit <strong>+2</strong>/<strong>+2</strong> and <strong>Sentinel</strong> for this phase if it''s the only non-leader unit you control in its arena. <i>(Enemy units in its arena must attack a Sentinel when they attack you.)</i></p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (4, 'Grand Admiral Thrawn', 'Victory is Mine', 'Johnny Morrow', 8, 8, 5, NULL, NULL, TRUE, FALSE, FALSE,
        '1997690465', '08010004', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010004_EN_Grand_Admiral_Thrawn_Leader_2700e21a07.png',
        'https://cdn.starwarsunlimited.com//card_08010004_EN_Grand_Admiral_Thrawn_Leader_Unit_91cfd5917f.png',
        'Action [Exhaust]: Attack with a unit. It gains Restore 2 for this attack if you control the same number of units as the defending player.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Attack with a unit. It gains <strong>Restore 2</strong> for this attack if you control the same number of units as the defending player.</p>', 'Restore 2
On Attack: If you control more units than the defending player, you may defeat a non-leader unit they control.',
        '<p><strong>Restore 2</strong></p><p><strong>On Attack:</strong> If you control more units than the defending player, you may defeat a non-leader unit they control.</p>',
        'Epic Action: If you control 8 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 8 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (5, 'Luke Skywalker', 'I Can Save Him', 'David Buisán', 7, 7, 6, NULL, NULL, TRUE, FALSE, FALSE, '6397550626',
        '08010005', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010005_EN_Luke_Skywalker_Leader_6431bba672.png',
        'https://cdn.starwarsunlimited.com//card_08010005_EN_Luke_Skywalker_Leader_Unit_4b37986e1c.png',
        'When a friendly unit''s attack ends: You may exhaust this leader. If you do, heal 1 damage from that unit.',
        '<p><strong>When a friendly unit''s attack ends:</strong> You may exhaust this leader. If you do, heal 1 damage from that unit.</p>',
        'When a friendly unit''s attack ends: Heal 2 damage from that unit or from your base.',
        '<p><strong>When a friendly unit''s attack ends:</strong> Heal 2 damage from that unit or from your base.</p>',
        'Epic Action: If you control 7 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 7 or more resources, deploy this leader.</p>', 'Special',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (6, 'Sabine Wren', 'Bargaining on Belief', 'Johnny Morrow', 5, 5, 3, NULL, NULL, TRUE, FALSE, FALSE,
        '6706120928', '08010006', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010006_EN_Sabine_Wren_Leader_b8a0222c27.png',
        'https://cdn.starwarsunlimited.com//card_08010006_EN_Sabine_Wren_Leader_Unit_59ce76bb8e.png',
        'Action [Exhaust]: An opponent gives 2 Advantage tokens to a unit they control. If they do, the next unit you play this phase gains Shielded for this phase. (When you play that unit, give a Shield token to it.)',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> An opponent gives 2 Advantage tokens to a unit they control. If they do, the next unit you play this phase gains <strong>Shielded</strong> for this phase. <i>(When you play that unit, give a Shield token to it.)</i></p>',
        'On Attack: The next unit you play this phase gains Shielded for this phase.',
        '<p><strong>On Attack:</strong> The next unit you play this phase gains <strong>Shielded</strong> for this phase.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (7, 'Grand Admiral Sloane', 'Holding the Empire Together', 'Kevin Sidharta', 5, 5, 4, NULL, NULL, TRUE, FALSE,
        FALSE, '6779170431', '08010007', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010007_EN_Grand_Admiral_Sloane_Leader_2d2b9c6a51.png',
        'https://cdn.starwarsunlimited.com//card_08010007_EN_Grand_Admiral_Sloane_Leader_Unit_b4a9c48cf0.png', 'Action [Exhaust]: Choose one:
Give each ground unit Sentinel and Overwhelm for this phase.
Give each space unit Sentinel and Overwhelm for this phase.
',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Choose one:</p><ul><li>Give each ground unit <strong>Sentinel</strong> and <strong>Overwhelm</strong> for this phase.</li><li>Give each space unit Sentinel and Overwhelm for this phase.</li></ul>', 'Overwhelm
Each other friendly unit gains Overwhelm and Sentinel.',
        '<p><strong>Overwhelm</strong></p><p>Each other friendly unit gains Overwhelm and <strong>Sentinel</strong>.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (8, 'Moff Gideon', 'Indomitable Warlord', 'Johnny Morrow', 7, 8, 5, NULL, NULL, TRUE, FALSE, FALSE, '3621912835',
        '08010008', TRUE, 264, 'https://cdn.starwarsunlimited.com//card_08010008_EN_Moff_Gideon_Leader_b939d8621a.png',
        'https://cdn.starwarsunlimited.com//card_08010008_EN_Moff_Gideon_Leader_Unit_a9c39a1bfe.png',
        'Action [Exhaust]: If a friendly Imperial unit was defeated this phase, play a unit from your hand. It costs 1 resource less.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> If a friendly <strong><i>Imperial</i></strong> unit was defeated this phase, play a unit from your hand. It costs <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png"> less.</p>',
        'This unit gains each of the following keywords if it is on an Imperial unit in your discard pile: Ambush, Grit, Hidden, Overwhelm, Saboteur, Sentinel, Shielded, Support.',
        '<p>This unit gains each of the following <strong>keywords</strong> if it is on an <strong><i>Imperial</i></strong> unit in your discard pile: <strong>Ambush</strong>, <strong>Grit</strong>, <strong>Hidden</strong>, <strong>Overwhelm</strong>, <strong>Saboteur</strong>, <strong>Sentinel</strong>, <strong>Shielded</strong>, <strong>Support</strong>.</p>',
        'Epic Action: If you control 7 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 7 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (9, 'Ahsoka Tano', 'Trust in the Force', 'Robynn Frauhn', 6, 6, 5, NULL, NULL, TRUE, FALSE, FALSE, '3086126864',
        '08010009', TRUE, 264, 'https://cdn.starwarsunlimited.com//card_08010009_EN_Ahsoka_Tano_Leader_d77ad232df.png',
        'https://cdn.starwarsunlimited.com//card_08010009_EN_Ahsoka_Tano_Leader_Unit_7706c936d3.png',
        'Action [Exhaust]: Choose a unit with less power than a friendly unit. It gets +2/+0 for this phase.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Choose a unit with less power than a friendly unit. It gets <strong>+2</strong>/<strong>+0</strong> for this phase.</p>', 'Support (When you deploy this leader, you may attack with another unit. It gains this unit''s other abilities for this attack.)
On Attack: You may give a unit with less power than this unit +2/+0 for this phase.',
        '<p><strong>Support</strong> <i>(When you deploy this leader, you may attack with another unit. It gains this unit''s other abilities for this attack.)</i></p><p><strong>On Attack:</strong> You may give a unit with less power than this unit <strong>+2</strong>/<strong>+0</strong> for this phase.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (10, 'Bo-Katan Kryze', 'Reclaiming Mandalore', 'Reno', 10, 7, 4, NULL, NULL, TRUE, FALSE, FALSE, '9315814672',
        '08010010', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010010_EN_Bo_Katan_Kryze_Leader_6f767daa86.png',
        'https://cdn.starwarsunlimited.com//card_08010010_EN_Bo_Katan_Kryze_Leader_Unit_3415d1bac1.png',
        'Action [2 resources, Exhaust]: If you control a unit in each arena, create a Mandalorian token.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_2_cd0914a233.png" alt="icon_cost_2.png"><strong>, </strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> If you control a unit in each arena, create a Mandalorian token.</p>', 'Other friendly Mandalorian units get +1/+0.
On Attack: If you control a unit in each arena, create a Mandalorian token.',
        '<p>Other friendly <strong><i>Mandalorian</i></strong> units get <strong>+1</strong>/<strong>+0</strong>.</p><p><strong>On Attack:</strong> If you control a unit in each arena, create a Mandalorian token.</p>',
        'Epic Action: If the number of resources you control plus the number of friendly Mandalorian units is 10 or more, deploy this leader.',
        '<p><strong>Epic Action:</strong> If the number of resources you control plus the number of friendly <strong><i>Mandalorian</i></strong> units is 10 or more, deploy this leader.</p>',
        'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (11, 'Cad Bane', 'Still Faster than You', 'Reno', 6, 7, 4, NULL, NULL, TRUE, FALSE, FALSE, '5648009238',
        '08010011', TRUE, 264, 'https://cdn.starwarsunlimited.com//card_08010011_EN_Cad_Bane_Leader_ec7bb7f9a7.png',
        'https://cdn.starwarsunlimited.com//card_08010011_EN_Cad_Bane_Leader_Unit_8b98a58b9d.png',
        'Action [Exhaust]: Deal 1 damage to a unit with 2 or more remaining HP.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>]:</strong> Deal 1 damage to a unit with <strong>2</strong> or more remaining HP.</p>', 'Overwhelm (When attacking an enemy unit, deal excess damage to the opponent''s base.)
On Attack: You may deal 1 damage to a unit with 2 or more remaining HP.',
        '<p><strong>Overwhelm</strong> <i>(When attacking an enemy unit, deal excess damage to the opponent''s base.)</i></p><p><strong>On Attack:</strong> You may deal 1 damage to a unit with <strong>2</strong> or more remaining HP.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (12, 'Vane', 'Quarrelsome Pirate', 'Marc Escachx', 5, 6, 3, NULL, NULL, TRUE, FALSE, FALSE, '7995596096',
        '08010012', TRUE, 264, 'https://cdn.starwarsunlimited.com//card_08010012_EN_Vane_Leader_9be4fbe184.png',
        'https://cdn.starwarsunlimited.com//card_08010012_EN_Vane_Leader_Unit_382d9f8eaf.png',
        'Action [Exhaust, defeat a friendly upgrade]: Deal 2 damage to a base.',
        '<p><strong>Action [</strong><img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_exhaust_0c450d09d4.png" alt="icon_exhaust.png"><strong>, defeat a friendly upgrade]:</strong> Deal 2 damage to a base.</p>',
        'On Attack: You may defeat a friendly upgrade. If you do, deal 2 damage to the defending unit or a base.',
        '<p><strong>On Attack:</strong> You may defeat a friendly upgrade. If you do, deal 2 damage to the defending unit or a base.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (13, 'Ezra Bridger', 'It''s Now or Never', 'David Buisán', 5, 6, 3, NULL, NULL, TRUE, FALSE, FALSE, '2102850055',
        '08010013', TRUE, 264, 'https://cdn.starwarsunlimited.com//card_08010013_EN_Ezra_Bridger_Leader_f681a12bfe.png',
        'https://cdn.starwarsunlimited.com//card_08010013_EN_Ezra_Bridger_Leader_Unit_dac8c79271.png',
        'When a friendly unit''s attack ends: If it dealt 3 or more combat damage to a base, you may exhaust this leader. If you do, give an Advantage token to a different unit.',
        '<p><strong>When a friendly unit''s attack ends:</strong> If it dealt 3 or more combat damage to a base, you may exhaust this leader. If you do, give an Advantage token to a different unit.</p>', 'Saboteur (When this unit attacks, ignore Sentinel and defeat the defender''s Shields.)
When a friendly unit''s attack ends: If it dealt 3 or more combat damage to a base, you may give an Advantage token to a different unit.',
        '<p><strong>Saboteur</strong> <i>(When this unit attacks, ignore Sentinel and defeat the defender''s Shields.)</i></p><p><strong>When a friendly unit''s attack ends:</strong> If it dealt 3 or more combat damage to a base, you may give an Advantage token to a different unit.</p>',
        'Epic Action: If you control 5 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 5 or more resources, deploy this leader.</p>', 'Common',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (14, 'The Mandalorian', 'We Can''t Keep Running', 'Afif Khaled', 6, 6, 4, NULL, NULL, TRUE, FALSE, FALSE,
        '8802018613', '08010014', TRUE, 264,
        'https://cdn.starwarsunlimited.com//card_08010014_EN_The_Mandalorian_Leader_425f39b1be.png',
        'https://cdn.starwarsunlimited.com//card_08010014_EN_The_Mandalorian_Leader_Unit_30f6ca0527.png',
        'When you take the initiative: You may pay 1 resource. If you do, draw a card.',
        '<p><strong>When you take the initiative:</strong> You may pay <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png">. If you do, draw a card.</p>', 'Support (When you deploy this leader, you may attack with another unit. It gains this unit''s other abilities for this attack.)
On Attack: If you have the initiative, you may draw a card.',
        '<p><strong>Support</strong> <i>(When you deploy this leader, you may attack with another unit. It gains this unit''s other abilities for this attack.)</i></p><p><strong>On Attack:</strong> If you have the initiative, you may draw a card.</p>',
        'Epic Action: If you control 6 or more resources, deploy this leader.',
        '<p><strong>Epic Action:</strong> If you control 6 or more resources, deploy this leader.</p>', 'Rare',
        '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (13, 'Nute Gunray', 'Ring Ring, Space Calling', 'Gabriel Gómez Almenzar', 1, 4, 1, NULL, NULL, TRUE, FALSE,
        FALSE, '1027393252', 'ic27010013', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010013_EN_Nute_Gunray_b5b2b5de78.png', NULL,
        'Each other friendly Separatist unit gains Restore 1. (When it attacks, heal 1 damage from your base.)',
        '<p>Each other friendly <strong><i>Separatist</i></strong> unit gains <strong>Restore 1</strong>. <i>(When it attacks, heal 1 damage from your base.)</i></p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (14, 'Dryden Vos', 'Thumb-Spiking the Scale', 'Terry Wei', 2, 4, 1, NULL, NULL, TRUE, FALSE, FALSE, '9423640680',
        'ic27010014', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010014_EN_Dryden_Vos_5d045399b1.png',
        NULL, 'On Attack: You may deal 1 damage to a friendly unit. If it survives, give an Experience token to it.',
        '<p><strong>On Attack:</strong> You may deal 1 damage to a friendly unit. If it survives, give an Experience token to it.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (15, 'Onyx Squadron Brute', NULL, 'Amad Mir', 2, 3, 2, NULL, NULL, FALSE, FALSE, FALSE, '4081687314',
        'ic27010015', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010015_EN_Onyx_Squadron_Brute_443da027ad.png', NULL,
        'When Defeated: Heal 2 damage from a base.',
        '<p><strong>When Defeated:</strong> Heal 2 damage from a base.</p>', NULL, '<p></p>', NULL, '<p></p>', 'Common',
        '''Space''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (16, 'Rune Haako', 'Scheming Second', 'Sebastián Guidobono', 2, 2, 3, NULL, NULL, TRUE, FALSE, FALSE,
        '7521702010', 'ic27010016', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010016_EN_Rune_Haako_092b3320b7.png', NULL,
        'When Played: If a friendly unit was defeated this phase, you may give a unit –1/–1 for this phase.',
        '<p><strong>When Played:</strong> If a friendly unit was defeated this phase, you may give a unit <strong>–1</strong>/<strong>–1</strong> for this phase.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Uncommon', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (17, 'Death Trooper', NULL, 'Borja Pindado', 3, 3, 3, NULL, NULL, FALSE, FALSE, FALSE, '6282527090',
        'ic27010017', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010017_EN_Death_Trooper_4fe45a2c93.png',
        NULL, 'When Played: Deal 2 damage to a friendly ground unit and 2 damage to an enemy ground unit.',
        '<p><strong>When Played:</strong> Deal 2 damage to a friendly ground unit and 2 damage to an enemy ground unit.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Special', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (18, 'Magistrate''s Scout', NULL, 'Kyle Petchock', 3, 4, 2, NULL, NULL, FALSE, FALSE, FALSE, '8063006595',
        'ic27010018', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010018_EN_Magistrate_s_Scout_658b94e7f2.png', NULL,
        'Restore 2 (When this unit attacks, heal 2 damage from your base.)',
        '<p><strong>Restore 2</strong> <i>(When this unit attacks, heal 2 damage from your base.)</i></p>', NULL,
        '<p></p>', NULL, '<p></p>', 'Common', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (19, 'Soulless One', 'Soulless Fun', 'Johnny Morrow', 4, 5, 3, NULL, NULL, TRUE, FALSE, FALSE, '6445430167',
        'ic27010019', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010019_EN_Soulless_One_322f3ce3bd.png',
        NULL, 'When Played: Choose an enemy ground unit. While this unit is in play, the chosen unit gets –3/–0.',
        '<p><strong>When Played:</strong> Choose an enemy ground unit. While this unit is in play, the chosen unit gets <strong>–3</strong>/<strong>–0</strong>.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Legendary', '''Space''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (20, 'Admiral Piett', 'In Command Now', 'David Nash', 4, 5, 2, NULL, NULL, TRUE, FALSE, FALSE, '9784707688',
        'ic27010020', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010020_EN_Admiral_Piett_3dc9a68104.png',
        NULL, 'On Attack: If you control a Aggression unit, draw a card.',
        '<p><strong>On Attack:</strong> If you control a <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_aggression_847a987450.png" alt="icon_aggression.png"> unit, draw a card.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Special', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (21, 'General Grievous', 'Four-Armed Menace', 'Afif Khaled', 4, 5, 4, NULL, NULL, TRUE, FALSE, FALSE,
        '6610690494', 'ic27010021', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010021_EN_General_Grievous_bd3c1ae609.png', NULL, 'When you play an upgrade on this unit: Choose one that hasn''t been chosen this phase:
Give an Experience token to him.
Heal 3 damage from your base.
Draw a card.
',
        '<p><strong>When you play an upgrade on this unit: </strong>Choose one that hasn''t been chosen this phase:</p><ul><li>Give an Experience token to him.</li><li>Heal 3 damage from your base.</li><li>Draw a card.</li></ul>',
        NULL, '<p></p>', NULL, '<p></p>', 'Legendary', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (22, 'Moff Gideon', 'Cold Calling', 'Joshua Cairos', 5, 6, 3, NULL, NULL, TRUE, FALSE, FALSE, '2284519061',
        'ic27010022', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010022_EN_Moff_Gideon_16b8e67abe.png',
        NULL, 'If a friendly unit was defeated this phase, this unit costs 2 resources less to play.',
        '<p>If a friendly unit was defeated this phase, this unit costs <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_2_cd0914a233.png" alt="icon_cost_2.png"> less to play.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Uncommon', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (23, 'Grand Moff Tarkin', 'Cracking Down on Lothal', 'Johnny Morrow', 5, 6, 3, NULL, NULL, TRUE, FALSE, FALSE,
        '0001065356', 'ic27010023', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010023_EN_Grand_Moff_Tarkin_a3b5dfc386.png', NULL,
        'Each friendly unit with Sentinel gets +1/+1.',
        '<p>Each friendly unit with <strong>Sentinel</strong> gets <strong>+1</strong>/<strong>+1</strong>.</p>', NULL,
        '<p></p>', NULL, '<p></p>', 'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (24, 'Grand Admiral Thrawn', 'Listen to Me Carefully', 'Johnny Morrow', 6, 4, 4, NULL, NULL, TRUE, FALSE, FALSE,
        '3850988543', 'ic27010024', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010024_EN_Grand_Admiral_Thrawn_160f2631f8.png', NULL,
        'When Played/On Attack/When Defeated:  You may give an Experience token to another friendly unit. It gains Sentinel for this phase.',
        '<p><strong>When Played/On Attack/When Defeated: </strong> You may give an Experience token to another friendly unit. It gains <strong>Sentinel</strong> for this phase.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (25, 'Blizzard One', 'Veers at the Helm', 'Reno', 7, 7, 5, NULL, NULL, TRUE, FALSE, FALSE, '8223192715',
        'ic27010025', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010025_EN_Blizzard_One_1b6019443c.png',
        NULL, 'When Played: You may defeat a non-leader ground unit with 3 or less remaining HP.',
        '<p><strong>When Played:</strong> You may defeat a non-leader ground unit with <strong>3</strong> or less remaining HP.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Special', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (26, 'Darth Sidious', 'Move Against the Jedi', 'Afif Khaled', 7, 8, 5, NULL, NULL, TRUE, FALSE, FALSE,
        '4502531237', 'ic27010026', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010026_EN_Darth_Sidious_48a6a3019b.png', NULL, 'Restore 3 (When this unit attacks, heal 3 damage from your base.)
When you heal damage from your base: Deal that much damage to an enemy unit.',
        '<p><strong>Restore 3</strong> <i>(When this unit attacks, heal 3 damage from your base.)</i></p><p><strong>When you heal damage from your base:</strong> Deal that much damage to an enemy unit.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (27, 'AT-AT Suppressor', NULL, 'Brian Matyas', 8, 8, 8, NULL, NULL, FALSE, FALSE, FALSE, '4901911688',
        'ic27010027', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010027_EN_AT_AT_Suppressor_01e9c6f27f.png', NULL,
        'When Played: Exhaust all ground units.', '<p><strong>When Played:</strong> Exhaust all ground units.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Uncommon', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (28, 'Avenger', 'Hunting the Rebels', 'EJ Dela Cruz', 8, 6, 8, NULL, NULL, TRUE, FALSE, FALSE, '4059807389',
        'ic27010028', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010028_EN_Avenger_ccef2ce745.png', NULL,
        'When Played: Deal 1 damage to each other unit (including friendly units).',
        '<p><strong>When Played:</strong> Deal 1 damage to each other unit <i>(including friendly units)</i>.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Special', '''Space''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (29, 'Chimaera', 'Grand Admiral''s Might', 'Shane Molina', 10, 8, 8, NULL, NULL, TRUE, FALSE, FALSE,
        '0013137056', 'ic27010029', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010029_EN_Chimaera_3ff7f07221.png', NULL, 'Shielded
When Played: Give an Experience token to each friendly unit for each upgrade on it. Then, heal 1 damage from your base for each friendly upgrade.',
        '<p><strong>Shielded</strong></p><p><strong>When Played:</strong> Give an Experience token to each friendly unit for each upgrade on it. Then, heal 1 damage from your base for each friendly upgrade.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', '''Space''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (30, 'Lethal Crackdown', NULL, 'Omercan Cirit', 4, NULL, NULL, NULL, NULL, FALSE, FALSE, FALSE, '8534827800',
        'ic27010030', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010030_EN_Lethal_Crackdown_f60e9f85a1.png', NULL,
        'Defeat a non-leader unit. Deal damage to your base equal to that unit''s power.',
        '<p>Defeat a non-leader unit. Deal damage to your base equal to that unit''s power.</p>', NULL, '<p></p>', NULL,
        '<p></p>', 'Uncommon', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (31, 'BB-8', 'Frazzled Friend', 'Afif Khaled', 1, 4, 0, NULL, NULL, TRUE, FALSE, FALSE, '7360388305',
        'ic27010031', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010031_EN_BB_8_58aadac432.png', NULL,
        'On Attack: Heal 1 damage from a friendly unit. If you do, deal 1 damage to an enemy unit.',
        '<p><strong>On Attack:</strong> Heal 1 damage from a friendly unit. If you do, deal 1 damage to an enemy unit.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (32, 'Kaydel Connix', 'Keep Going!', 'Sandra Chlewińska', 2, 5, 1, NULL, NULL, TRUE, FALSE, FALSE, '5724294131',
        'ic27010032', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010032_EN_Kaydel_Connix_5dda18425f.png',
        NULL, 'Sentinel (Enemy units in this arena must attack a Sentinel when they attack you.)',
        '<p><strong>Sentinel</strong> <i>(Enemy units in this arena must attack a Sentinel when they attack you.)</i></p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Uncommon', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (33, 'Clan Wren Rescuer', NULL, 'Andrea De Dominicis', 2, 2, 1, NULL, NULL, FALSE, FALSE, FALSE, '3653144526',
        'ic27010033', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010033_EN_Clan_Wren_Rescuer_1a3a3d3dc4.png', NULL,
        'When Played: Give an Experience token to a unit.',
        '<p><strong>When Played:</strong> Give an Experience token to a unit.</p>', NULL, '<p></p>', NULL, '<p></p>',
        'Common', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (34, 'Obi-Wan''s Interceptor', 'Nothing Too Fancy', 'Adrien Girod', 2, 3, 2, NULL, NULL, TRUE, FALSE, FALSE,
        '6216319341', 'ic27010034', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010034_EN_Obi_Wan_s_Interceptor_fee972ae45.png', NULL,
        'Other friendly Republic units get +0/+1.',
        '<p>Other friendly <strong><i>Republic</i></strong> units get <strong>+0</strong>/<strong>+1</strong>.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Uncommon', '''Space''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (35, 'Yoda', 'A Disturbing Puzzle', 'Afif Khaled', 3, 4, 3, NULL, NULL, TRUE, FALSE, FALSE, '6032765584',
        'ic27010035', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010035_EN_Yoda_c3a8857a22.png', NULL,
        'On Attack: You may choose an enemy unit. Prevent all combat damage that would be dealt to and dealt by that unit for this phase.',
        '<p><strong>On Attack:</strong> You may choose an enemy unit. Prevent all combat damage that would be dealt to and dealt by that unit for this phase.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Legendary', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (36, 'Concord Dawn Interceptors', NULL, 'André Mealha', 3, 4, 1, NULL, NULL, FALSE, FALSE, FALSE, '4612155016',
        'ic27010036', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010036_EN_Concord_Dawn_Interceptors_7b2f28ddb0.png', NULL, 'Sentinel (Enemy units in this arena must attack a Sentinel when they attack you.)
This unit gets +2/+0 while defending.',
        '<p><strong>Sentinel</strong> <i>(Enemy units in this arena must attack a Sentinel when they attack you.)</i></p><p>This unit gets <strong>+2</strong>/<strong>+0</strong> while defending.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Common', '''Space''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (37, 'Finn', 'Stand and Fight', 'Afif Khaled', 4, 5, 4, NULL, NULL, TRUE, FALSE, FALSE, '9947579372',
        'ic27010037', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010037_EN_Finn_a3ccb9b3b4.png', NULL, 'Sentinel (Enemy units in this arena must attack a Sentinel when they attack you.)
While this unit is upgraded, he gains Restore 2. (When he attacks, heal 2 damage from your base.)',
        '<p><strong>Sentinel</strong> <i>(Enemy units in this arena must attack a Sentinel when they attack you.)</i></p><p>While this unit is upgraded, he gains <strong>Restore 2</strong>. <i>(When he attacks, heal 2 damage from your base.)</i></p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (38, 'Admiral Holdo', 'We Are the Spark', 'JB Casacop', 5, 7, 3, NULL, NULL, TRUE, FALSE, FALSE, '1700178112',
        'ic27010038', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010038_EN_Admiral_Holdo_cccec96f82.png',
        NULL, 'Draw 1 more card during the regroup phase.', '<p>Draw 1 more card during the regroup phase.</p>', NULL,
        '<p></p>', NULL, '<p></p>', 'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (39, 'Ahsoka Tano', 'Not on My Death Watch', 'David Buisán', 5, 5, 4, NULL, NULL, TRUE, FALSE, FALSE,
        '5141629783', 'ic27010039', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010039_EN_Ahsoka_Tano_9c345f3dba.png', NULL,
        'When Played: You may defeat a unit that costs 3 or less.',
        '<p><strong>When Played:</strong> You may defeat a unit that costs 3 or less.</p>', NULL, '<p></p>', NULL,
        '<p></p>', 'Legendary', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (40, 'Rose Tico', 'In the Fight', 'Robynn Frauhn', 6, 6, 6, NULL, NULL, TRUE, FALSE, FALSE, '9201483058',
        'ic27010040', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010040_EN_Rose_Tico_cc17c5aea9.png',
        NULL, 'Shielded (When you play this unit, give a Shield token to her.)
On Attack: You may give a Shield token to another Resistance unit.',
        '<p><strong>Shielded</strong> <i>(When you play this unit, give a Shield token to her.)</i></p><p><strong>On Attack:</strong> You may give a Shield token to another <strong><i>Resistance</i></strong> unit.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Uncommon', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (41, 'Captain Rex', 'Staunch Advocate', 'Johnny Morrow', 7, 5, 7, NULL, NULL, TRUE, FALSE, FALSE, '0382017405',
        'ic27010041', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010041_EN_Captain_Rex_945528fff9.png',
        NULL, 'Sentinel
Shielded
Restore 3', '<p><strong>Sentinel</strong></p><p><strong>Shielded</strong></p><p><strong>Restore 3</strong></p>', NULL,
        '<p></p>', NULL, '<p></p>', 'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (42, 'Obi-Wan Kenobi', 'I Sense a Trap', 'David Buisán', 8, 9, 5, NULL, NULL, TRUE, FALSE, FALSE, '5262885755',
        'ic27010042', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010042_EN_Obi_Wan_Kenobi_ddd15b0d11.png',
        NULL, 'When Played: You may choose one:
Play a unit that was defeated this phase from your discard pile. It costs 5 resources less.
Choose a unit that entered play this phase. It gets –5/–5 for this phase.
',
        '<p><strong>When Played:</strong> You may choose one:</p><ul><li>Play a unit that was defeated this phase from your discard pile. It costs <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_5_8d084f8bb2.png" alt="icon_cost_5.png"> less.</li><li>Choose a unit that entered play this phase. It gets <strong>–5</strong>/<strong>–5</strong> for this phase.</li></ul>',
        NULL, '<p></p>', NULL, '<p></p>', 'Legendary', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (43, 'Raddus', 'Hope of the Resistance', 'Johnny Morrow', 9, 9, 8, NULL, NULL, TRUE, FALSE, FALSE, '3727912584',
        'ic27010043', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010043_EN_Raddus_95f9a1727d.png', NULL, 'Restore 3 (When this unit attacks, heal 3 damage from your base.)
While this unit is exhausted, cards your opponents play cost 3 resources more.',
        '<p><strong>Restore 3</strong> <i>(When this unit attacks, heal 3 damage from your base.)</i></p><p>While this unit is exhausted, cards your opponents play cost <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_3_5b5918aa29.png" alt="icon_cost_3.png"> more.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', '''Space''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (44, 'Hello There', NULL, 'Brian Matyas', 3, NULL, NULL, NULL, NULL, FALSE, FALSE, FALSE, '5077204015',
        'ic27010044', TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010044_EN_Hello_There_dd4c202a42.png',
        NULL, 'Choose a unit that entered play this phase. It gets –4/–4 for this phase.',
        '<p>Choose a unit that entered play this phase. It gets <strong>–4</strong>/<strong>–4</strong> for this phase.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Uncommon', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (45, 'Qi''ra', 'Survivor', 'David Buisán', 3, 1, 1, NULL, NULL, TRUE, FALSE, FALSE, '6888483740', 'ic27010045',
        TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010045_EN_Qi_ra_c314325801.png', NULL, 'When Played: Give 2 Experience tokens to this unit.
When Defeated: Choose a unit. You may give an Experience token to it for each Experience token that was on this unit.',
        '<p><strong>When Played:</strong> Give 2 Experience tokens to this unit.</p><p><strong>When Defeated:</strong> Choose a unit. You may give an Experience token to it for each Experience token that was on this unit.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Rare', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (46, 'Vigilant Defense', NULL, 'Borja Pindado', 4, NULL, NULL, NULL, NULL, FALSE, FALSE, FALSE, '1949461850',
        'ic27010046', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010046_EN_Vigilant_Defense_bdf465c2ce.png', NULL, 'Give a friendly unit +0/+3 and Sentinel for this phase.
Heal 3 damage from a friendly unit or base.
Defeat an enemy unit with 3 or less remaining HP.',
        '<p>Give a friendly unit <strong>+0</strong>/<strong>+<strong>3</strong></strong> and <strong>Sentinel</strong> for this phase.</p><p>Heal 3 damage from a friendly unit or base.</p><p>Defeat an enemy unit with 3 or less remaining HP.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Uncommon', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (47, 'Moisture Farmer', NULL, 'David Kegg', 1, 4, 0, NULL, NULL, FALSE, FALSE, FALSE, '0181796972', 'ic27010047',
        TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010047_EN_Moisture_Farmer_343090b7f4.png', NULL,
        'Restore 2 (When this unit attacks, heal 2 damage from your base.)',
        '<p><strong>Restore 2</strong> <i>(When this unit attacks, heal 2 damage from your base.)</i></p>', NULL,
        '<p></p>', NULL, '<p></p>', 'Common', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (48, 'Desperate Commando', NULL, 'Kyle Petchock', 2, 2, 2, NULL, NULL, FALSE, FALSE, FALSE, '9573986327',
        'ic27010048', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010048_EN_Desperate_Commando_170d1e5375.png', NULL,
        'When Defeated: You may give a unit –1/–1 for this phase.',
        '<p><strong>When Defeated:</strong> You may give a unit <strong>–1</strong>/<strong>–1</strong> for this phase.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Common', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (49, 'Dexter Jettster', 'OBI-WANNNN!!!', 'Omercan Cirit', 3, 6, 2, NULL, NULL, TRUE, FALSE, FALSE, '6667477538',
        'ic27010049', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010049_EN_Dexter_Jettster_297d636533.png', NULL,
        'On Attack: You may pay 1 resource. If you do, look at the top 3 cards of your deck. Put any number of them on the bottom of your deck and the rest on top in any order.',
        '<p><strong>On Attack</strong>: You may pay <img src="https://ffg-prod-uploads.s3.amazonaws.com/icon_cost_1_6878a6fe98.png" alt="icon_cost_1.png">. If you do, look at the top 3 cards of your deck. Put any number of them on the bottom of your deck and the rest on top in any order.</p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Uncommon', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (50, 'Rotunda Senate Guards', NULL, 'Ario Murti', 4, 5, 4, NULL, NULL, FALSE, FALSE, FALSE, '5321974082',
        'ic27010050', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010050_EN_Rotunda_Senate_Guards_8cc9e4b190.png', NULL,
        'While this unit is undamaged, it gains Sentinel. (Enemy units in this arena must attack a Sentinel when they attack you.)',
        '<p>While this unit is undamaged, it gains <strong>Sentinel</strong>. <i>(Enemy units in this arena must attack a Sentinel when they attack you.)</i></p>',
        NULL, '<p></p>', NULL, '<p></p>', 'Common', '''Ground''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (51, 'Munificent Frigate', NULL, 'EJ Dela Cruz', 5, 7, 4, NULL, NULL, FALSE, FALSE, FALSE, '1648703603',
        'ic27010051', TRUE, 194,
        'https://cdn.starwarsunlimited.com//card_IC_27010051_EN_Munificent_Frigate_34b1b2cee2.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', '''Space''', 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";
INSERT INTO "Cards" ("CardNumber", "Title", "Subtitle", "Artist", "Cost", "Hp", "Power", "UpgradePower", "UpgradeHp",
                     "Unique", "Hyperspace", "Showcase", "CardUid", "SerialCode", "HasFoil", "CardCount",
                     "CardImageUrl", "CardBackImageUrl", "Text", "TextStyled", "DeployBox", "DeployBoxStyled",
                     "EpicAction", "EpicActionStyled", "Rarity", "Arena", "Locale")
VALUES (52, 'Resilient', NULL, 'Joshua Carson', 1, NULL, NULL, 0, 3, FALSE, FALSE, FALSE, '2423559680', 'ic27010052',
        TRUE, 194, 'https://cdn.starwarsunlimited.com//card_IC_27010052_EN_Resilient_ba6e4645a6.png', NULL, NULL,
        '<p></p>', NULL, '<p></p>', NULL, '<p></p>', 'Common', NULL, 'en') ON CONFLICT ("CardUid") DO
UPDATE
SET "CardNumber" = EXCLUDED."CardNumber", "Title" = EXCLUDED."Title", "Subtitle" = EXCLUDED."Subtitle", "Artist" = EXCLUDED."Artist", "Cost" = EXCLUDED."Cost", "Hp" = EXCLUDED."Hp", "Power" = EXCLUDED."Power", "UpgradePower" = EXCLUDED."UpgradePower", "UpgradeHp" = EXCLUDED."UpgradeHp", "Unique" = EXCLUDED."Unique", "Hyperspace" = EXCLUDED."Hyperspace", "Showcase" = EXCLUDED."Showcase", "CardUid" = EXCLUDED."CardUid", "SerialCode" = EXCLUDED."SerialCode", "HasFoil" = EXCLUDED."HasFoil", "CardCount" = EXCLUDED."CardCount", "CardImageUrl" = EXCLUDED."CardImageUrl", "CardBackImageUrl" = EXCLUDED."CardBackImageUrl", "Text" = EXCLUDED."Text", "TextStyled" = EXCLUDED."TextStyled", "DeployBox" = EXCLUDED."DeployBox", "DeployBoxStyled" = EXCLUDED."DeployBoxStyled", "EpicAction" = EXCLUDED."EpicAction", "EpicActionStyled" = EXCLUDED."EpicActionStyled", "Rarity" = EXCLUDED."Rarity", "Arena" = EXCLUDED."Arena", "Locale" = EXCLUDED."Locale";

-- Expansions dictionary

INSERT INTO "Expansions" ("Name", "Code", "ReleasedAt", "Description")
VALUES ('Ashes of the Empire', 'ASH', NULL, NULL) ON CONFLICT ("Code") DO NOTHING;

INSERT INTO "Expansions" ("Name", "Code", "ReleasedAt", "Description")
VALUES ('Homeworlds', 'HMW', NULL, NULL) ON CONFLICT ("Code") DO NOTHING;

INSERT INTO "Expansions" ("Name", "Code", "ReleasedAt", "Description")
VALUES ('Icons 2027 Edition', 'IC27', NULL, NULL) ON CONFLICT ("Code") DO NOTHING;

INSERT INTO "Expansions" ("Name", "Code", "ReleasedAt", "Description")
VALUES ('A Lawless Time', 'LAW', NULL, NULL) ON CONFLICT ("Code") DO NOTHING;

INSERT INTO "Expansions" ("Name", "Code", "ReleasedAt", "Description")
VALUES ('2026 Twin Suns', 'TS26', NULL, NULL) ON CONFLICT ("Code") DO NOTHING;

-- CardTypes connections

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '5222380842' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '9168764334' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '4299826378' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '5193918770' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '1806895869' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '9304999994' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '4854582613' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '9505461983' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '8487171598' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '3127897445' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '3060442176' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '1535458352' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '5606867456' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '5495312929' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '0645623807' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '8755852999' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '8052149677' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '8831574910' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '9117601313' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '6595435691' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '2026544379' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '8333035317' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '9900684268' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '1565669348' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '9853778959' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '2327086062' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '5191367506' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '8844391252' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '1629218824' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '1997690465' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '6397550626' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '6706120928' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '6779170431' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '3621912835' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '3086126864' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '9315814672' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '5648009238' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '7995596096' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '2102850055' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 1
FROM "Cards" c
WHERE c."CardUid" = '8802018613' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '4190517999' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '8762863430' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '0098910510' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '8699414647' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '3333690969' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '8977825391' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '5618455889' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '7600336275' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '2826528227' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '0240829409' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '5121440845' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '7252516684' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '2232746982' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '8087001946' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '8235689435' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '6555104126' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '4907839316' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '7593539273' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '1170187008' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '2939276465' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '7349221421' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '3973342702' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '2012318453' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '9742372393' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '5672134899' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '9756609647' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '6815244860' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '8082875787' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '1352374398' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '4631699773' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '1546304694' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '0344986336' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '3469239154' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '5043366366' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '6862472986' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '2248996839' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '7897278827' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '7297371836' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '0121172430' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 2
FROM "Cards" c
WHERE c."CardUid" = '2034527101' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '1027393252' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '9423640680' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '4081687314' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '7521702010' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '6282527090' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '8063006595' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '6445430167' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '9784707688' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '6610690494' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '2284519061' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '0001065356' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '3850988543' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '8223192715' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '4502531237' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '4901911688' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '4059807389' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '0013137056' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '8534827800' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '7360388305' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '5724294131' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '3653144526' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '6216319341' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '6032765584' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '4612155016' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '9947579372' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '1700178112' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '5141629783' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '9201483058' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '0382017405' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '5262885755' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '3727912584' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '5077204015' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '6888483740' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '1949461850' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '0181796972' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '9573986327' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '6667477538' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '5321974082' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '1648703603' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

INSERT INTO "CardTypes" ("CardId", "TypeId")
SELECT c."Id", 3
FROM "Cards" c
WHERE c."CardUid" = '2423559680' ON CONFLICT ("CardId", "TypeId") DO NOTHING;

-- CardExpansions connections

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5222380842'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9168764334'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '4299826378'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5193918770'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1806895869'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9304999994'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '4854582613'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9505461983'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8487171598'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '3127897445'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '3060442176'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1535458352'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5606867456'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5495312929'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '0645623807'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8755852999'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8052149677'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8831574910'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9117601313'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6595435691'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2026544379'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8333035317'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9900684268'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1565669348'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9853778959'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2327086062'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5191367506'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8844391252'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1629218824'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1997690465'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6397550626'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6706120928'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6779170431'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '3621912835'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '3086126864'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9315814672'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5648009238'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '7995596096'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2102850055'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8802018613'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '4190517999'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8762863430'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '0098910510'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8699414647'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '3333690969'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8977825391'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5618455889'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '7600336275'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2826528227'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '0240829409'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5121440845'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '7252516684'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2232746982'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8087001946'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8235689435'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6555104126'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '4907839316'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '7593539273'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1170187008'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2939276465'
  AND e."Code" = 'HMW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '7349221421'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '3973342702'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2012318453'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9742372393'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5672134899'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9756609647'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6815244860'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8082875787'
  AND e."Code" = 'ASH' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1352374398'
  AND e."Code" = 'TS26' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '4631699773'
  AND e."Code" = 'TS26' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1546304694'
  AND e."Code" = 'TS26' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '0344986336'
  AND e."Code" = 'TS26' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '3469239154'
  AND e."Code" = 'LAW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5043366366'
  AND e."Code" = 'LAW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6862472986'
  AND e."Code" = 'LAW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2248996839'
  AND e."Code" = 'LAW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '7897278827'
  AND e."Code" = 'LAW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '7297371836'
  AND e."Code" = 'LAW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '0121172430'
  AND e."Code" = 'LAW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2034527101'
  AND e."Code" = 'LAW' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1027393252'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9423640680'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '4081687314'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '7521702010'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6282527090'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8063006595'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6445430167'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9784707688'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6610690494'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2284519061'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '0001065356'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '3850988543'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8223192715'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '4502531237'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '4901911688'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '4059807389'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '0013137056'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '8534827800'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '7360388305'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5724294131'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '3653144526'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6216319341'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6032765584'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '4612155016'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9947579372'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1700178112'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5141629783'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9201483058'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '0382017405'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5262885755'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '3727912584'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5077204015'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6888483740'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1949461850'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '0181796972'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '9573986327'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '6667477538'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '5321974082'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '1648703603'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

INSERT INTO "CardExpansions" ("CardId", "ExpansionId")
SELECT c."Id", e."Id"
FROM "Cards" c
         CROSS JOIN "Expansions" e
WHERE c."CardUid" = '2423559680'
  AND e."Code" = 'IC27' ON CONFLICT ("CardId", "ExpansionId") DO NOTHING;

COMMIT;