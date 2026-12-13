
-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 02_data_validation.sql
-- PURPOSE: Validate imported Titanic datasets
-- DATABASE: titanic_db
-- =====================================================


-- 1. Check total training and testing records

SELECT COUNT(*) AS total_training_records
FROM public.train_passengers;


SELECT COUNT(*) AS total_testing_records
FROM public.test_passengers;


-- 2. Check unique passenger IDs in training data

SELECT COUNT(DISTINCT passenger_id) AS unique_training_ids
FROM public.train_passengers;


-- 3. Check unique passenger IDs in testing data

SELECT COUNT(DISTINCT passenger_id) AS unique_testing_ids
FROM public.test_passengers;


-- 4. Check minimum and maximum passenger IDs

SELECT
    MIN(passenger_id) AS minimum_id,
    MAX(passenger_id) AS maximum_id
FROM public.train_passengers;


SELECT
    MIN(passenger_id) AS minimum_id,
    MAX(passenger_id) AS maximum_id
FROM public.test_passengers;
