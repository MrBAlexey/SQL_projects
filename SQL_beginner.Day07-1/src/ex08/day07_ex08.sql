SELECT 
    person.address,
    pizzeria.name,
    count(po.id) AS count_of_orders
FROM person_order po 
    JOIN menu ON menu.id = po.menu_id
    JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
    JOIN person ON person.id = po.person_id
GROUP BY person.address, pizzeria.name
ORDER BY person.address, pizzeria.name 