-- Days of data (single stat card)

SELECT
	MAX(date_utc) - MIN(date_utc) AS total_days,
	MIN(date_utc) AS date_start,
	MAX(date_utc) AS date_end
FROM analytics.aq_daily
