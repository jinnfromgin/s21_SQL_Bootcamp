(SELECT name AS object_name
FROM person
order by name)
UNION ALL
(SELECT pizza_name
FROM menu
order by pizza_name);