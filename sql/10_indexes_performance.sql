-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 10_indexes_performance.sql
-- PURPOSE: Indexing and Query Performance
-- =====================================================


-- QUERY 1: Examine query performance BEFORE indexing

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    passenger_id,
    name,
    pclass,
    fare
FROM public.train_passengers
WHERE pclass = 1
ORDER BY fare DESC
LIMIT 10;





-- QUERY 2: Create a composite B-tree index

CREATE INDEX idx_train_pclass_fare
ON public.train_passengers (pclass, fare DESC);




-- QUERY 3: Update table statistics

ANALYZE public.train_passengers;






-- QUERY 4: Examine query performance AFTER indexing

EXPLAIN (ANALYZE, BUFFERS)
SELECT
    passenger_id,
    name,
    pclass,
    fare
FROM public.train_passengers
WHERE pclass = 1
ORDER BY fare DESC
LIMIT 10;






