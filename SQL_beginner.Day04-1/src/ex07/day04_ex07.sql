INSERT INTO person_visits(id, person_id, pizzeria_id, visit_date)
VALUES ((SELECT MAX(id)+1 FROM person_visits), (SELECT id FROM person WHERE person.name = 'Dmitriy'),
(SELECT pizzeria.id FROM person
JOIN person_visits ON person_visits.person_id = person.id
JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
JOIN menu ON menu.pizzeria_id = pizzeria.id
WHERE person.name = 'Dmitriy' AND pizzeria.name <> 'Papa Johns' AND price < 800), '2022-01-08');
REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;