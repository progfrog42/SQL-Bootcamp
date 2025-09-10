SELECT m.id AS Menu_Identifier
FROM menu AS m
LEFT JOIN person_order AS po ON m.id = po.menu_id
WHERE po.id IS NULL
ORDER BY m.id;
