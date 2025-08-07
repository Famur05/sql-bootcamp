CREATE TABLE nodes (
 point1 CHAR(1),
 point2 CHAR(1),
 cost INTEGER
);

INSERT INTO nodes (point1, point2, cost) VALUES
('a', 'b', 10),
('b', 'a', 10),
('a', 'c', 15),
('c', 'a', 15),
('a', 'd', 20),
('d', 'a', 20),
('b', 'c', 35),
('c', 'b', 35),
('b', 'd', 25),
('d', 'b', 25),
('d', 'c', 30),
('c', 'd', 30);


WITH RECURSIVE tours AS (
  SELECT 
    point1 AS start_city,
    '{' || point1 || ',' || point2 AS tour,
    point2 AS current_city,
    cost AS total_cost,
    ARRAY[point1::text, point2::text] AS cities_visited
  FROM nodes
  WHERE point1 = 'a'
  
  UNION ALL
  
  SELECT 
    t.start_city,
    t.tour || ',' || n.point2,
    n.point2 AS current_city,
    t.total_cost + n.cost AS total_cost,
    t.cities_visited || n.point2::text AS cities_visited
  FROM tours t
  JOIN nodes n ON t.current_city = n.point1
  WHERE 
    n.point2 NOT IN (SELECT unnest(t.cities_visited))
    AND ARRAY_LENGTH(t.cities_visited, 1) < 4
),
all_tours AS (
  SELECT 
    t.total_cost + n.cost AS total_cost,
    CASE 
      WHEN n.point2 = t.start_city THEN t.tour || ',' || n.point2 || '}'
      ELSE t.tour || ',' || n.point2 || ',' || t.start_city
    END AS tour
  FROM tours t
  JOIN nodes n ON t.current_city = n.point1 AND n.point2 = t.start_city
  WHERE ARRAY_LENGTH(t.cities_visited, 1) = 4
)
SELECT 
  total_cost,
  tour
FROM all_tours
WHERE total_cost = (SELECT MIN(total_cost) FROM all_tours)
ORDER BY total_cost, tour;
