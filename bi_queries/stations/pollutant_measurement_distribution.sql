-- Measurement distribution by pollutant (box plot)
-- Note: {{id}} represents the selected OpenAQ location Id

SELECT
	parameter AS "Parameter",
	mean AS "Daily average distribution"
FROM analytics.fct_aq_daily
WHERE
	mean IS NOT NULL
	AND location_id = {{id}}
	AND logged_hours >= 18
ORDER BY parameter
