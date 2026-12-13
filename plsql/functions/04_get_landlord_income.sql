-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development

-- ============================================================
-- FUNCTION 3: FN_GET_LANDLORD_INCOME
-- Calculates actual payments received by a landlord.
-- ============================================================

CREATE OR REPLACE FUNCTION FN_GET_LANDLORD_INCOME (
    P_LANDLORD_ID IN NUMBER
)
RETURN NUMBER
IS
    V_TOTAL_INCOME NUMBER(15,2);
BEGIN

    SELECT NVL(SUM(P.AMOUNT), 0)
    INTO V_TOTAL_INCOME
    FROM PAYMENT P
    JOIN RENT_INVOICE I
        ON P.INVOICE_ID = I.INVOICE_ID
    JOIN LEASE L
        ON I.LEASE_ID = L.LEASE_ID
    JOIN UNIT U
        ON L.UNIT_ID = U.UNIT_ID
    JOIN PROPERTY PR
        ON U.PROPERTY_ID = PR.PROPERTY_ID
    WHERE PR.LANDLORD_ID = P_LANDLORD_ID;

    RETURN V_TOTAL_INCOME;

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END FN_GET_LANDLORD_INCOME;
/
