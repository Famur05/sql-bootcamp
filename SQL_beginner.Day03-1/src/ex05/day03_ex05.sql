SELECT pizzeria.name AS pizzeria_name FROM person
JOIN person_visits ON person_visits.person_id = person.id
FULL JOIN person_order ON person_order.order_date = person_visits.visit_date
JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
WHERE person.name = 'Andrey' AND person_order.order_date IS NULL
ORDER BY pizzeria_name