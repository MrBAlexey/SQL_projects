SELECT table_1.name, 
    coalesce(table_1.total_count, 0) + coalesce(table_2.total_count, 0) AS total_count
FROM
(
    SELECT pizzeria.name,
        count(*) AS total_count
    FROM person_visits pv 
        JOIN pizzeria ON pv.pizzeria_id = pizzeria.id 
    GROUP BY pizzeria.name
) AS table_1
FULL JOIN
(
    SELECT pizzeria.name,
    count(*) AS total_count
    FROM person_order po
        JOIN menu ON po.menu_id = menu.id 
        JOIN pizzeria ON menu.pizzeria_id = pizzeria.id 
    GROUP BY pizzeria.name
) AS table_2 ON table_1.name = table_2.name
ORDER BY 2 DESC, 1