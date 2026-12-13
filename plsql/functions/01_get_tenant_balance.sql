-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Return the outstanding balance for a tenant.
-- TODO: Implement after verifying the actual Phase IV schema.


-- ============================================================
-- FUNCTION 1: FN_GET_TENANT_BALANCE
-- Calculates the outstanding balance for a tenant.
-- ============================================================

CREATE OR REPLACE FUNCTION FN_GET_TENANT_BALANCE (
    P_TENANT_ID IN NUMBER
)
RETURN NUMBER
IS
    V_BALANCE NUMBER(15,2);
BEGIN

    SELECT NVL(
        SUM(
            GREATEST(
                I.AMOUNT_DUE
                + NVL(I.LATE_FEE, 0)
                - NVL(
                    (
                        SELECT SUM(P.AMOUNT)
                        FROM PAYMENT P
                        WHERE P.INVOICE_ID = I.INVOICE_ID
                    ), 0
                ),
                0
            )
        ), 0
    )
    INTO V_BALANCE
    FROM RENT_INVOICE I
    JOIN LEASE L
        ON I.LEASE_ID = L.LEASE_ID
    WHERE L.TENANT_ID = P_TENANT_ID;

    RETURN V_BALANCE;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END FN_GET_TENANT_BALANCE;
/
