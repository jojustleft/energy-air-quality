-- Missing data % (single stat card)
-- Note: {{id}} represents the selected OpenAQ location Id

SELECT
	(COUNT(date_utc) FILTER (WHERE mean IS NULL))::float / COUNT(date_utc)::float * 100 AS share_missing
FROM analytics.fct_aq_daily
WHERE location_id = {{id}}
