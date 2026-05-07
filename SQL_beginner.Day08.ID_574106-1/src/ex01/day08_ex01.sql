-- Session #1
BEGIN;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #2
BEGIN;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #1
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';

-- Session #2
-- Пока не сделаем COMMIT в #1 операция будет заблокирована (зависание)
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';

-- Session #1
-- Сразу выполняется предыдущая
COMMIT;

-- Session #2
COMMIT;

-- Session #1
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';

-- Session #2
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';