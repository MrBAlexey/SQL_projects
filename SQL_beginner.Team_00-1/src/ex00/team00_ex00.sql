-- Имеется 4 города (a, b, c и d) и дуги между ними с расходами (или налогами). На самом деле стоимость равна (a,b) = (b,a).
-- Создайте таблицу с именованными узлами, используя структуру {point1, point2, cost} и заполните данные на основе изображения
-- (помните, что между двумя узлами есть прямые и обратные пути).
-- Пожалуйста, напишите оператор SQL, который возвращает все туры (также известные как маршруты) с: 
    -- 1. минимальной стоимостью проезда,
-- если мы начинаем с города «а».
-- Помните, вам нужно найти самый дешевый способ посетить все города и вернуться в исходную точку.
-- Пожалуйста, отсортируйте данные по общей стоимости (total_cost), а затем по туру().


--Начало рекурсивного CTE (Common Table Expression) с именем "trip".
WITH RECURSIVE trip AS 
    -- point1
    (
        -- Начальная точка (anchor/стартовая часть рекурсии)
        SELECT 
            point1 AS start_city,
        -- Следующий город становится текущим
            point2 AS current_city,
        -- Создаем начальный путь
            point1 || ',' || point2 AS path,
        -- Начальная стоимость пути
            cost AS total_cost,
        -- Шаг рекурсии '1'
            1 AS step
        FROM journey
        -- Выбираем все маршруты, начинающиеся с города 'A'
        WHERE point1 = 'A'

      UNION ALL

        -- Расчёт пути (Recursive part)
        -- Рекурсивная часть:
        -- Выбирает те же поля, что и в начальной части, но обновляет их значения.
        SELECT 
            trip.start_city,
            journey.point2 AS current_city,
        -- Создается новый столбец path, который добавляет 
        -- текущий город (journey.point2) к существующему пути
            trip.path || ',' || journey.point2 AS path,
        -- Расчет общей стоимости, добавляя стоимость 
        -- текущего участка (journey.cost) к общей стоимости
            trip.total_cost + journey.cost AS total_cost,
        -- Увеличение шага рекурсии на 1.
            trip.step + 1
        FROM 
            trip
        -- Соединяет текущий путь с таблицей маршрутов
            JOIN journey ON trip.current_city = journey.point1
        WHERE 
        -- Исключает уже посещенные города
            trip.path NOT LIKE '%' || journey.point2 || '%' 
        -- Ограничивает длину пути тремя шагами
            AND trip.step < 3
    ),

    --point2
    -- Завершаем тур, возвращаясь в начальный город
    finished_trip AS 
        (
            SELECT
            -- Добавляет стоимость возвращения в начальный город
                trip.total_cost + journey.cost AS total_cost,
            -- Формирует полный путь, включая возврат в начальный город в формате JSON
                '{' || trip.path || ',' || trip.start_city || '}' AS trip
            FROM trip
                JOIN journey ON trip.current_city = journey.point1
            WHERE journey.point2 = trip.start_city AND trip.step = 3 
        ),
    
    -- Находим минимальную стоимость среди завершенных путешествий
    min_cost AS
        (
            SELECT
                MIN(total_cost) AS min_total_cost
            FROM finished_trip
        )
    

    -- Этот запрос находит все возможные маршруты, начинающиеся и заканчивающиеся в городе 'A', 
    -- проходящие через три других города, и выбирает среди них маршруты с минимальной общей стоимостью.
    SELECT
        finished_trip.total_cost,
        finished_trip.trip
    FROM finished_trip
    -- Соединяем finished_trip и min_cost
        JOIN min_cost ON finished_trip.total_cost = min_cost.min_total_cost
    ORDER BY total_cost, finished_trip.trip;