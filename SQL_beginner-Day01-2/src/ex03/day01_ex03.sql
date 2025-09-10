SELECT DISTINCT po.order_date AS action_date, po.person_id
FROM person_order po
WHERE EXISTS (
    SELECT 1
    FROM person_visits pv
    WHERE pv.person_id = po.person_id
    AND pv.visit_date = po.order_date
)
ORDER BY action_date ASC, po.person_id DESC;
