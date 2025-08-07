COMMENT ON TABLE person_discounts IS 'Это таблица показывает скидки';
COMMENT ON COLUMN person_discounts.id IS 'Это первичный ключ';
COMMENT ON COLUMN person_discounts.person_id IS 'Это внешний ключ для таблицы person';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Это внешний ключ для таблицы pizzeria';
COMMENT ON COLUMN person_discounts.discount IS 'Это скидка в процентах';