--first sesssion
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
--second session
SHOW TRANSACTION ISOLATION LEVEL;
BEGIN;
--first session
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--second session
update pizzeria SET rating = 3.6 WHERE name = 'Pizza Hut';
COMMIT;
--first session
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
COMMIT;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--second session
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';