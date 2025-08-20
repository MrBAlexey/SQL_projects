--first sesssion
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
--second session
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
--first session
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--second session
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--first session
UPDATE pizzeria SET rating = 4 WHERE name = 'Pizza Hut';
--second session
UPDATE pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
--first session
COMMIT;
--second session
COMMIT;
--first session
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--second session
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
