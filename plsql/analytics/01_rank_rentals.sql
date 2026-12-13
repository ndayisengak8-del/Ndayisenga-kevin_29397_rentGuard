-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Business question: rank leases/properties/tenants using a meaningful business metric (RANK or DENSE_RANK).
-- TODO: Implement after verifying the actual Phase IV schema.

============================================================
QUERY 1: RANK LANDLORDS BY TOTAL RENTAL INCOME
ANALYTICAL FUNCTION: RANK()
============================================================
*/

SELECT
    l.LANDLORD_ID,
    l.FULL_NAME,
    SUM(p.AMOUNT) AS TOTAL_RENTAL_INCOME,
    RANK() OVER (
        ORDER BY SUM(p.AMOUNT) DESC
    ) AS INCOME_RANK
FROM LANDLORD l
JOIN PROPERTY pr
    ON l.LANDLORD_ID = pr.LANDLORD_ID
JOIN UNIT u
    ON pr.PROPERTY_ID = u.PROPERTY_ID
JOIN LEASE le
    ON u.UNIT_ID = le.UNIT_ID
JOIN RENT_INVOICE ri
    ON le.LEASE_ID = ri.LEASE_ID
JOIN PAYMENT p
    ON ri.INVOICE_ID = p.INVOICE_ID
GROUP BY
    l.LANDLORD_ID,
    l.FULL_NAME
ORDER BY
    INCOME_RANK;


/*