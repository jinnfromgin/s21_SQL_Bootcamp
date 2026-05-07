CREATE OR REPLACE FUNCTION fnc_person_visits_and_eats_on_date(
    IN pperson varchar DEFAULT 'Dmitriy',
    IN pprice numeric DEFAULT 500,
    IN pdate date DEFAULT '2022-01-08'
)
RETURNS TABLE (pizzeria_name varchar) -- можно было оставить просто name, но больше для понимания что это piz.name
LANGUAGE PLPGSQL
AS $$
BEGIN
    RETURN QUERY -- SQL запрос > рез-тат QUERY в RETURNS TABLE
    SELECT DISTINCT pizzeria.name AS pizzeria_name
    FROM person_visits
    JOIN person ON person_visits.person_id = person.id
    JOIN pizzeria ON person_visits.pizzeria_id = pizzeria.id
    JOIN menu ON pizzeria.id = menu.pizzeria_id
    WHERE person.name = pperson
      AND person_visits.visit_date = pdate
      AND menu.price < pprice;
END;
$$;

SELECT * FROM fnc_person_visits_and_eats_on_date(pprice := 800);

SELECT * FROM fnc_person_visits_and_eats_on_date(
    pperson := 'Anna',
    pprice := 1300,
    pdate := '2022-01-01'
);