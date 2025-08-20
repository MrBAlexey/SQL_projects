(
	SELECT pizzeria.name AS pizzeria_name 
    FROM pizzeria
        INNER JOIN menu ON menu.pizzeria_id = pizzeria.id
        INNER JOIN person_order po ON po.menu_id = menu.id
        INNER JOIN person ON person.id = po.person_id
	WHERE person.gender = 'female'
except
	SELECT pizzeria.name 
	FROM pizzeria
		INNER JOIN menu ON menu.pizzeria_id = pizzeria.id
		INNER JOIN person_order po ON po.menu_id = menu.id
		INNER JOIN person ON person.id = po.person_id
	WHERE person.gender = 'male'
)
union 
(
	SELECT pizzeria.name 
	FROM pizzeria
		INNER JOIN menu ON menu.pizzeria_id = pizzeria.id
		INNER JOIN person_order po ON po.menu_id = menu.id
		INNER JOIN person ON person.id = po.person_id
	WHERE person.gender = 'male'
except
	SELECT pizzeria.name 
	FROM pizzeria
		INNER JOIN menu ON menu.pizzeria_id = pizzeria.id
		INNER JOIN person_order po ON po.menu_id = menu.id
		INNER JOIN person ON person.id = po.person_id
	WHERE person.gender = 'female'
)