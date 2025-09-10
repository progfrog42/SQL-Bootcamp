SELECT missed_date
FROM (
    SELECT generate_series('2022-01-01','2022-01-10', interval '1 day') AS missed_date) 
    AS all_days
LEFT JOIN (
    SELECT visit_date
    FROM person_visits
    WHERE person_id = 1 OR person_id = 2) AS visits 
    ON visits.visit_date = all_days.missed_date
WHERE visits.visit_date IS 
