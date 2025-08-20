--first session
SHOW TRANSACTION ISOLATION LEVEL;
--second session
BEGIN TRANSACTION ISOLATION LEVEL READ COMMITTED;
--first session
SELECT sum(rating) FROM pizzeria;
--second session
INSERT INTO pizzeria
VALUES
(10, 'Kazan Pizza', 5);
COMMIT;
--first session
SELECT sum(rating) FROM pizzeria;
COMMIT;
--second session
SELECT sum(rating) FROM pizzeria;