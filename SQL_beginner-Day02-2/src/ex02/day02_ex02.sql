SELECT p.name AS person_name, pv.visit_date,
 CASE WHEN pv.person_id IS NULL THEN '-'
 ELSE pz.name
 END AS pizzeria_name
FROM person AS p
LEFT JOIN person_visits AS pv ON p.id = pv.person_id
LEFT JOIN pizzeria AS pz ON pv.pizzeria_id = pz.id
WHERE pv.visit_date >= '2022-01-01' AND pv.visit_date <= '2022-01-03'
ORDER BY person_name, visit_date, pizzeria_name;
