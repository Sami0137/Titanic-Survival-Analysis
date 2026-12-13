-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 05_demographic_analysis.sql
-- PURPOSE: Passenger demographics and family analysis
-- =====================================================



-- QUERY 1: Passenger age statistics

SELECT
    COUNT(*) AS total_passengers,
    COUNT(age) AS passengers_with_age,
    COUNT(*) FILTER (WHERE age IS NULL) AS missing_age,
    ROUND(AVG(age), 2) AS average_age,
    MIN(age) AS youngest_passenger,
    MAX(age) AS oldest_passenger
FROM public.train_passengers;




-- QUERY 2: Family size and survival analysis

SELECT
    (sibsp + parch + 1) AS family_size,
    COUNT(*) AS passenger_count,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM public.train_passengers
GROUP BY (sibsp + parch + 1)
ORDER BY family_size;




-- QUERY 3: Survival by embarkation port

SELECT
    COALESCE(embarked, 'Unknown') AS embarkation_port,
    COUNT(*) AS passenger_count,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM public.train_passengers
GROUP BY embarked
ORDER BY passenger_count DESC;