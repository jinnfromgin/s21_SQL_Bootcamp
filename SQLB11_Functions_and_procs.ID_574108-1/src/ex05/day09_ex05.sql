DROP FUNCTION IF EXISTS fnc_persons_female();
DROP FUNCTION IF EXISTS fnc_persons_male();

CREATE OR REPLACE FUNCTION fnc_persons(IN pgender varchar DEFAULT 'female')
RETURNS TABLE (
    id person.id%TYPE,
    name person.name%TYPE,
    age person.age%TYPE,
    gender person.gender%TYPE,
    address person.address%TYPE
) 
LANGUAGE SQL
AS $$
    SELECT id, name, age, gender, address 
    FROM person 
    WHERE gender = pgender;
$$;

SELECT * FROM fnc_persons(pgender := 'male');

SELECT * FROM fnc_persons();