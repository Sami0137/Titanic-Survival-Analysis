-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 12_final_sql_analysis.sql
-- PURPOSE: Consolidated Business Insights
-- =====================================================


-- QUERY 1: Overall survival statistics

SELECT
    COUNT(*) AS total_passengers,

    SUM(survived) AS total_survivors,

    COUNT(*) - SUM(survived) AS total_non_survivors,

    ROUND(AVG(survived) * 100, 2) AS overall_survival_rate

FROM public.train_passengers;








-- QUERY 2: Survival by gender and passenger class

SELECT
    sex,
    pclass,

    COUNT(*) AS total_passengers,

    SUM(survived) AS total_survivors,

    ROUND(AVG(survived) * 100, 2) AS survival_rate

FROM public.train_passengers

GROUP BY sex, pclass

ORDER BY pclass, sex;













-- QUERY 3: Survival by age group and gender

SELECT
    CASE
        WHEN age < 18 THEN 'Child'
        WHEN age BETWEEN 18 AND 59 THEN 'Adult'
        WHEN age >= 60 THEN 'Senior'
    END AS age_group,

    sex,

    COUNT(*) AS total_passengers,

    SUM(survived) AS total_survivors,

    ROUND(AVG(survived) * 100, 2) AS survival_rate

FROM public.train_passengers

WHERE age IS NOT NULL

GROUP BY age_group, sex

ORDER BY age_group, sex;








-- QUERY 4: Passenger class and average fare analysis

SELECT
    pclass,

    COUNT(*) AS total_passengers,

    ROUND(AVG(fare), 2) AS average_fare,

    ROUND(MIN(fare), 2) AS minimum_fare,

    ROUND(MAX(fare), 2) AS maximum_fare,

    ROUND(AVG(survived) * 100, 2) AS survival_rate

FROM public.train_passengers

WHERE fare IS NOT NULL

GROUP BY pclass

ORDER BY average_fare DESC;










-- QUERY 5: Rank demographic groups by survival rate

WITH demographic_analysis AS (

    SELECT
        sex,
        pclass,

        COUNT(*) AS total_passengers,

        SUM(survived) AS total_survivors,

        ROUND(AVG(survived) * 100, 2) AS survival_rate

    FROM public.train_passengers

    GROUP BY sex, pclass

)

SELECT
    sex,
    pclass,
    total_passengers,
    total_survivors,
    survival_rate,

    DENSE_RANK() OVER (
        ORDER BY survival_rate DESC
    ) AS survival_rank

FROM demographic_analysis

ORDER BY survival_rank, pclass;