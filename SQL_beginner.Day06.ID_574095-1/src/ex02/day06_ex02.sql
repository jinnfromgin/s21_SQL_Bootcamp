SELECT person.name,
       menu.pizza_name,
       menu.price,
       TRIM(TRAILING '.' FROM 
            TO_CHAR(menu.price - (menu.price * person_discounts.discount / 100), 'FM999999999.999')
       ) AS discount_price,
       pizzeria.name
FROM person
JOIN person_order ON person.id = person_order.person_id
JOIN menu ON person_order.menu_id = menu.id
JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
JOIN person_discounts ON person_discounts.person_id = person.id AND pizzeria.id = person_discounts.pizzeria_id
ORDER BY person.name, menu.pizza_name;