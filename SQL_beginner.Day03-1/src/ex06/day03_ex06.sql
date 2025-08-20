SELECT 
	mu_1.pizza_name, 
	pizzeria_1.name AS pizzeria_name_1,  
	pizzeria_2.name AS pizzeria_name_2,
	mu_1.price
FROM
	menu mu_1
    JOIN menu mu_2 ON mu_1.id <> mu_2.id 
		AND mu_1.price = mu_2.price
		AND mu_1.pizzeria_id > mu_2.pizzeria_id
		AND mu_1.pizza_name = mu_2.pizza_name
    JOIN pizzeria pizzeria_1 ON mu_1.pizzeria_id = pizzeria_1.id
    JOIN pizzeria pizzeria_2 ON mu_2.pizzeria_id = pizzeria_2.id
ORDER BY 1