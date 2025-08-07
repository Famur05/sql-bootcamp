SELECT menu.pizza_name, menu.price, pizzeria.name AS pizzeria_name FROM (
  SELECT id FROM menu
  EXCEPT
  SELECT menu_id FROM person_order
  ORDER BY id
) AS need_id
JOIN menu ON menu.id = need_id.id
JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
ORDER by menu.pizza_name, menu.price