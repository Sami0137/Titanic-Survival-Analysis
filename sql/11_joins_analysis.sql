-- =====================================================
-- PROJECT: Titanic Survival Analysis
-- FILE: 11_joins_analysis.sql
-- PURPOSE: SQL JOINs and practical analysis
-- =====================================================


-- QUERY 1: Join passenger records with class survival statistics

SELECT
    p.passenger_id,
    p.name,
    p.sex,
    p.pclass,
    p.survived,
    c.total_passengers AS class_passenger_count,
    c.survival_rate AS class_survival_rate

FROM public.train_passengers p

INNER JOIN public.vw_survival_by_class c
    ON p.pclass = c.pclass

ORDER BY p.passenger_id

LIMIT 15;







-- QUERY 2: Passenger counts by shared ticket

WITH ticket_groups AS (

    SELECT
        ticket,
        COUNT(*) AS passengers_on_ticket

    FROM public.train_passengers

    GROUP BY ticket

)

SELECT
    p.passenger_id,
    p.name,
    p.ticket,
    t.passengers_on_ticket

FROM public.train_passengers p

LEFT JOIN ticket_groups t
    ON p.ticket = t.ticket

ORDER BY
    t.passengers_on_ticket DESC,
    p.passenger_id

LIMIT 20;










-- QUERY 3: Identify passengers sharing the same ticket

SELECT
    p1.passenger_id AS passenger_1_id,
    p1.name AS passenger_1_name,

    p2.passenger_id AS passenger_2_id,
    p2.name AS passenger_2_name,

    p1.ticket

FROM public.train_passengers p1

INNER JOIN public.train_passengers p2
    ON p1.ticket = p2.ticket
    AND p1.passenger_id < p2.passenger_id

ORDER BY p1.ticket

LIMIT 20;





-- QUERY 4: Find training passengers whose tickets
-- do not appear in the testing dataset

SELECT
    tr.passenger_id,
    tr.name,
    tr.ticket,
    te.passenger_id AS matching_test_passenger_id

FROM public.train_passengers tr

LEFT JOIN public.test_passengers te
    ON tr.ticket = te.ticket

WHERE te.passenger_id IS NULL

ORDER BY tr.passenger_id

LIMIT 20;








-- QUERY 5: Count matching and unmatched ticket numbers

WITH ticket_comparison AS (

    SELECT
        tr.passenger_id,

        CASE
            WHEN EXISTS (
                SELECT 1
                FROM public.test_passengers te
                WHERE te.ticket = tr.ticket
            )
            THEN 'Found in test dataset'

            ELSE 'Not found in test dataset'

        END AS ticket_status

    FROM public.train_passengers tr

)

SELECT
    ticket_status,
    COUNT(*) AS passenger_count

FROM ticket_comparison

GROUP BY ticket_status

ORDER BY passenger_count DESC;