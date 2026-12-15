BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "partner_approval" (
    "id" bigserial PRIMARY KEY,
    "partner" text NOT NULL,
    "kind" text NOT NULL,
    "value" text NOT NULL,
    "section" text,
    "approvedBy" uuid NOT NULL,
    "approvedAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "partner_approval_value_idx" ON "partner_approval" USING btree ("partner", "kind", "value");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "partner_feed_run" (
    "id" bigserial PRIMARY KEY,
    "partner" text NOT NULL,
    "startedAt" timestamp without time zone NOT NULL,
    "finishedAt" timestamp without time zone,
    "rows" bigint NOT NULL,
    "kept" bigint NOT NULL,
    "images" bigint NOT NULL,
    "error" text
);

--
-- ACTION CREATE TABLE
--
CREATE TABLE "partner_product" (
    "id" bigserial PRIMARY KEY,
    "partner" text NOT NULL,
    "externalId" text NOT NULL,
    "title" text NOT NULL,
    "brand" text NOT NULL,
    "brandKey" text NOT NULL,
    "category" text NOT NULL,
    "categoryKey" text NOT NULL,
    "price" text NOT NULL,
    "currency" text NOT NULL,
    "url" text NOT NULL,
    "imageSource" text NOT NULL,
    "imageId" text,
    "inStock" boolean NOT NULL,
    "seenAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "partner_product_ext_idx" ON "partner_product" USING btree ("partner", "externalId");
CREATE INDEX "partner_product_brand_idx" ON "partner_product" USING btree ("brandKey");
CREATE INDEX "partner_product_category_idx" ON "partner_product" USING btree ("categoryKey");


--
-- MIGRATION VERSION FOR parla
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('parla', '20261215145949795', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261215145949795', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20260824182259319', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260824182259319', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_idp
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_idp', '20261015164015382', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261015164015382', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod_auth_core
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod_auth_core', '20260924105232991', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20260924105232991', "timestamp" = now();


COMMIT;
