
-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 08_views.sql
-- PURPOSE: Create reusable analytical SQL views
-- =====================================================


-- VIEW 1: Survival analysis by gender

CREATE OR REPLACE VIEW public.vw_survival_by_gender AS

SELECT
    sex,
    COUNT(*) AS total_passengers,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM public.train_passengers
GROUP BY sex;


-- VIEW 2: Survival analysis by passenger class

CREATE OR REPLACE VIEW public.vw_survival_by_class AS

SELECT
    pclass,
    COUNT(*) AS total_passengers,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM public.train_passengers
GROUP BY pclass;


-- VIEW 3: Survival analysis by embarkation port

CREATE OR REPLACE VIEW public.vw_survival_by_embarkation AS

SELECT
    COALESCE(embarked, 'Unknown') AS embarkation_port,
    COUNT(*) AS total_passengers,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM public.train_passengers
GROUP BY embarked;


-- VIEW 4: Survival analysis by family size

CREATE OR REPLACE VIEW public.vw_survival_by_family_size AS

SELECT
    (sibsp + parch + 1) AS family_size,
    COUNT(*) AS total_passengers,
    SUM(survived) AS total_survivors,
    ROUND(AVG(survived) * 100, 2) AS survival_rate
FROM public.train_passengers
GROUP BY (sibsp + parch + 1);
