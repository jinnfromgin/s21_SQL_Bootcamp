WITH male_base AS (
    SELECT piz.name AS pizzeria_name
    FROM person_visits pv 
    JOIN pizzeria piz ON pv.pizzeria_id = piz.id
    JOIN person ON pv.person_id = person.id
    WHERE gender = 'male'
), female_base AS (
    SELECT piz.name AS pizzeria_name
    FROM person_visits pv 
    JOIN pizzeria piz ON pv.pizzeria_id = piz.id
    JOIN person ON pv.person_id = person.id
    WHERE gender = 'female'
), male as (
    SELECT * FROM male_base
    EXCEPT ALL
    SELECT * FROM female_base
), female AS (
    SELECT * FROM female_base
    EXCEPT ALL
    SELECT * FROM male_base
)
SELECT * FROM male
UNION ALL
SELECT * FROM female
ORDER BY pizzeria_name;

/* Удалить перед пушем проверял работу подзапросов */
WITH male_base AS (
    SELECT piz.name AS pizzeria_name
    FROM person_visits pv 
    JOIN pizzeria piz ON pv.pizzeria_id = piz.id
    JOIN person ON pv.person_id = person.id
    WHERE gender = 'male'
), female_base AS (
    SELECT piz.name AS pizzeria_name
    FROM person_visits pv 
    JOIN pizzeria piz ON pv.pizzeria_id = piz.id
    JOIN person ON pv.person_id = person.id
    WHERE gender = 'female'
), female AS (
    SELECT * FROM female_base
    EXCEPT ALL
    SELECT * FROM male_base
) SELECT * FROM female;