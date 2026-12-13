-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 04_missing_value_analysis.sql
-- PURPOSE: Missing Value Analysis
-- =====================================================


-- Query 1 : Count missing values

SELECT
    COUNT(*) AS total_passengers,

    COUNT(*) FILTER (WHERE age IS NULL)
        AS missing_age,

    COUNT(*) FILTER (WHERE fare IS NULL)
        AS missing_fare,

    COUNT(*) FILTER (WHERE cabin IS NULL)
        AS missing_cabin,

    COUNT(*) FILTER (WHERE embarked IS NULL)
        AS missing_embarked

FROM public.train_passengers;











-- Query 2 : Calculate missing value percentages

SELECT
    'Age' AS column_name,
    COUNT(*) FILTER (WHERE age IS NULL) AS missing_count,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE age IS NULL) / COUNT(*),
        2
    ) AS missing_percentage
FROM public.train_passengers

UNION ALL

SELECT
    'Fare',
    COUNT(*) FILTER (WHERE fare IS NULL),
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE fare IS NULL) / COUNT(*),
        2
    )
FROM public.train_passengers

UNION ALL

SELECT
    'Cabin',
    COUNT(*) FILTER (WHERE cabin IS NULL),
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE cabin IS NULL) / COUNT(*),
        2
    )
FROM public.train_passengers

UNION ALL

SELECT
    'Embarked',
    COUNT(*) FILTER (WHERE embarked IS NULL),
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE embarked IS NULL) / COUNT(*),
        2
    )
FROM public.train_passengers;













-- Query 3 — Inspect passengers with missing ages

SELECT
    passenger_id,
    name,
    sex,
    pclass,
    age
FROM public.train_passengers
WHERE age IS NULL
LIMIT 10;