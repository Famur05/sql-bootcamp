CREATE VIEW v_generated_dates AS
SELECT our_date::date AS generated_date
FROM generate_series('2022-01-01','2022-01-31', '1 day'::interval) AS our_date
ORDER BY generated_date