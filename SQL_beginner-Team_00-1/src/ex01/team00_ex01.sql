CREATE TABLE nodes (
    point1 CHAR(1),
    point2 CHAR(1),
    cost INT
);

INSERT INTO nodes (point1, point2, cost) VALUES
    ('a', 'b', 10),
    ('b', 'a', 10),
    ('a', 'c', 15),
    ('c', 'a', 15),
    ('c', 'b', 35),
    ('b', 'c', 35),
    ('c', 'd', 30),
    ('d', 'c', 30),
    ('b', 'd', 25),
    ('d', 'b', 25),
    ('a', 'd', 20),
    ('d', 'a', 20);

WITH RECURSIVE all_paths AS (
  SELECT point1, point2, cost, 1 AS level, point1 || '->' || point2 AS path
  FROM nodes
  WHERE point1 = 'a'

  UNION ALL

  SELECT p.point1, n.point2, n.cost + p.cost, p.level + 1, p.path || '->' || n.point2
  FROM all_paths p
  JOIN nodes n ON p.point2 = n.point1
  WHERE n.point2 = 'a' OR position(n.point2 IN p.path) = 0
)

SELECT path, cost AS total_cost
FROM all_paths
WHERE
    point2 = 'a'
    AND LENGTH(path) - LENGTH(REPLACE(path, 'a', '')) <= 2
    AND LENGTH(path) = 13
ORDER BY total_cost, path;