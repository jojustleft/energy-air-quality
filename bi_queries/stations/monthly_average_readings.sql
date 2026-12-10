-- Monthly average air quality readings (time series)
-- Note: {{id}} represents the selected OpenAQ location Id

SELECT
	month_utc AS "Month (UTC)",
	parameter AS "Parameter",
	mean_p50 AS "Average daily p50"
FROM analytics.fct_aq_monthly
WHERE 
	location_id = {{id}}
	AND logged_days > 15
ORDER BY month_utc, parameter
