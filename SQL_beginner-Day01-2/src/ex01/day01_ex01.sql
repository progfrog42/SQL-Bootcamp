SELECT object_name
FROM (
    SELECT name AS object_name
    FROM person
    UNION ALL
    SELECT pizza_name AS object_name
    FROM menu
) AS combined_data
ORDER BY CASE
    WHEN object_name IN (SELECT name FROM person) THEN 1
    WHEN object_name IN (SELECT pizza_name FROM menu) THEN 2
    ELSE 3
END, object_name;
