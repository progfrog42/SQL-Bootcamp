SELECT p.name AS pizzeria_name
FROM pizzeria AS p
JOIN person_visits AS pv ON p.id = pv.pizzeria_id
JOIN person AS pe ON pv.person_id = pe.id AND pe.name = 'Andrey'
LEFT JOIN person_order AS po ON pe.id = po.person_id
WHERE po.id IS NULL
ORDER BY pizzeria_name;
