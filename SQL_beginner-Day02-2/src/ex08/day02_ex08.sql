SELECT
    person.name as person_name
FROM person
JOIN
    person_order ON person.id = person_order.person_id
JOIN
    menu ON menu.id = person_order.menu_id
JOIN
    pizzeria ON menu.pizzeria_id = pizzeria.id
WHERE
    person.address IN ('Moscow', 'Samara')
    AND person.gender = 'male'
    AND menu.pizza_name IN ('peperoni pizza', 'mushroom pizza')
ORDER BY person.name DESC;
