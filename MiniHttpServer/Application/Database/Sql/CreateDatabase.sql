CREATE TABLE IF NOT EXISTS "Types"
(
    "Id"
    SERIAL
    PRIMARY
    KEY,
    "Name"
    VARCHAR
(
    100
) NOT NULL,
    "Description" TEXT
    );

INSERT INTO "Types" ("Id", "Name", "Description")
VALUES (1, 'Leader', 'Cards with the Leader type (and their Leader Unit side)'),
       (2, 'Base', 'Cards with the Base type'),
       (3, 'Unit, Event & Upgrade', 'Unit, Event and Upgrade cards') ON CONFLICT ("Id") DO
UPDATE SET
    "Name" = EXCLUDED."Name",
    "Description" = EXCLUDED."Description";

SELECT setval(
               pg_get_serial_sequence('public."Types"', 'Id'),
               (SELECT MAX("Id") FROM "Types")
       );

CREATE TABLE IF NOT EXISTS "Expansions"
(
    "Id"
    SERIAL
    PRIMARY
    KEY,
    "Name"
    VARCHAR
(
    100
) NOT NULL,
    "Code" VARCHAR
(
    20
) UNIQUE NOT NULL,
    "ReleasedAt" DATE,
    "Description" TEXT
    );

CREATE TABLE IF NOT EXISTS "Cards"
(
    "Id"
    SERIAL
    PRIMARY
    KEY,
    "CardNumber"
    INTEGER
    NOT
    NULL,
    "Title"
    VARCHAR
(
    200
) NOT NULL,
    "Subtitle" VARCHAR
(
    200
),
    "Artist" VARCHAR
(
    100
) NOT NULL,
    "Cost" INTEGER,
    "Hp" INTEGER,
    "Power" INTEGER,
    "UpgradePower" INTEGER,
    "UpgradeHp" INTEGER,
    "Unique" BOOLEAN DEFAULT FALSE,
    "Hyperspace" BOOLEAN DEFAULT FALSE,
    "Showcase" BOOLEAN DEFAULT FALSE,
    "CardUid" VARCHAR
(
    50
) UNIQUE,
    "SerialCode" VARCHAR
(
    20
),
    "HasFoil" BOOLEAN DEFAULT FALSE,
    "CardCount" INTEGER DEFAULT 1,
    "CardImageUrl" TEXT,
    "CardBackImageUrl" TEXT,
    "Text" TEXT,
    "TextStyled" TEXT,
    "DeployBox" TEXT,
    "DeployBoxStyled" TEXT,
    "EpicAction" TEXT,
    "EpicActionStyled" TEXT,
    "Rarity" VARCHAR
(
    60
),
    "Arena" VARCHAR
(
    60
),
    "Locale" VARCHAR
(
    10
) DEFAULT 'en',
    "CreatedAt" TIMESTAMP DEFAULT NOW
(
),
    "UpdatedAt" TIMESTAMP DEFAULT NOW
(
),
    "PublishedAt" TIMESTAMP
    );

ALTER TABLE "Cards"
    ALTER COLUMN "Cost" DROP NOT NULL;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "CardImageUrl" TEXT;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "CardBackImageUrl" TEXT;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "UpgradePower" INTEGER;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "UpgradeHp" INTEGER;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "Text" TEXT;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "TextStyled" TEXT;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "DeployBox" TEXT;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "DeployBoxStyled" TEXT;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "EpicAction" TEXT;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "EpicActionStyled" TEXT;
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "Rarity" VARCHAR (60);
ALTER TABLE "Cards"
    ADD COLUMN IF NOT EXISTS "Arena" VARCHAR (60);

CREATE TABLE IF NOT EXISTS "Aspects"
(
    "Id"
    SERIAL
    PRIMARY
    KEY,
    "Name"
    VARCHAR
(
    60
) UNIQUE NOT NULL
    );

CREATE TABLE IF NOT EXISTS "Keywords"
(
    "Id"
    SERIAL
    PRIMARY
    KEY,
    "Name"
    VARCHAR
(
    60
) UNIQUE NOT NULL
    );

CREATE TABLE IF NOT EXISTS "Traits"
(
    "Id"
    SERIAL
    PRIMARY
    KEY,
    "Name"
    VARCHAR
(
    60
) UNIQUE NOT NULL
    );

CREATE TABLE IF NOT EXISTS "CardAspects"
(
    "CardId"
    INTEGER
    NOT
    NULL
    REFERENCES
    "Cards"
(
    "Id"
) ON DELETE CASCADE,
    "AspectId" INTEGER NOT NULL REFERENCES "Aspects"
(
    "Id"
)
  ON DELETE CASCADE,
    PRIMARY KEY
(
    "CardId",
    "AspectId"
)
    );

CREATE TABLE IF NOT EXISTS "CardKeywords"
(
    "CardId"
    INTEGER
    NOT
    NULL
    REFERENCES
    "Cards"
(
    "Id"
) ON DELETE CASCADE,
    "KeywordId" INTEGER NOT NULL REFERENCES "Keywords"
(
    "Id"
)
  ON DELETE CASCADE,
    PRIMARY KEY
(
    "CardId",
    "KeywordId"
)
    );

CREATE TABLE IF NOT EXISTS "CardTraits"
(
    "CardId"
    INTEGER
    NOT
    NULL
    REFERENCES
    "Cards"
(
    "Id"
) ON DELETE CASCADE,
    "TraitId" INTEGER NOT NULL REFERENCES "Traits"
(
    "Id"
)
  ON DELETE CASCADE,
    PRIMARY KEY
(
    "CardId",
    "TraitId"
)
    );

CREATE INDEX IF NOT EXISTS "IX_Cards_Title" ON "Cards"("Title");
CREATE INDEX IF NOT EXISTS "IX_Cards_Cost" ON "Cards"("Cost");
CREATE INDEX IF NOT EXISTS "IX_Cards_CardNumber" ON "Cards"("CardNumber");
CREATE INDEX IF NOT EXISTS "IX_Cards_Locale" ON "Cards"("Locale");
CREATE INDEX IF NOT EXISTS "IX_Cards_Unique" ON "Cards"("Unique");

CREATE TABLE IF NOT EXISTS "CardTypes"
(
    "CardId"
    INTEGER
    NOT
    NULL
    REFERENCES
    "Cards"
(
    "Id"
) ON DELETE CASCADE,
    "TypeId" INTEGER NOT NULL REFERENCES "Types"
(
    "Id"
)
  ON DELETE CASCADE,
    PRIMARY KEY
(
    "CardId",
    "TypeId"
)
    );

CREATE TABLE IF NOT EXISTS "CardExpansions"
(
    "CardId"
    INTEGER
    NOT
    NULL
    REFERENCES
    "Cards"
(
    "Id"
) ON DELETE CASCADE,
    "ExpansionId" INTEGER NOT NULL REFERENCES "Expansions"
(
    "Id"
)
  ON DELETE CASCADE,
    PRIMARY KEY
(
    "CardId",
    "ExpansionId"
)
    );

SELECT 'Database schema created successfully!' AS Status;