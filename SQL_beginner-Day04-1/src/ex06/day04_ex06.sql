CREATE MATERIALIZED VIEW mv_dmitriy_visits_and_eats AS
SELECT piz.name AS pizzeria_name
FROM person_visits AS pv
INNER JOIN pizzeria AS piz ON pv.pizzeria_id = piz.id
INNER JOIN menu AS m ON pv.pizzeria_id = m.pizzeria_id
WHERE pv.person_id = (
    SELECT id
    FROM person
    WHERE name = 'Dmitriy')
 AND pv.visit_date = '2022-01-08'
 AND m.price < 800;