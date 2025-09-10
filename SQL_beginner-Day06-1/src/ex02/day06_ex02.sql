SELECT
    p.name AS name,
    m.pizza_name AS pizze_name,
    m.price AS price,
    CASE
        WHEN pd.discount IS NOT NULL THEN price - price * (pd.discount / 100)
        ELSE 0
    END AS discount_price,
    pz.name AS pizzeria_name
FROM person p
JOIN person_order po ON p.id = po.person_id
JOIN menu m ON po.menu_id = m.id
LEFT JOIN person_discounts pd ON p.id = pd.person_id AND m.pizzeria_id = pd.pizzeria_id
JOIN pizzeria pz ON m.pizzeria_id = pz.id
ORDER BY p.name, m.pizza_name;
