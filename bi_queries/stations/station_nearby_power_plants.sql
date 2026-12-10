-- Air quality station and nearby power plants (map view)
-- Note: {{id}} represents the selected OpenAQ location Id

SELECT
	type AS "Entry type",
	primary_fuel AS "Primary fuel",
	lat AS "Latitude",
	lon AS "Longitude"
FROM (
    SELECT
        'Air quality station' AS type,
        '' AS primary_fuel,
        lat,
        lon
    FROM analytics.dim_locations
    WHERE id = {{id}}
)
UNION ALL
(
	SELECT
		'Power plant' AS type,
		primary_fuel,
		power_plant_lat AS lat,
		power_plant_lon AS lon
	FROM analytics.dim_distances
	WHERE
		location_id = {{id}}
		AND distance_m <= 10000
)
