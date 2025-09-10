SELECT
    m.pizza_name AS pizze_name,
    m.price AS price,
    p.name AS pizzeria_name
FROM menu AS m
LEFT JOIN person_order AS po ON m.id = po.menu_id
JOIN pizzeria AS p ON p.id = m.pizzeria_id
WHERE
    po.id IS NULL
ORDER BY m.id;
