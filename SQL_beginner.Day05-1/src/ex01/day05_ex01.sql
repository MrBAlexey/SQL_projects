-- планировщик будет использовать всё, что только можно,чтобы избежать
-- последовательного сканирования
SET enable_seqscan = off;
-- команда, которая выводит, как работает ваш SQL в рамках базы данных,
-- какие подтягиваются структуры, какие страницы, статистика и т.д.
EXPLAIN ANALYZE

SELECT menu.pizza_name, pizzeria.name AS pizzeria_name
FROM menu 
    JOIN pizzeria ON menu.pizzeria_id = pizzeria.id;
