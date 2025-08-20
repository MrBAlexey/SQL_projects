SELECT 
    pizzeria.name, 
    count(po.*) AS count_of_orders,
    round(AVG(menu.price),2) AS average_price,
    max(menu.price) AS max_price,
    min(menu.price) AS min_price
FROM
    person_order po 
    JOIN menu ON menu.id = po.menu_id
    JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
GROUP BY pizzeria.name
ORDER BY 1