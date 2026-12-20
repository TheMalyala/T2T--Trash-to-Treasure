BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "t2t_assessment" (
    "id" bigserial PRIMARY KEY,
    "lot" text NOT NULL,
    "supplier" text NOT NULL,
    "form" text NOT NULL,
    "spec" text NOT NULL,
    "revision" bigint NOT NULL,
    "declared" text NOT NULL,
    "assessed" text NOT NULL,
    "receiver" text,
    "outcome" text NOT NULL,
    "rejected" bigint NOT NULL,
    "grams" bigint NOT NULL,
    "inspector" text NOT NULL,
    "procedure" text NOT NULL,
    "readings" text NOT NULL,
    "recorded" timestamp without time zone NOT NULL
);

-- Indexes
CREATE UNIQUE INDEX "assessment_version" ON "t2t_assessment" USING btree ("lot", "revision");
CREATE INDEX "assessment_history" ON "t2t_assessment" USING btree ("supplier", "form", "spec", "recorded");


--
-- MIGRATION VERSION FOR t2t
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('t2t', '20261219122812302', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261219122812302', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
