CREATE OR REPLACE VIEW v_price_with_discount AS
SELECT 
    person.name,
    menu.pizza_name,
    menu.price,
    round(menu.price * 0.9) AS discount_price
FROM 
    person_order po
    JOIN person ON person.id = po.person_id
    JOIN menu ON menu.id = po.menu_id
ORDER BY 
    person.name, 
    menu.pizza_name