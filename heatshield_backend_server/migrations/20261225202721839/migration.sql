BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "safety_check_ins" (
    "id" bigserial PRIMARY KEY,
    "workerId" bigint NOT NULL,
    "workerName" text NOT NULL,
    "workerCode" text NOT NULL,
    "symptoms" text NOT NULL,
    "severity" bigint NOT NULL,
    "hasWaterAccess" boolean NOT NULL,
    "hasTakenRestBreak" boolean NOT NULL,
    "notes" text,
    "reportedAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR heatshield_backend
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('heatshield_backend', '20261225202721839', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225202721839', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
