SELECT
  pizzeria.name
FROM
  person_visits pv
  INNER JOIN person ON pv.person_id = person.id
  INNER JOIN pizzeria ON pv.pizzeria_id = pizzeria.id
  INNER JOIN menu ON pv.pizzeria_id = menu.pizzeria_id
WHERE
  person.name = 'Dmitriy'
  AND visit_date = '2022-01-08'
  AND price < 800
ORDER BY 1