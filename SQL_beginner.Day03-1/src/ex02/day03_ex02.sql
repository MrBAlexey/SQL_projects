SELECT
  pizza_name,
  price,
  pizzeria.name
FROM
  (
    SELECT
      id AS menu_id
    FROM
      menu
    EXCEPT
    SELECT
      menu_id
    FROM
      person_order
  ) AS table_1
  INNER JOIN menu ON table_1.menu_id = menu.id
  INNER JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
ORDER BY
  pizza_name,
  price