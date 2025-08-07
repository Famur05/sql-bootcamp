SELECT address, ROUND((MAX(age)::FLOAT-(MIN(age)::FLOAT/MAX(age)::FLOAT))::NUMERIC, 2)::FLOAT AS formula,
ROUND(AVG(age), 2)::FLOAT AS average,
CASE
	WHEN ROUND((MAX(age)::FLOAT-(MIN(age)::FLOAT/MAX(age)::FLOAT))::NUMERIC, 2) > ROUND(AVG(age), 2)::FLOAT THEN true
	ELSE false
END AS comparison FROM person
GROUP BY address
ORDER BY address