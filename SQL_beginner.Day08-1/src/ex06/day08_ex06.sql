--first session
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
--second session
BEGIN TRANSACTION ISOLATION LEVEL REPEATABLE READ;
--first session
SELECT sum(rating) FROM pizzeria;
--second session
INSERT INTO pizzeria 
VALUES(11, 'Kazan Pizza 2', 4);
COMMIT;
--first session
SELECT sum(rating) FROM pizzeria;
COMMIT;
SELECT sum(rating) FROM pizzeria;
--second session
SELECT sum(rating) FROM pizzeria;