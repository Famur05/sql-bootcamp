SELECT name, SUM(count) AS total_count FROM
	((SELECT p1.name, COUNT(*), 'visit' AS action_type FROM person_visits
	JOIN pizzeria p1 ON p1.id = person_visits.pizzeria_id
	GROUP BY p1.name
	ORDER BY count DESC)
	UNION
	(SELECT p2.name, COUNT(*), 'order' AS action_type FROM person_order
	JOIN menu ON menu.id = person_order.menu_id
	JOIN pizzeria p2 ON p2.id = menu.pizzeria_id
	GROUP BY p2.name
	ORDER BY count DESC)
	ORDER BY action_type, count DESC)
GROUP BY name
ORDER BY total_count DESC, name