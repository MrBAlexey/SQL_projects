SELECT
  menu.pizza_name,
  pizzeria.name AS pizzeria_name
FROM
  person_order po
  INNER JOIN menu ON po.menu_id = menu.id
  INNER JOIN person ON po.person_id = person.id
  INNER JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
WHERE
  person.name in ('Denis', 'Anna')
ORDER BY 1,2