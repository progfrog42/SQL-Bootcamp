SELECT p.name AS name, counts.count AS count, counts.action_type AS action_type
FROM (
    SELECT 'order' AS action_type, m.pizzeria_id AS pizzeria_id, COUNT(*) AS count
    FROM person_order po
    JOIN menu m ON m.id = po.menu_id
    GROUP BY m.pizzeria_id

    UNION ALL

    SELECT 'visit' AS action_type, pv.pizzeria_id AS pizzeria_id, COUNT(*) AS count
    FROM person_visits pv
    GROUP BY pv.pizzeria_id
) counts
JOIN pizzeria p ON counts.pizzeria_id = p.id
ORDER BY counts.action_type ASC, counts.count DESC
