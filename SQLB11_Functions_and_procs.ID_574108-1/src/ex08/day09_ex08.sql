CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop integer DEFAULT 10)
RETURNS TABLE (fibonacci_number integer) 
LANGUAGE PLPGSQL
AS $$
DECLARE
    a integer := 0;
    b integer := 1;
BEGIN
    WHILE a < pstop LOOP
        fibonacci_number := a;
        RETURN NEXT;
        SELECT b, a + b INTO a, b;  -- Обновляем за одну операцию
    END LOOP;
END;
$$;

SELECT * FROM fnc_fibonacci(100);
SELECT * FROM fnc_fibonacci();