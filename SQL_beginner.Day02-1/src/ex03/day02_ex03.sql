WITH dates AS (
    SELECT generate_series('2022-01-01', '2022-01-10', interval '1 day')::DATE AS missing_date
), 
visits AS (
    SELECT visit_date
    FROM person_visits
    WHERE (person_id = 1 OR person_id = 2) 
        AND visit_date BETWEEN '2022-01-01' AND '2022-01-10'
)
SELECT dates.missing_date
FROM dates
LEFT JOIN visits ON dates.missing_date = visits.visit_date
WHERE visits.visit_date IS NULL
ORDER BY dates.missing_date;