SELECT person.name, 
    count(*) AS count_of_visits
FROM person_visits pv 
    JOIN person ON pv.person_id = person.id 
GROUP BY person.name
HAVING count(*) > 3 