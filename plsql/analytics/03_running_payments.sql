-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Business question: show cumulative payments over time (SUM OVER).
-- TODO: Implement after verifying the actual Phase IV schema.

============================================================
QUERY 3: TENANT PAYMENT HISTORY AND CUMULATIVE PAYMENTS
ANALYTICAL FUNCTION: SUM() OVER(PARTITION BY)
============================================================
*/

SELECT
    t.TENANT_ID,
    t.FULL_NAME AS TENANT_NAME,
    p.PAYMENT_ID,
    p.INVOICE_ID,
    p.PAID_ON,
    p.AMOUNT AS PAYMENT_AMOUNT,
    SUM(p.AMOUNT) OVER (
        PARTITION BY t.TENANT_ID
        ORDER BY p.PAID_ON, p.PAYMENT_ID
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS CUMULATIVE_PAYMENTS
FROM TENANT t
JOIN LEASE le
    ON t.TENANT_ID = le.TENANT_ID
JOIN RENT_INVOICE ri
    ON le.LEASE_ID = ri.LEASE_ID
JOIN PAYMENT p
    ON ri.INVOICE_ID = p.INVOICE_ID
ORDER BY
    t.TENANT_ID,
    p.PAID_ON,
    p.PAYMENT_ID;


/*