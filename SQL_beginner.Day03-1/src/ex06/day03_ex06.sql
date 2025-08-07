SELECT table_1.pizza_name, piz_1.name AS pizzeria_name_1, piz_2.name AS pizzeria_name_2, table_1.price FROM menu AS table_1
JOIN menu AS table_2 ON table_2.pizza_name = table_1.pizza_name
JOIN pizzeria AS piz_1 ON piz_1.id = table_1.pizzeria_id 
JOIN pizzeria AS piz_2 ON piz_2.id = table_2.pizzeria_id
WHERE table_1.pizza_name = table_2.pizza_name AND table_1.price = table_2.price AND
piz_1.id > piz_2.id