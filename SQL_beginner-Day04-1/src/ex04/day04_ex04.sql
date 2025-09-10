CREATE VIEW v_symmetric_union AS
SELECT (
    SELECT person_id
    FROM person_visits
    WHERE person_visits.visit_date = '2022-01-02'

    UNION

    SELECT person_id
    FROM person_visits
    WHERE person_visits.visit_date = '2022-01-06'
) AS person_id

UNION ALL

SELECT (
    SELECT person_id
    FROM person_visits
    WHERE person_visits.visit_date = '2022-01-06'

    UNION

    SELECT person_id
    FROM person_visits
    WHERE person_visits.visit_date = '2022-01-02'
) AS person_id
ORDER BY person_id;
