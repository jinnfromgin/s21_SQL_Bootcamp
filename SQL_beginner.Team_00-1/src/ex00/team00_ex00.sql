CREATE TABLE nodes (
  point1 VARCHAR,
  point2 VARCHAR,
  cost INTEGER
);

INSERT INTO nodes (point1, point2, cost)
VALUES
  ('a', 'b', 10),
  ('b', 'a', 10),
  ('a', 'c', 15),
  ('c', 'a', 15),
  ('a', 'd', 20),
  ('d', 'a', 20),
  ('b', 'd', 25),
  ('d', 'b', 25),
  ('d', 'c', 30),
  ('c', 'd', 30),
  ('b', 'c', 35),
  ('c', 'b', 35);

WITH RECURSIVE routes AS (
	SELECT point1 AS path,
		point1,
		point2,
		cost
	FROM nodes
	WHERE point1 = 'a'
	UNION
	SELECT routes.path || ',' || nodes.point1 AS path,
		nodes.point1,
		nodes.point2,
		routes.cost + nodes.cost
	FROM routes
	JOIN nodes ON routes.point2 = nodes.point1
	WHERE path NOT LIKE '%' || nodes.point1 || '%'
)

SELECT cost AS total_cost,
	'{' || path || ',a}' AS tour
FROM routes
WHERE LENGTH(path) = 7 AND point2 = 'a'
	AND cost = (SELECT MIN(cost) 
		FROM routes
		WHERE LENGTH(path) = 7 
		AND point2 LIKE 'a')
ORDER BY total_cost, tour;
