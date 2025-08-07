SELECT
CASE
	WHEN "user".name IS NULL THEN 'not defined'
    ELSE "user".name
END AS name,
CASE
	WHEN "user".lastname IS NULL THEN 'not defined'
    ELSE "user".lastname
END AS lastname,
currency.name AS currency_name,
(balance.money * COALESCE(
  (SELECT rate_to_usd 
   FROM currency
   WHERE currency.id = balance.currency_id AND currency.updated <= balance.updated 
   ORDER BY currency.updated DESC 
   LIMIT 1),
  (SELECT rate_to_usd 
   FROM currency
   WHERE currency.id = balance.currency_id AND currency.updated > balance.updated 
   ORDER BY currency.updated 
   LIMIT 1)
))::FLOAT AS currency_in_usd
FROM balance
LEFT JOIN "user" ON "user".id = balance.user_id
JOIN (SELECT DISTINCT id, name FROM currency) AS currency ON currency.id = balance.currency_id
ORDER BY name DESC, lastname, currency_name