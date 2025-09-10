SELECT
    id AS person_id,
    name AS person_name,
    CASE
        WHEN age >= 0 AND age < 18 THEN '0-17'
        WHEN age >= 18 AND age < 30 THEN '18-29'
        WHEN age >= 30 AND age < 40 THEN '30-39'
        WHEN age >= 40 AND age < 50 THEN '40-49'
        ELSE '50+'
    END AS interval_info
FROM person;
