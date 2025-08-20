--first sesssion
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
--second session
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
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
