-- OpenAQ stations with highest average readings for selected metric (time series)
-- Note: {{parameter}} represents a filter on the "parameter" column (e.g.: WHERE parameter = "so2")

WITH top_locations AS (
	SELECT location_id, AVG(mean_p50) AS mean
	FROM analytics.fct_aq_monthly
	WHERE {{parameter}}
	GROUP BY location_id
	ORDER BY mean DESC
	LIMIT 5
)
SELECT
    month_utc AS "Month (UTC)",
	location_id,
	name,
	CONCAT(location_id, ' - ', name) AS "Location full",
	mean_p50 AS "Average daily p50"
FROM analytics.fct_aq_monthly a 
	RIGHT JOIN (SELECT id, name FROM analytics.dim_locations) d
	ON a.location_id = d.id
WHERE 
	location_id IN (SELECT location_id FROM top_locations)
	AND {{parameter}}
	AND logged_days > 15
