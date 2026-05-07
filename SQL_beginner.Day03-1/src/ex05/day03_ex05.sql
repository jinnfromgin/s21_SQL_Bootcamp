WITH visited AS (
    SELECT piz.name AS pizzeria_name
    FROM person_visits pv
    JOIN person p ON p.id = pv.person_id
    JOIN pizzeria piz ON piz.id = pv.pizzeria_id
    WHERE p.name = 'Andrey'
), 
ordered AS (
SELECT piz.name AS pizzeria_name
FROM person_order po
JOIN person p ON p.id = po.person_id
JOIN menu m ON m.id = po.menu_id
JOIN pizzeria piz ON piz.id = m.pizzeria_id
WHERE p.name = 'Andrey'
)

SELECT * FROM visited
EXCEPT
SELECT * FROM ordered
ORDER BY pizzeria_name;