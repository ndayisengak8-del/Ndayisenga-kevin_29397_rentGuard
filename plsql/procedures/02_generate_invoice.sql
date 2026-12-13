-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Generate a rent invoice for an eligible lease and billing period.
-- TODO: Implement after verifying the actual Phase IV schema.

-- ============================================================
-- 2. PR_GENERATE_INVOICE
-- Purpose:
-- Generate a rent invoice for a lease and billing month.
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_GENERATE_INVOICE (
    P_LEASE_ID     IN  NUMBER,
    P_PERIOD_MONTH IN  DATE,
    P_DUE_DATE     IN  DATE,
    P_INVOICE_ID   OUT NUMBER
)
AS
    V_RENT       NUMBER;
    V_START_DATE DATE;
    V_END_DATE   DATE;
    V_STATUS     VARCHAR2(30);
BEGIN
    SELECT MONTHLY_RENT_RWF,
           START_DATE,
           END_DATE,
           STATUS
    INTO V_RENT,
         V_START_DATE,
         V_END_DATE,
         V_STATUS
    FROM LEASE
    WHERE LEASE_ID = P_LEASE_ID;

    IF V_STATUS <> 'ACTIVE' THEN
        RAISE_APPLICATION_ERROR(-20011,
            'Lease is not active.');
    END IF;

    IF P_PERIOD_MONTH IS NULL OR P_DUE_DATE IS NULL THEN
        RAISE_APPLICATION_ERROR(-20012,
            'Invoice period and due date are required.');
    END IF;

    IF TRUNC(P_PERIOD_MONTH, 'MM') <
       TRUNC(V_START_DATE, 'MM')
       OR TRUNC(P_PERIOD_MONTH, 'MM') >
       TRUNC(V_END_DATE, 'MM') THEN
        RAISE_APPLICATION_ERROR(-20013,
            'Invoice period is outside the lease term.');
    END IF;

    INSERT INTO RENT_INVOICE (
        LEASE_ID,
        RULE_ID,
        PERIOD_MONTH,
        DUE_DATE,
        AMOUNT_DUE,
        LATE_FEE,
        STATUS
    )
    VALUES (
        P_LEASE_ID,
        NULL,
        TRUNC(P_PERIOD_MONTH, 'MM'),
        P_DUE_DATE,
        V_RENT,
        0,
        'UNPAID'
    )
    RETURNING INVOICE_ID INTO P_INVOICE_ID;

    DBMS_OUTPUT.PUT_LINE(
        'Invoice generated successfully. Invoice ID: ' ||
        P_INVOICE_ID
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20014,
            'Lease does not exist.');

    WHEN DUP_VAL_ON_INDEX THEN
        RAISE_APPLICATION_ERROR(-20015,
            'An invoice already exists for this lease and month.');

    WHEN OTHERS THEN
        RAISE;
END PR_GENERATE_INVOICE;
/

