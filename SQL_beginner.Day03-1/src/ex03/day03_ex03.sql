SELECT table_1.name AS pizzeria_name FROM (
	SELECT pizzeria.name FROM person_visits
	JOIN person ON person.id = person_visits.person_id
	JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
	WHERE person.gender = 'female'
	EXCEPT ALL
	SELECT pizzeria.name FROM person_visits
	JOIN person ON person.id = person_visits.person_id
	JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
	WHERE person.gender = 'male'
) AS table_1
UNION ALL
SELECT * FROM (
	SELECT pizzeria.name FROM person_visits
	JOIN person ON person.id = person_visits.person_id
	JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
	WHERE person.gender = 'male'
	EXCEPT ALL
	SELECT pizzeria.name FROM person_visits
	JOIN person ON person.id = person_visits.person_id
	JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
	WHERE person.gender = 'female'
) AS table_2
ORDER BY pizzeria_name