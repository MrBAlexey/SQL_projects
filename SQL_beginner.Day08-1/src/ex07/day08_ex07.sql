BEGIN;
--second session
BEGIN;
--first session
UPDATE pizzeria SET rating = 5 WHERE id = 1;
--second session
UPDATE pizzeria SET rating = 4 WHERE id = 2;
--first session
UPDATE pizzeria SET rating = 5 WHERE id = 2;
--second session
UPDATE pizzeria SET rating = 4 WHERE id = 1;
--first session
COMMIT;
--second session
COMMIT;