/*
Replace each anomalous period declared in seeds/sensor_anomalies.csv by random noise with mean and standard deviation based on the baseline.
*/

WITH
    raw_readings AS (
        SELECT
            ts_utc,
            location_id,
            parameter,
            units,
            measurement,
        FROM {{ ref('int_measurements') }}
    ),
    overrides AS (
        SELECT * FROM {{ ref('sensor_anomalies') }}
    ),
    baseline AS (
        SELECT
            o.location_id,
            o.sensor_id,
            o.parameter,
            anomaly_start,
            anomaly_end,
            avg(measurement) AS baseline_mean,
            stddev(measurement) AS baseline_stddev,
            abs(hash(o.location_id || o.sensor_id)) / ~0::UBIGINT AS baseline_random
        FROM overrides o
            INNER JOIN raw_readings r
            ON r.location_id = o.location_id
                AND r.parameter = o.parameter
                AND r.ts_utc BETWEEN o.baseline_start AND o.baseline_end
        GROUP BY o.location_id, o.sensor_id, o.parameter, anomaly_start, anomaly_end
    )
SELECT
    r.ts_utc,
    r.location_id,
    r.parameter,
    units,
    CASE WHEN (b.location_id IS NOT NULL AND b.sensor_id IS NOT NULL) THEN true ELSE false END AS is_overriden,
    CASE
        WHEN (b.location_id IS NOT NULL AND b.sensor_id IS NOT NULL) THEN
            -- Box–Muller transform
            b.baseline_mean + (b.baseline_stddev * sqrt(-2.0 * ln(nullif(b.baseline_random, 0))) * cos(2.0 * pi() * b.baseline_random))
        ELSE r.measurement
    END AS measurement
FROM raw_readings r
    LEFT JOIN baseline b
    ON r.location_id = b.location_id
        AND r.parameter = b.parameter
        AND r.ts_utc BETWEEN b.anomaly_start AND b.anomaly_end
ORDER BY ts_utc, location_id, parameter
