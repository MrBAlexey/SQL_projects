--first session
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
--second session
BEGIN TRANSACTION ISOLATION LEVEL SERIALIZABLE;
--first session
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--second session
update pizzeria SET rating = 3.0 WHERE name = 'Pizza Hut';
COMMIT;
--first session
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
COMMIT;
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
--second session
SELECT * FROM pizzeria WHERE name = 'Pizza Hut';
