-- Имеется 4 города (a, b, c и d) и дуги между ними с расходами (или налогами). На самом деле стоимость равна (a,b) = (b,a).
-- Создайте таблицу с именованными узлами, используя структуру {point1, point2, cost} и заполните данные на основе изображения
-- (помните, что между двумя узлами есть прямые и обратные пути).
-- Пожалуйста, напишите оператор SQL, который возвращает все туры (также известные как маршруты) с: 
    -- 1. минимальной стоимостью проезда,
-- если мы начинаем с города «а».
-- Помните, вам нужно найти самый дешевый способ посетить все города и вернуться в исходную точку.
-- Пожалуйста, отсортируйте данные по общей стоимости (total_cost), а затем по туру().

WITH RECURSIVE trip AS 
    -- point1
    (
        -- Начальная точка (anchor/стартовая часть рекурсии)
        SELECT 
            point1 AS start_city,
            point2 AS current_city,
            point1 || ',' || point2 AS path,
            cost AS total_cost,
            1 AS step
        FROM journey
        WHERE point1 = 'A'

      UNION ALL

        -- Расчёт пути (Recursive part)
        SELECT 
            trip.start_city,
            journey.point2 AS current_city,
            trip.path || ',' || journey.point2 AS path,
            trip.total_cost + journey.cost AS total_cost,
            trip.step + 1
        FROM 
            trip
            JOIN journey ON trip.current_city = journey.point1
        WHERE 
            trip.path NOT LIKE '%' || 
            journey.point2 || '%' 
            AND trip.step < 3
    ),


    --point2
    -- Завершаем тур, возвращаясь в начальный город
    finished_trip AS 
        (
            SELECT
                trip.total_cost + journey.cost AS total_cost,
                '{' || trip.path || ',' || trip.start_city || '}' AS trip
            FROM trip
                JOIN journey ON trip.current_city = journey.point1
            WHERE journey.point2 = trip.start_city AND trip.step = 3 
        ),
    
    -- Находим минимальную/максимальную стоимость 
    min_or_max_cost AS
        (
            SELECT
                MIN(total_cost) AS min_or_max_total_cost
            FROM finished_trip
          UNION
            SELECT
                MAX(total_cost) AS min_or_max_total_cost
            FROM finished_trip
        )
    

    -- Выводим маршруты с min/max стоимостью
    SELECT
        finished_trip.total_cost,
        finished_trip.trip
    FROM finished_trip
        JOIN min_or_max_cost ON finished_trip.total_cost = min_or_max_cost.min_or_max_total_cost
    ORDER BY total_cost, finished_trip.trip;