SELECT m.pizza_name, m.price, piz.name AS pizzeria_name, pv.visit_date
FROM person_visits pv
JOIN menu m ON pv.pizzeria_id = m.pizzeria_id
JOIN person p ON pv.person_id = p.id
JOIN pizzeria piz ON pv.pizzeria_id = piz.id
WHERE p.name = 'Kate' and m.price BETWEEN 800 AND 1000
ORDER BY pizza_name, price, pizzeria_name;