SELECT 
	pizza_name, 
	price, 
	pizzeria.name AS pizzeria_name, 
	pv.visit_date
FROM
	person_visits pv 
	INNER JOIN menu ON pv.pizzeria_id = menu.pizzeria_id
	INNER JOIN person ON pv.person_id = person.id
	INNER JOIN pizzeria ON pv.pizzeria_id = pizzeria.id
WHERE person.name = 'Kate' 
	AND menu.price BETWEEN 800 AND 1000
ORDER BY pizza_name, price, pizzeria_name