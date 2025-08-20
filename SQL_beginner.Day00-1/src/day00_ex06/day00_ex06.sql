SELECT
  (
    SELECT name
    FROM person p
    WHERE p.id = p_o.person_id
  ) AS name,
  (
    SELECT
      CASE
        WHEN p.name = 'Denis' THEN 'true'
        ELSE 'false'
      END AS check_name
    FROM person p
    WHERE p.id = p_o.person_id
  ) AS check_name
FROM person_order p_o
WHERE (menu_id = 13 OR menu_id = 14 OR menu_id = 18) AND order_date = '2022-01-07'