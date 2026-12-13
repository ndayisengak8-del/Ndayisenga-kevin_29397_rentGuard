-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Calculate a late fee using the project's approved business rule.
-- TODO: Implement after verifying the actual Phase IV schema.

-- ============================================================
-- FUNCTION 2: FN_CALC_LATE_FEE
-- Calculates late fees using the active fee rule.
-- ============================================================

CREATE OR REPLACE FUNCTION FN_CALC_LATE_FEE (
    P_AMOUNT_DUE IN NUMBER,
    P_DUE_DATE   IN DATE
)
RETURN NUMBER
IS
    V_GRACE_DAYS  NUMBER;
    V_FEE_PERCENT NUMBER;
    V_LATE_FEE    NUMBER;
BEGIN

    SELECT GRACE_DAYS, FEE_PERCENT
    INTO V_GRACE_DAYS, V_FEE_PERCENT
    FROM LATE_FEE_RULE
    WHERE EFFECTIVE_FROM = (
        SELECT MAX(EFFECTIVE_FROM)
        FROM LATE_FEE_RULE
        WHERE EFFECTIVE_FROM <= SYSDATE
    );

    IF TRUNC(SYSDATE) >
       TRUNC(P_DUE_DATE) + V_GRACE_DAYS THEN

        V_LATE_FEE :=
            P_AMOUNT_DUE * V_FEE_PERCENT / 100;

    ELSE
        V_LATE_FEE := 0;
    END IF;

    RETURN ROUND(V_LATE_FEE, 2);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 0;
    WHEN OTHERS THEN
        RAISE;
END FN_CALC_LATE_FEE;
/
