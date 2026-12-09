-- Relation between average air quality measurements and total nearby high polluting power stations (scatter chart)
-- Note: {{parameter}} represents a filter on the "parameter" column (e.g.: WHERE parameter = "so2")

SELECT
    a.location_id AS "Location Id",
    name AS "Location name",
    nearby_stations_high_pollution AS "Nearby stations (high pollution)",
    mean AS "Average reading"
FROM (
	SELECT location_id, AVG(p50) AS mean
	FROM analytics.fct_aq_daily
	WHERE {{parameter}}
	GROUP BY location_id
) a
    JOIN (
        SELECT id, name, nearby_stations_high_pollution
        FROM analytics.dim_locations
    ) d
    ON a.location_id = d.id
