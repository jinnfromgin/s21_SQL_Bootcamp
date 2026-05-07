SELECT visit_stat.name, COALESCE(visit_stat.count,0) + COALESCE(order_stat.count,0) AS total_count
FROM (SELECT pizzeria.name, COUNT(*) AS "count"
    FROM person_visits 
    JOIN pizzeria ON pizzeria.id = person_visits.pizzeria_id
    GROUP BY pizzeria.name) AS visit_stat 
FULL JOIN
    (SELECT pizzeria.name, COUNT(*) AS "count"
    FROM person_order JOIN menu ON person_order.menu_id = menu.id
    JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
    GROUP BY pizzeria.name) AS order_stat ON visit_stat.name = order_stat.name
ORDER BY 2 DESC, 1;