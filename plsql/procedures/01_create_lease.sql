-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Create a rental agreement using the actual Phase IV lease/tenant/property tables.
-- TODO: Implement after verifying the actual Phase IV schema.


-- ============================================================
-- 1. PR_CREATE_LEASE
-- Purpose:
-- Create a lease after validating tenant, unit, dates and rent.
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_CREATE_LEASE (
    P_UNIT_ID          IN  NUMBER,
    P_TENANT_ID        IN  NUMBER,
    P_START_DATE       IN  DATE,
    P_END_DATE         IN  DATE,
    P_MONTHLY_RENT_RWF IN  NUMBER,
    P_LEASE_ID         OUT NUMBER
)
AS
    V_COUNT NUMBER;
BEGIN
    IF P_START_DATE IS NULL OR P_END_DATE IS NULL
       OR P_END_DATE <= P_START_DATE THEN
        RAISE_APPLICATION_ERROR(-20001,
            'Invalid lease dates.');
    END IF;

    IF P_MONTHLY_RENT_RWF IS NULL OR P_MONTHLY_RENT_RWF <= 0 THEN
        RAISE_APPLICATION_ERROR(-20002,
            'Monthly rent must be greater than zero.');
    END IF;

    SELECT COUNT(*)
    INTO V_COUNT
    FROM TENANT
    WHERE TENANT_ID = P_TENANT_ID;

    IF V_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20003,
            'Tenant does not exist.');
    END IF;

    SELECT COUNT(*)
    INTO V_COUNT
    FROM UNIT
    WHERE UNIT_ID = P_UNIT_ID;

    IF V_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20004,
            'Unit does not exist.');
    END IF;

    INSERT INTO LEASE (
        UNIT_ID,
        TENANT_ID,
        START_DATE,
        END_DATE,
        MONTHLY_RENT_RWF,
        STATUS
    )
    VALUES (
        P_UNIT_ID,
        P_TENANT_ID,
        P_START_DATE,
        P_END_DATE,
        P_MONTHLY_RENT_RWF,
        'ACTIVE'
    )
    RETURNING LEASE_ID INTO P_LEASE_ID;

    DBMS_OUTPUT.PUT_LINE(
        'Lease created successfully. Lease ID: ' || P_LEASE_ID
    );

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END PR_CREATE_LEASE;
/
