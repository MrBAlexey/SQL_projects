CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop bigint default 10)
    RETURNS TABLE 
            (
                current_num BIGINT
            )
    LANGUAGE SQL 
AS
    $$
		WITH RECURSIVE fib(prev_num, current_num) AS
			(
				SELECT 
					0 AS prev_num, 
					1 AS current_num
				UNION ALL
				SELECT 
					current_num, 
					prev_num + current_num			
				FROM fib
				WHERE current_num < pstop
			)
            SELECT prev_num
			FROM fib;				
 
    $$;


SELECT *
FROM fnc_fibonacci(100);

SELECT *
FROM fnc_fibonacci(22);