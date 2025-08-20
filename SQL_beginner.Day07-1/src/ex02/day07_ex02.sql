(
    SELECT pizzeria.name,
        count(*) AS count,
		'visit' AS action_type
    FROM pizzeria
        JOIN person_visits pv ON pv.pizzeria_id = pizzeria.id 
    GROUP BY pizzeria.name
	ORDER BY count DESC
	LIMIT 3
)
UNION
(
    SELECT pizzeria.name,
    count(*) AS count,
	'order' AS action_type
    FROM person_order po
        JOIN menu ON po.menu_id = menu.id 
        JOIN pizzeria ON menu.pizzeria_id = pizzeria.id 
    GROUP BY pizzeria.name
	ORDER BY count DESC
	LIMIT 3
)
ORDER BY 3, 2 DESC