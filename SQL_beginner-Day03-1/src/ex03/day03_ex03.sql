SELECT
    p.name AS pizzeria_name
FROM
    pizzeria AS p
    JOIN person_visits AS pv ON p.id = pv.pizzeria_id
    JOIN person AS pe ON pv.person_id = pe.id
WHERE
    pe.gender = 'female'
GROUP BY
    p.name

UNION ALL

SELECT
    p.name AS pizzeria_name
FROM
    pizzeria AS p
WHERE
    p.id NOT IN (
        SELECT DISTINCT pizzeria_id
        FROM person_visits AS pv
        JOIN person AS pe ON pv.person_id = pe.id
        WHERE pe.gender = 'male'
    )

ORDER BY pizzeria_name;
