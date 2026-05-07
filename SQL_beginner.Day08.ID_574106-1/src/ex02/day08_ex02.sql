-- Session #1
BEGIN;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Session #2
BEGIN;
SET TRANSACTION ISOLATION LEVEL REPEATABLE READ;

-- Session #1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #1
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';

-- Session #2
-- Из за snapshot'а в s1 обнаруживается что строка изменена и psql откатывает транзакцию
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';

-- Session #1
COMMIT;

-- Session #2
COMMIT;
-- Для дальнейшего выполнения
ROLLBACK;

-- Session #1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';