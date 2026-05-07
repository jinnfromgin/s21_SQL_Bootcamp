CREATE OR REPLACE FUNCTION fnc_trg_person_delete_audit()
RETURNS TRIGGER 
LANGUAGE PLPGSQL
AS $$
BEGIN
    INSERT INTO person_audit (row_id, name, age, gender, address, type_event)
    VALUES (OLD.id, OLD.name, OLD.age, OLD.gender, OLD.address, 'D');
    RETURN OLD; -- все тоже самое что и с UPDATE, но только внутри person_audit
END;
$$;

CREATE TRIGGER trg_person_delete_audit
    AFTER DELETE ON person
    FOR EACH ROW
    EXECUTE FUNCTION fnc_trg_person_delete_audit();

DELETE FROM person WHERE id = 10;

SELECT * FROM person_audit ORDER BY created;