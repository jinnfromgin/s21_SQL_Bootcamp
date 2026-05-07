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
    SELECT 
        point1 AS path,
        point1,
        point2,
        cost
    FROM nodes
    WHERE point1 = 'a'
    UNION
    SELECT 
        routes.path || ',' || nodes.point1 AS path,
        nodes.point1,
        nodes.point2,
        routes.cost + nodes.cost
    FROM routes
    JOIN nodes 
        ON routes.point2 = nodes.point1
    WHERE 
        path NOT LIKE '%' || nodes.point1 || '%' 
),

completed_routes AS (
    SELECT 
        cost AS total_cost,
        '{' || path || ',a}' AS tour
    FROM routes
    WHERE 
        LENGTH(path) = 7 
        AND point2 = 'a'
),

min_max_cost AS (
    SELECT 
        MIN(total_cost) AS min_cost,
        MAX(total_cost) AS max_cost
    FROM completed_routes
)

SELECT 
    cr.total_cost,
    cr.tour
FROM completed_routes cr
JOIN min_max_cost mmc
    ON cr.total_cost = mmc.min_cost OR cr.total_cost = mmc.max_cost
ORDER BY cr.total_cost, cr.tour;
