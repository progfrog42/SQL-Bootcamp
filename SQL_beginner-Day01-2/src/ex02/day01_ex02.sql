SELECT pizza_name
FROM menu AS m
WHERE NOT EXISTS (
    SELECT 1
    FROM menu AS sub
    WHERE sub.pizza_name = m.pizza_name AND sub.menu_id < m.menu_id
)
ORDER BY pizza_name DESC;
