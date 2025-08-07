SELECT person.name, COUNT(*) AS count_of_visits FROM person_visits
JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
JOIN person ON person.id = person_visits.person_id
GROUP BY person.name
HAVING COUNT(*) > 3