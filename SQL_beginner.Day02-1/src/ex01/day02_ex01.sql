SELECT 
	missing_date::DATE
FROM 
	(
		SELECT *
		FROM person_visits
		WHERE person_id = 1 OR person_id = 2
	) AS pv_1_2
RIGHT JOIN 
	generate_series
		(
			'2022-01-01', '2022-01-10', interval '1 day'
		) AS missing_date ON pv_1_2.visit_date=missing_date
WHERE pv_1_2 is NULL
ORDER by missing_date