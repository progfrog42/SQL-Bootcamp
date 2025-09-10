SELECT order_date,
       CONCAT (
            p.name, ' (age:', p.age, ')'
       ) as person_information
FROM person_order
INNER JOIN person p ON p.id = person_order.person_id
ORDER BY order_date ASC, person_information ASC;
