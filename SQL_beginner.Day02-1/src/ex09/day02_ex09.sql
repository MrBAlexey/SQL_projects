SELECT
  person.name
FROM
  person
  INNER JOIN person_order po ON po.person_id = person.id
  INNER JOIN menu ON po.menu_id = menu.id
WHERE
  person.gender = 'female' 
  AND menu.pizza_name = 'pepperoni pizza' 
INTERSECT 
SELECT
  person.name
FROM
  person
  INNER JOIN person_order po ON po.person_id = person.id
  INNER JOIN menu ON po.menu_id = menu.id
WHERE
  person.gender = 'female' 
  AND menu.pizza_name = 'cheese pizza'
ORDER BY 1