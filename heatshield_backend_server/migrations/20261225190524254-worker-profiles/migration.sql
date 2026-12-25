BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "workers" (
    "id" bigserial PRIMARY KEY,
    "name" text NOT NULL,
    "workerCode" text NOT NULL,
    "jobRole" text NOT NULL,
    "workload" text NOT NULL,
    "shiftDurationHours" bigint NOT NULL,
    "clothingPpe" text NOT NULL,
    "isAcclimatized" boolean NOT NULL,
    "hasShadeAccess" boolean NOT NULL,
    "hasWaterAccess" boolean NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR heatshield_backend
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('heatshield_backend', '20261225190524254-worker-profiles', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225190524254-worker-profiles', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
