SELECT person.name,
    count(pv.visit_date) AS count_of_visits
FROM person
    JOIN person_visits pv ON pv.person_id = person.id 
GROUP BY person.name
ORDER BY count_of_visits DESC, person.name
LIMIT 4;