SELECT DISTINCT
    m1.pizza_name AS pizza_name,
    m1.pizzeria_name AS pizzeria_name_1,
    m2.pizzeria_name AS pizzeria_name_2,
    m1.price AS price
FROM
    (
        SELECT
            m.pizza_name,
            p.name AS pizzeria_name,
            m.price
        FROM
            menu AS m
            JOIN pizzeria AS p ON m.pizzeria_id = p.id
    ) AS m1
JOIN
    (
        SELECT
            m.pizza_name,
            p.name AS pizzeria_name,
            m.price
        FROM
            menu AS m
            JOIN pizzeria AS p ON m.pizzeria_id = p.id
    ) AS m2
ON
    m1.pizza_name = m2.pizza_name
    AND m1.price = m2.price
    AND m1.pizzeria_name < m2.pizzeria_name
ORDER BY
    pizza_name;
