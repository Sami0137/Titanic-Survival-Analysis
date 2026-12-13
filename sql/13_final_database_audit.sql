
-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 13_final_database_audit.sql
-- PURPOSE: Final Database Verification
-- =====================================================


-- QUERY 1: Verify dataset record counts

SELECT
    'Training Dataset' AS dataset,
    COUNT(*) AS total_records
FROM public.train_passengers

UNION ALL

SELECT
    'Testing Dataset',
    COUNT(*)
FROM public.test_passengers;





-- QUERY 2: Verify passenger ID ranges

SELECT
    'Training' AS dataset,
    MIN(passenger_id) AS minimum_id,
    MAX(passenger_id) AS maximum_id,
    COUNT(DISTINCT passenger_id) AS unique_ids
FROM public.train_passengers

UNION ALL

SELECT
    'Testing',
    MIN(passenger_id),
    MAX(passenger_id),
    COUNT(DISTINCT passenger_id)
FROM public.test_passengers;






-- QUERY 3: Verify all analytical views

SELECT
    table_name AS view_name
FROM information_schema.views
WHERE table_schema = 'public'
ORDER BY table_name;






-- QUERY 4: Verify indexes on training table

SELECT
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
AND tablename = 'train_passengers'
ORDER BY indexname;






-- QUERY 5: Verify database tables

SELECT
    table_name
FROM information_schema.tables
WHERE table_schema = 'public'
AND table_type = 'BASE TABLE'
ORDER BY table_name;







-- QUERY 6: Check missing values in training data

SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (WHERE age IS NULL) AS missing_age,
    COUNT(*) FILTER (WHERE fare IS NULL) AS missing_fare,
    COUNT(*) FILTER (WHERE cabin IS NULL) AS missing_cabin,
    COUNT(*) FILTER (WHERE embarked IS NULL) AS missing_embarked
FROM public.train_passengers;
