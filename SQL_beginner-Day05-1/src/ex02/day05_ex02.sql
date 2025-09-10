CREATE INDEX idx_person_name ON person (UPPER(name));
SET enable_seqscan = OFF;
SET max_parallel_workers_per_gather = 0;
EXPLAIN (ANALYZE, TIMING OFF)
SELECT *
FROM person
WHERE UPPER(name) = 'JOHN';
