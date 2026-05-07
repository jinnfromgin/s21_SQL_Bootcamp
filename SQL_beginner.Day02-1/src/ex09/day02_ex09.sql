WITH order_pepperoni AS (
    SELECT person.name AS p_names
    FROM person_order
    JOIN person ON person_order.person_id = person.id
    JOIN menu ON person_order.menu_id = menu.id
    WHERE person.gender = 'female' AND pizza_name = 'pepperoni pizza'
), order_cheese AS (
    SELECT person.name as c_names
    FROM person_order
    JOIN person ON person_order.person_id = person.id
    JOIN menu ON person_order.menu_id = menu.id
    WHERE person.gender = 'female' AND pizza_name = 'cheese pizza'
)
SELECT person.name
FROM person
JOIN order_pepperoni ON order_pepperoni.p_names = person.name
JOIN order_cheese ON order_cheese.c_names = person.name;
