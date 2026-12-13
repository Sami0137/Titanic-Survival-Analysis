-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 09_view_validation.sql
-- PURPOSE: Validate analytical SQL views
-- =====================================================


-- TEST 1: Validate gender survival view

SELECT *
FROM public.vw_survival_by_gender;


-- TEST 2: Validate passenger class survival view

SELECT *
FROM public.vw_survival_by_class
ORDER BY pclass;


-- TEST 3: Validate embarkation survival view

SELECT *
FROM public.vw_survival_by_embarkation;


-- TEST 4: Validate family size survival view

SELECT *
FROM public.vw_survival_by_family_size
ORDER BY family_size;