(
	SELECT pizzeria.name AS pizzeria_name 
    FROM person_visits pv
        INNER JOIN person ON person.id = pv.person_id
        INNER JOIN pizzeria ON pv.pizzeria_id = pizzeria.id
	WHERE person.name = 'Andrey'
except
	SELECT pizzeria.name 
	FROM person_order po
		INNER JOIN person ON person.id = po.person_id
		INNER JOIN menu ON po.menu_id = menu.id
		INNER JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
	WHERE person.name = 'Andrey'
)