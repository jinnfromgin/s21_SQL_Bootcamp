CREATE OR REPLACE FUNCTION fnc_persons_male()
-- Не уверен можно ли вставлять собственные типы или обязан использовать %TYPE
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
    WHERE gender = 'male';
$$;

CREATE OR REPLACE FUNCTION fnc_persons_female()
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
    WHERE gender = 'female';
$$;

SELECT * FROM fnc_persons_male();
SELECT * FROM fnc_persons_female();