SELECT
    name as pizzeria_name
FROM
    pizzeria
JOIN
    person_visits ON pizzeria.id = person_visits.pizzeria_id
JOIN
    person_order ON person_visits.person_id = person_order.person_id
JOIN
    menu ON person_order.menu_id = menu.id
WHERE
    person_order.person_id = (SELECT id FROM person WHERE name = 'Dmitriy')
    AND person_visits.visit_date = '2022-01-08'
    AND menu.price < 800;

