INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT (SELECT MAX(id)+gen_num FROM person_order) AS id,
	id AS person_id,
	(SELECT id FROM menu WHERE menu.pizza_name = 'greek pizza') AS menu_id,
	'2022-02-25' AS order_date
FROM person
JOIN generate_series(1, (SELECT COUNT(*) FROM person)) AS gen_num ON gen_num = person.id