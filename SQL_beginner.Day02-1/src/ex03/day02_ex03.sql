WITH person_visits_copy AS (
	SELECT person_id, visit_date
	FROM person_visits 
	WHERE person_id = 1 OR person_id = 2
)
SELECT missing_date::date FROM person_visits_copy
FULL JOIN generate_series('2022-01-01','2022-01-10', '1 day'::interval) AS missing_date
ON missing_date = person_visits_copy.visit_date
WHERE visit_date IS NULL
ORDER BY person_id