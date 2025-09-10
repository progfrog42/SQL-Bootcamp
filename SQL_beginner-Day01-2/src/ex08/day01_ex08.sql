SELECT order_date,
       CONCAT (
            p.name, ' (age:', p.age, ')'
       ) as person_information
FROM person_order
NATURAL JOIN person p
ORDER BY order_date ASC, person_information ASC;
