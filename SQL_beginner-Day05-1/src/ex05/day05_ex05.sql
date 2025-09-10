CREATE INDEX idx_person_order_order_date ON person_order (person_id, menu_id, order_date)
WHERE order_date = '2022-01-01';

SET enable_seqscan = OFF;
SET max_parallel_workers_per_gather = 0;
EXPLAIN (ANALYZE, TIMING OFF)
SELECT person_id, menu_id, order_date
FROM person_order
WHERE person_id = 8 AND menu_id = 19 AND order_date = '2022-01-01';
