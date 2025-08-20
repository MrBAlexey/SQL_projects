CREATE FUNCTION fnc_person_visits_and_eats_on_date(pperson varchar default 'Dmitriy', 
                                                    pprice numeric default 500, 
                                                    pdate date default '2022-01-08')
    RETURNS TABLE 
            (
                name VARCHAR
            )
    LANGUAGE PLPGSQL
AS
$$
BEGIN
RETURN QUERY
    SELECT 
        pizzeria.name AS pizzeria_name
    FROM
        menu
        JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
        JOIN person_visits pv ON menu.pizzeria_id = pv.pizzeria_id 
        JOIN person ON person.id = pv.person_id
    WHERE price < pprice 
        AND person.name = pperson 
        AND visit_date = pdate;
END;
$$;
        
-----------------------------------------------------------------------------------------------------

SELECT *
FROM fnc_person_visits_and_eats_on_date(pprice := 800);

SELECT *
FROM fnc_person_visits_and_eats_on_date(pperson := 'Anna', pprice := 1300, pdate := '2022-01-01');