SELECT
  person.name
FROM
  person
  INNER JOIN person_order po ON po.person_id = person.id
  INNER JOIN menu ON po.menu_id = menu.id
WHERE
  gender = 'male'
  AND address IN ('Moscow', 'Samara')
  AND pizza_name IN ('pepperoni pizza', 'mushroom pizza')
ORDER BY
  1 DESC