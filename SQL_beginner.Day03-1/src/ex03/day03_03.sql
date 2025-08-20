(
    SELECT pizzeria.name as pizzeria_name FROM pizzeria
        INNER JOIN person_visits pv ON pv.pizzeria_id = pizzeria.id
        INNER JOIN person ON person.id = pv.person_id
    WHERE person.gender = 'female'
except all
    SELECT pizzeria.name as pizzeria_name FROM pizzeria
        INNER JOIN person_visits pv ON pv.pizzeria_id = pizzeria.id
        INNER JOIN person ON person.id = pv.person_id
    WHERE person.gender = 'male'
)
union all
(
    SELECT pizzeria.name as pizzeria_name FROM pizzeria
        INNER JOIN person_visits pv ON pv.pizzeria_id = pizzeria.id
        INNER JOIN person ON person.id = pv.person_id
    WHERE person.gender = 'male'
except all
    SELECT pizzeria.name as pizzeria_name FROM pizzeria
        INNER JOIN person_visits pv ON pv.pizzeria_id = pizzeria.id
        INNER JOIN person ON person.id = pv.person_id
    WHERE person.gender = 'female'
)
ORDER BY 1