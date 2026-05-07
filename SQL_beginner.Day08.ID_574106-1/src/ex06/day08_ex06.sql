-- Session #1
BEGIN;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Session #2
BEGIN;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Session #1
SELECT SUM(rating) FROM pizzeria;

-- Session #2
-- Тут должен быть косяк с чек-листом, если не исправили
INSERT INTO pizzeria VALUES (11, 'Kazan Pizza 2', 4.0);
COMMIT;

-- Session #1
SELECT SUM(rating) FROM pizzeria;
COMMIT;

-- Session #1
SELECT SUM(rating) FROM pizzeria;

-- Session #2
SELECT SUM(rating) FROM pizzeria;