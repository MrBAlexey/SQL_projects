CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS 
SELECT pizzeria.name AS pizzeria_name
FROM 
    menu
    JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
    JOIN person_visits pv ON menu.pizzeria_id = pv.pizzeria_id
    JOIN person ON person.id = pv.person_id
WHERE 
	price < 800
    AND person.name = 'Dmitriy' 
    AND visit_date = '2022-01-08'