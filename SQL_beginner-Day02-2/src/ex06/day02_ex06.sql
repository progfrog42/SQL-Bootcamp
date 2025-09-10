SELECT
    pizzeria.name AS pizzeria_name,
    menu.pizza_name
FROM
    person_order
JOIN
    menu ON person_order.menu_id = menu.id
JOIN
    pizzeria ON menu.pizzeria_id = pizzeria.id
JOIN
    person ON person_order.person_id = person.id
WHERE
    person.name IN ('Denis', 'Anna')
ORDER BY
    person.name,
    pizzeria.name,
    menu.pizza_name;
