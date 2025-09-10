SELECT p.name AS name, COUNT(pv.person_id) AS count_of_visits
FROM person p
JOIN person_visits pv ON p.id = pv.person_id
GROUP BY p.id, p.name
ORDER BY count_of_visits DESC, p.name
