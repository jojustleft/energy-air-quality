-- tests/assert_unchanged_non_override.sql
-- This tests fails if non-overriden anomaly measurements differ between before and after the override

SELECT ts_utc, location_id, parameter, units, measurement FROM staging.int_measurements_clean WHERE NOT is_overriden
EXCEPT ALL
SELECT ts_utc, location_id, parameter, units, measurement FROM staging.int_measurements
