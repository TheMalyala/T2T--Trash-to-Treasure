BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "t2t_commercial" (
    "id" bigserial PRIMARY KEY,
    "category" text NOT NULL,
    "reference" text NOT NULL,
    "actor" text NOT NULL,
    "revision" bigint NOT NULL,
    "payload" text NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "unique_commercial_version" ON "t2t_commercial" USING btree ("category", "reference", "actor", "revision");

--
-- ACTION CREATE TABLE
--
CREATE TABLE "t2t_window" (
    "id" bigserial PRIMARY KEY,
    "code" text NOT NULL,
    "owner" text NOT NULL,
    "demand" text NOT NULL,
    "reserve" bigint NOT NULL,
    "minimum" bigint NOT NULL,
    "grade" text NOT NULL,
    "opens" timestamp without time zone NOT NULL,
    "closes" timestamp without time zone NOT NULL,
    "revision" bigint NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "unique_window" ON "t2t_window" USING btree ("code");


--
-- MIGRATION VERSION FOR t2t
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('t2t', '20261219122041268', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219122041268', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
