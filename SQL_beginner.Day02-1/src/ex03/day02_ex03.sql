WITH interval_date AS
	(
		SELECT
			interval_date::date
		FROM 
			generate_series
				(
					'2022-01-01', '2022-01-10', interval '1 day'
				) AS interval_date
	)

SELECT interval_date AS missing_date
FROM 
	(
		SELECT *
		FROM person_visits
		WHERE 
			person_id = 1 
			OR person_id = 2
	) AS pv_1_2 
	RIGHT JOIN interval_date ON pv_1_2.visit_date = interval_date
WHERE pv_1_2 is NULL
ORDER by missing_date