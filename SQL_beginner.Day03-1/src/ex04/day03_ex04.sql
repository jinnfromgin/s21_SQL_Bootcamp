WITH male_order AS (
    SELECT piz.name AS pizzeria_name
    FROM person_order po
    JOIN menu ON po.menu_id = menu.id
    JOIN pizzeria piz ON menu.pizzeria_id = piz.id
    JOIN person ON po.person_id = person.id
    WHERE gender = 'male'
), female_order AS (
    SELECT piz.name AS pizzeria_name
    FROM person_order po
    JOIN menu ON po.menu_id = menu.id
    JOIN pizzeria piz ON menu.pizzeria_id = piz.id
    JOIN person ON po.person_id = person.id
    WHERE gender = 'female'    
), only_male AS (
    SELECT * FROM male_order
    EXCEPT
    SELECT * FROM female_order
), only_female AS (
    SELECT * FROM female_order
    EXCEPT
    SELECT * FROM male_order
)
SELECT * FROM only_male
UNION
SELECT * FROM only_female
ORDER BY pizzeria_name;