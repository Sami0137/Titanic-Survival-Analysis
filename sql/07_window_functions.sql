-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 07_window_functions.sql
-- PURPOSE: Advanced analysis
-- =====================================================




-- QUERY 1: Passenger fare ranking

SELECT
    passenger_id,
    name,
    pclass,
    fare,

    ROW_NUMBER() OVER (
        ORDER BY fare DESC, passenger_id
    ) AS row_number_rank,

    RANK() OVER (
        ORDER BY fare DESC
    ) AS fare_rank,

    DENSE_RANK() OVER (
        ORDER BY fare DESC
    ) AS dense_fare_rank

FROM public.train_passengers

WHERE fare IS NOT NULL

ORDER BY fare DESC, passenger_id

LIMIT 15;













-- QUERY 2: Highest fare ranks within each passenger class

WITH ranked_passengers AS (

    SELECT
        passenger_id,
        name,
        pclass,
        fare,

        DENSE_RANK() OVER (
            PARTITION BY pclass
            ORDER BY fare DESC
        ) AS fare_rank

    FROM public.train_passengers

    WHERE fare IS NOT NULL

)

SELECT
    passenger_id,
    name,
    pclass,
    fare,
    fare_rank

FROM ranked_passengers

WHERE fare_rank <= 3

ORDER BY pclass, fare_rank, passenger_id;















-- QUERY 3: Compare survival rates using LAG

WITH class_survival AS (

    SELECT
        pclass,

        COUNT(*) AS total_passengers,

        SUM(survived) AS total_survivors,

        ROUND(
            AVG(survived) * 100, 2
        ) AS survival_rate

    FROM public.train_passengers

    GROUP BY pclass

)

SELECT
    pclass,
    total_passengers,
    total_survivors,
    survival_rate,

    LAG(survival_rate) OVER (
        ORDER BY pclass
    ) AS previous_class_survival_rate,

    ROUND(
        survival_rate -
        LAG(survival_rate) OVER (ORDER BY pclass),
        2
    ) AS difference_from_previous_class

FROM class_survival

ORDER BY pclass;
