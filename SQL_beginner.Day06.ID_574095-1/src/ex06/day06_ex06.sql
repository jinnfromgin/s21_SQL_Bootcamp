CREATE SEQUENCE seq_person_discounts START 1;
-- Лучше сначала назначить sequence как DEFAULT и потом устанавливать значение
ALTER TABLE person_discounts ALTER COLUMN id SET DEFAULT NEXTVAL('seq_person_discounts');
SELECT SETVAL('seq_person_discounts', (SELECT COUNT(*)+1 FROM person_discounts));
