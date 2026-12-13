-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Return the outstanding balance for one invoice.
-- TODO: Implement after verifying the actual Phase IV schema.

-- ============================================================
-- FUNCTION 5: FN_GET_INVOICE_BALANCE
-- Calculates the remaining balance on an invoice.
-- ============================================================

CREATE OR REPLACE FUNCTION FN_GET_INVOICE_BALANCE (
    P_INVOICE_ID IN NUMBER
)
RETURN NUMBER
IS
    V_AMOUNT_DUE NUMBER(14,2);
    V_LATE_FEE   NUMBER(14,2);
    V_TOTAL_PAID NUMBER(14,2);
    V_BALANCE    NUMBER(15,2);
BEGIN

    SELECT
        I.AMOUNT_DUE,
        I.LATE_FEE,
        NVL(SUM(P.AMOUNT), 0)
    INTO
        V_AMOUNT_DUE,
        V_LATE_FEE,
        V_TOTAL_PAID
    FROM RENT_INVOICE I
    LEFT JOIN PAYMENT P
        ON I.INVOICE_ID = P.INVOICE_ID
    WHERE I.INVOICE_ID = P_INVOICE_ID
    GROUP BY I.AMOUNT_DUE, I.LATE_FEE;

    V_BALANCE := GREATEST(
        V_AMOUNT_DUE + V_LATE_FEE - V_TOTAL_PAID,
        0
    );

    RETURN ROUND(V_BALANCE, 2);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0;
    WHEN OTHERS THEN
        RAISE;
END FN_GET_INVOICE_BALANCE;
/

-- ============================================================
-- FINAL VERIFICATION: ALL FIVE FUNCTIONS
-- ============================================================

SELECT
    OBJECT_NAME,
    OBJECT_TYPE,
    STATUS
FROM USER_OBJECTS
WHERE OBJECT_TYPE = 'FUNCTION'
AND OBJECT_NAME IN (
    'FN_GET_TENANT_BALANCE',
    'FN_CALC_LATE_FEE',
    'FN_GET_LANDLORD_INCOME',
    'FN_GET_PROPERTY_OCCUPANCY',
    'FN_GET_INVOICE_BALANCE'
)
ORDER BY OBJECT_NAME;