BEGIN;

--
-- ACTION CREATE TABLE
--
CREATE TABLE "shift_plans" (
    "id" bigserial PRIMARY KEY,
    "workerId" bigint NOT NULL,
    "workerName" text NOT NULL,
    "workerCode" text NOT NULL,
    "shiftDate" timestamp without time zone NOT NULL,
    "startTimeMinutes" bigint NOT NULL,
    "shiftHours" bigint NOT NULL,
    "breakIntervalMinutes" bigint NOT NULL,
    "breakDurationMinutes" bigint NOT NULL,
    "createdAt" timestamp without time zone NOT NULL
);


--
-- MIGRATION VERSION FOR heatshield_backend
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('heatshield_backend', '20261225201226010', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261225201226010', "timestamp" = now();

--
-- MIGRATION VERSION FOR serverpod
--
INSERT INTO "serverpod_migrations" ("module", "version", "timestamp")
    VALUES ('serverpod', '20261016112037532', now())
    ON CONFLICT ("module")
    DO UPDATE SET "version" = '20261016112037532', "timestamp" = now();


COMMIT;
