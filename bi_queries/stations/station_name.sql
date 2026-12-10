-- Air quality station name (single stat card)
-- Note: {{id}} represents the selected OpenAQ location Id

SELECT name FROM analytics.dim_locations WHERE id = {{id}}
