-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Business question: compare current and next billing/overdue rows where appropriate (LEAD or another justified window function).
-- TODO: Implement after verifying the actual Phase IV schema.

============================================================
QUERY 4: RANK PROPERTIES BY OCCUPANCY RATE
ANALYTICAL FUNCTION: RANK()
============================================================
*/

SELECT
    occupancy.PROPERTY_ID,
    occupancy.TOTAL_UNITS,
    occupancy.OCCUPIED_UNITS,
    occupancy.VACANT_UNITS,
    occupancy.OCCUPANCY_RATE,
    RANK() OVER (
        ORDER BY occupancy.OCCUPANCY_RATE DESC
    ) AS OCCUPANCY_RANK
FROM (
    SELECT
        pr.PROPERTY_ID,
        COUNT(DISTINCT u.UNIT_ID) AS TOTAL_UNITS,

        COUNT(DISTINCT CASE
            WHEN le.LEASE_ID IS NOT NULL
            THEN u.UNIT_ID
        END) AS OCCUPIED_UNITS,

        COUNT(DISTINCT u.UNIT_ID)
        - COUNT(DISTINCT CASE
            WHEN le.LEASE_ID IS NOT NULL
            THEN u.UNIT_ID
        END) AS VACANT_UNITS,

        ROUND(
            COUNT(DISTINCT CASE
                WHEN le.LEASE_ID IS NOT NULL
                THEN u.UNIT_ID
            END) * 100
            / NULLIF(COUNT(DISTINCT u.UNIT_ID), 0),
            2
        ) AS OCCUPANCY_RATE

    FROM PROPERTY pr
    JOIN UNIT u
        ON pr.PROPERTY_ID = u.PROPERTY_ID

    LEFT JOIN LEASE le
        ON u.UNIT_ID = le.UNIT_ID
        AND le.STATUS = 'ACTIVE'
        AND TRUNC(SYSDATE) BETWEEN
            TRUNC(le.START_DATE)
            AND TRUNC(
                NVL(le.END_DATE, DATE '9999-12-31')
            )

    GROUP BY
        pr.PROPERTY_ID
) occupancy
ORDER BY
    OCCUPANCY_RANK,
    occupancy.PROPERTY_ID;


/*