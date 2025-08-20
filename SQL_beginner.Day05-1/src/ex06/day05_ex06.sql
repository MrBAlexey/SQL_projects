CREATE INDEX idx_1 ON pizzeria(rating);
SET enable_seqscan = off;
EXPLAIN ANALYZE

SELECT
    m.pizza_name AS pizza_name,
-- max(rating): Это оконная функция, которая вычисляет 
--   максимальное значение rating для набора строк.
    max(rating) 
-- OVER: Ключевое слово, указывающее, что это оконная функция.
        OVER 
            (
-- (PARTITION BY rating): Указывает, что данные 
--   должны быть разбиты на партиции по значению rating. 
--   Это значит, что максимум будет вычисляться отдельно 
--   для каждого уникального значения rating.
                PARTITION BY rating 
                ORDER BY rating 
-- ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING: Определяет диапазон строк, 
--  которые будут включены в вычисление для текущей строки.
-- UNBOUNDED PRECEDING: Включает все строки от начала партиции до текущей строки.
                ROWS BETWEEN UNBOUNDED PRECEDING 
-- UNBOUNDED FOLLOWING: Включает все строки от текущей строки до конца партиции.
                AND UNBOUNDED FOLLOWING
-- Таким образом, для каждой строки будет вычислен максимум по всем строкам в партиции.
-- AS k: Присваивает результату оконной функции псевдоним k.
            ) AS k
FROM  menu m
INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
-- Итак, в результате для каждой строки в выходном наборе будет вычислено 
--     максимальное значение rating среди всех строк с тем же значением rating, 
-- упорядоченных по возрастанию rating. Это позволяет получить для каждой пиццы 
-- максимальный рейтинг пиццерии, в которой она продается.
ORDER BY 1,2;

