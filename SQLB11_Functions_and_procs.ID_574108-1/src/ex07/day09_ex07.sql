CREATE OR REPLACE FUNCTION func_minimum(VARIADIC arr numeric[])
RETURNS numeric
LANGUAGE SQL
AS $$
    SELECT MIN(UNNEST) 
    FROM UNNEST(arr); -- массив в отдельнные строки
$$;

SELECT func_minimum(VARIADIC arr => ARRAY[10.0, -1.0, 5.0, 4.4]);