-- DROP TABLE person_audit CASCADE;

CREATE TABLE person_audit (
    created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    type_event CHAR(1) DEFAULT 'I' NOT NULL,
    row_id BIGINT NOT NULL,
    name VARCHAR,
    age INTEGER,
    gender VARCHAR, 
    address VARCHAR,
    CONSTRAINT ch_type_event CHECK (type_event IN ('I', 'U', 'D'))
);

CREATE OR REPLACE FUNCTION fnc_trg_person_insert_audit()
RETURNS TRIGGER 
LANGUAGE PLPGSQL
AS $$
BEGIN
    -- Дублируем вставку из person в person_audit 
    INSERT INTO person_audit (row_id, name, age, gender, address, type_event)
    VALUES (NEW.id, NEW.name, NEW.age, NEW.gender, NEW.address, 'I');
    -- AFTER игнорит воз значение, но все делается ради синтаксиса
    RETURN NEW; -- =(10,'Damir', 22, 'male', 'Irkutsk')
END;
$$;

CREATE TRIGGER trg_person_insert_audit
    AFTER INSERT ON person 
    FOR EACH ROW
    EXECUTE FUNCTION fnc_trg_person_insert_audit();

INSERT INTO person(id, name, age, gender, address) 
    VALUES (10,'Damir', 22, 'male', 'Irkutsk');


SELECT * FROM person WHERE id = 10;
SELECT * FROM person_audit WHERE row_id = 10;