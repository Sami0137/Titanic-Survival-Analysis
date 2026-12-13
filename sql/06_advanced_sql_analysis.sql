-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 06_advanced_sql_analysis.sql
-- PURPOSE: Advanced analysis
-- =====================================================







-- QUERY 1: Family-size categories with at least 20 passengers

SELECT
    (sibsp + parch + 1) AS family_size,
    COUNT(*) AS passenger_count,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM public.train_passengers
GROUP BY (sibsp + parch + 1)
HAVING COUNT(*) >= 20
ORDER BY family_size;







-- QUERY 2: Passengers who paid above-average fares

SELECT
    passenger_id,
    name,
    pclass,
    fare
FROM public.train_passengers
WHERE fare > (
    SELECT AVG(fare)
    FROM public.train_passengers
)
ORDER BY fare DESC
LIMIT 10;












-- QUERY 3: Survival analysis by age group using CTE

WITH passenger_age_groups AS (

    SELECT
        passenger_id,
        survived,
        age,

        CASE
            WHEN age < 18 THEN 'Child'
            WHEN age BETWEEN 18 AND 59 THEN 'Adult'
            WHEN age >= 60 THEN 'Senior'
        END AS age_group

    FROM public.train_passengers
    WHERE age IS NOT NULL

)

SELECT
    age_group,
    COUNT(*) AS passenger_count,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate

FROM passenger_age_groups

GROUP BY age_group

ORDER BY
    CASE age_group
        WHEN 'Child' THEN 1
        WHEN 'Adult' THEN 2
        WHEN 'Senior' THEN 3
    END;