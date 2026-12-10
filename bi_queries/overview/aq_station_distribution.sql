-- Distribution of retrieved OpenAQ stations (map view)

SELECT
	lat AS "Latitude",
	lon AS "Longitude",
	id AS "Location Id",
	name AS "Location name"
FROM analytics.dim_locations
