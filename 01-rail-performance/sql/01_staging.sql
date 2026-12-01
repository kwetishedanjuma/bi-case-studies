-- Rerunnable: starts staging and marts from scratch each time.
DROP SCHEMA IF EXISTS stg CASCADE;
DROP SCHEMA IF EXISTS mart CASCADE;
CREATE SCHEMA stg;
CREATE SCHEMA mart;

CREATE TABLE stg.punctuality (
    time_period            text,
    operator               text,
    recorded_station_stops integer,
    on_time_pct            numeric,
    time_to_3_pct          numeric,
    time_to_15_pct         numeric
);

CREATE TABLE stg.cancellations (
    time_period         text,
    operator            text,
    trains_planned      integer,
    part_cancelled      integer,
    full_cancelled      integer,
    cancellation_number numeric,
    canc_nr_network     numeric,
    canc_nr_external    numeric,
    canc_toc_fault      numeric,
    canc_toc_external   numeric,
    cancellations_pct   numeric
);

CREATE TABLE stg.delay (
    time_period   text,
    operator      text,
    cause_code    text,
    delay_minutes numeric
);

SELECT 'punctuality' AS table_name, COUNT(*) FROM stg.punctuality
UNION ALL SELECT 'cancellations', COUNT(*) FROM stg.cancellations
UNION ALL SELECT 'delay', COUNT(*) FROM stg.delay;