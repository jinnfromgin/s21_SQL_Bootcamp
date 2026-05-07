/* with not_ordered AS (
    SELECT *
    FROM menu
    WHERE NOT EXISTS (
        SELECT menu_id 
        FROM person_order 
        WHERE menu_id = menu.id
    )
)
SELECT no.pizza_name, no.price, pizzeria.name AS pizzeria_name
FROM not_ordered no
JOIN pizzeria ON no.pizzeria_id = pizzeria.id
ORDER BY pizza_name, price; */


WITH not_ordered AS (
    SELECT menu.id AS menu_id
    FROM menu
    EXCEPT
    SELECT po.menu_id
    FROM person_order po
    ORDER BY menu_id
), pizzas_list AS (
    SELECT * FROM menu
    JOIN not_ordered no ON menu.id = no.menu_id
)
SELECT pl.pizza_name, pl.price, piz.name AS pizzeria_name
FROM pizzas_list pl 
JOIN pizzeria piz ON pl.pizzeria_id = piz.id
ORDER BY pizza_name, price;