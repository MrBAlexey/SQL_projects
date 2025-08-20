SELECT 
    person.name, 
    menu.pizza_name, 
    menu.price, 
    menu.price - (menu.price * pd.discount / 100) AS discount_price,
    pizzeria.name AS pizzeria_name
FROM person_order po 
    JOIN menu ON menu.id = po.menu_id
    JOIN person ON person.id = po.person_id
    JOIN person_discounts pd ON person.id = pd.person_id AND pd.pizzeria_id = menu.pizzeria_id
    JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
    ORDER BY 1,2