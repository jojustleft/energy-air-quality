-- OpenAQ locations with highest average amount (bar chart)
-- Note: {{parameter}} represents a filter on the "parameter" column (e.g.: WHERE parameter = "so2")

SELECT
    location_id,
    name,
    AVG(p50) AS mean,
    STDDEV_POP(p50) AS STDDEV
FROM analytics.aq_daily a
    JOIN (
        SELECT id, name
        FROM analytics.dim_locations
    ) d
    ON a.location_id = d.id
WHERE {{parameter}}
GROUP BY location_id, name
ORDER BY mean DESC
LIMIT 5
