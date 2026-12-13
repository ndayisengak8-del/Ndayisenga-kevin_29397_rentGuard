-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Business question: compare each payment with the previous payment (LAG).
-- TODO: Implement after verifying the actual Phase IV schema.

============================================================
QUERY 2: MONTHLY RENTAL INCOME AND RUNNING TOTAL
ANALYTICAL FUNCTION: SUM() OVER()
============================================================
*/

SELECT
    TO_CHAR(
        TRUNC(ri.PERIOD_MONTH, 'MM'),
        'YYYY-MM'
    ) AS RENTAL_MONTH,
    SUM(ri.AMOUNT_DUE) AS MONTHLY_INVOICED_RENT,
    SUM(SUM(ri.AMOUNT_DUE)) OVER (
        ORDER BY TRUNC(ri.PERIOD_MONTH, 'MM')
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS RUNNING_TOTAL
FROM RENT_INVOICE ri
GROUP BY
    TRUNC(ri.PERIOD_MONTH, 'MM')
ORDER BY
    TRUNC(ri.PERIOD_MONTH, 'MM');


/*