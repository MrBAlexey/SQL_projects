SELECT
  first.name AS person_name1,
  second.name AS person_name2,
  first.address as common_address
FROM
  person first
  INNER JOIN person second on first.id > second.id
  	AND first.address = second.address
ORDER BY 1, 2, 3