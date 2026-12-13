
-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 03_exploratory_analysis.sql
-- PURPOSE: Exploratory Data Analysis using PostgreSQL
-- DATABASE: titanic_db
-- =====================================================


-- QUERY 1: Survival distribution

SELECT
    CASE
        WHEN survived = 1 THEN 'Survived'
        ELSE 'Did not survive'
    END AS survival_status,
    COUNT(*) AS passenger_count
FROM public.train_passengers
GROUP BY survived
ORDER BY survived DESC;




-- QUERY 2: Passenger distribution by gender

SELECT
    sex,
    COUNT(*) AS passenger_count
FROM public.train_passengers
GROUP BY sex
ORDER BY passenger_count DESC;


-- QUERY 3: Passenger distribution by ticket class

SELECT
    pclass,
    COUNT(*) AS passenger_count
FROM public.train_passengers
GROUP BY pclass
ORDER BY pclass;





-- QUERY 4: Survival rate by gender

SELECT
    sex,
    COUNT(*) AS total_passengers,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate_percentage
FROM public.train_passengers
GROUP BY sex
ORDER BY survival_rate_percentage DESC;




-- QUERY 5: Survival rate by passenger class

SELECT
    pclass,
    COUNT(*) AS total_passengers,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate_percentage
FROM public.train_passengers
GROUP BY pclass
ORDER BY pclass;