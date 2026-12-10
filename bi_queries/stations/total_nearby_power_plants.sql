-- Nearby power plants (single stat card)
-- Note: {{id}} represents the selected OpenAQ location Id

SELECT nearby_stations
FROM analytics.dim_locations
WHERE id = {{id}}
