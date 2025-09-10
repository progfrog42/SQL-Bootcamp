SELECT p.name AS pizzeria_name
FROM pizzeria AS p
WHERE p.id IN (
    SELECT DISTINCT m.pizzeria_id
    FROM menu AS m
    JOIN person_order AS po ON po.menu_id = m.id
    JOIN person AS pe ON po.person_id = pe.id
    WHERE pe.gender = 'female'
)
AND p.id NOT IN (
    SELECT DISTINCT m.pizzeria_id
    FROM menu AS m
    JOIN person_order AS po ON po.menu_id = m.id
    JOIN person AS pe ON po.person_id = pe.id
    WHERE pe.gender = 'male'
)
ORDER BY pizzeria_name;
