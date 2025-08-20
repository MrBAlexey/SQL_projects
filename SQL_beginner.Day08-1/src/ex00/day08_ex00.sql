--first session
BEGIN;
UPDATE pizzeria SET rating = 5 WHERE name = 'Pizza Hut';
COMMIT;
--second session
SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';
--before commit
SELECT * FROM pizzeria WHERE name  = 'Pizza Hut';