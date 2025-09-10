SELECT
    v.generated_date AS missing_date
FROM
    v_generated_dates v
LEFT JOIN
    person_visits pv ON v.generated_date = pv.visit_date
WHERE
    pv.visit_date IS NULL
    AND v.generated_date BETWEEN '2022-01-01' AND '2022-01-31'
ORDER BY
    missing_date;
