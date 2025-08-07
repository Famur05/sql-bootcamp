SELECT table_1.name AS pizzeria_name FROM (
	SELECT pizzeria.name FROM person_order
	JOIN person ON person.id = person_order.person_id
  	JOIN menu ON menu.id = person_order.menu_id
	JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
	WHERE person.gender = 'female'
	EXCEPT
	SELECT pizzeria.name FROM person_order
	JOIN person ON person.id = person_order.person_id
  	JOIN menu ON menu.id = person_order.menu_id
	JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
	WHERE person.gender = 'male'
) AS table_1
UNION
SELECT * FROM (
	SELECT pizzeria.name FROM person_order
	JOIN person ON person.id = person_order.person_id
  	JOIN menu ON menu.id = person_order.menu_id
	JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
	WHERE person.gender = 'male'
	EXCEPT
	SELECT pizzeria.name FROM person_order
	JOIN person ON person.id = person_order.person_id
  	JOIN menu ON menu.id = person_order.menu_id
	JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
	WHERE person.gender = 'female'
) AS table_2
ORDER BY pizzeria_name