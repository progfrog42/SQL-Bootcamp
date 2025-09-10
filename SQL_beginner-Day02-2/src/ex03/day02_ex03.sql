WITH all_dates AS (
    SELECT '2022-01-01'::date + n AS missed_date
    FROM generate_series(0, 9) n
),
visited_dates AS (
    SELECT DISTINCT visit_date
    FROM person_visits
    WHERE person_id IN (1, 2)
)
SELECT missed_date
FROM all_dates
LEFT JOIN visited_dates ON all_dates.missed_date = visited_dates.visit_date
WHERE visited_dates.visit_date IS NULL
ORDER BY missed_date;
