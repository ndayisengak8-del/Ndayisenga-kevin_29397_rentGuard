-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development

-- ============================================================
-- FUNCTION 4: FN_GET_PROPERTY_OCCUPANCY
-- Calculates property occupancy percentage.
-- ============================================================

CREATE OR REPLACE FUNCTION FN_GET_PROPERTY_OCCUPANCY (
    P_PROPERTY_ID IN NUMBER
)
RETURN NUMBER
IS
    V_TOTAL_UNITS    NUMBER;
    V_OCCUPIED_UNITS NUMBER;
    V_OCCUPANCY_RATE NUMBER(7,2);
BEGIN

    SELECT COUNT(*)
    INTO V_TOTAL_UNITS
    FROM UNIT
    WHERE PROPERTY_ID = P_PROPERTY_ID;

    SELECT COUNT(*)
    INTO V_OCCUPIED_UNITS
    FROM UNIT U
    WHERE U.PROPERTY_ID = P_PROPERTY_ID
      AND EXISTS (
          SELECT 1
          FROM LEASE L
          WHERE L.UNIT_ID = U.UNIT_ID
            AND L.STATUS = 'ACTIVE'
            AND TRUNC(SYSDATE) BETWEEN
                TRUNC(L.START_DATE) AND TRUNC(L.END_DATE)
      );

    IF V_TOTAL_UNITS = 0 THEN
        RETURN 0;
    END IF;

    V_OCCUPANCY_RATE :=
        (V_OCCUPIED_UNITS / V_TOTAL_UNITS) * 100;

    RETURN ROUND(V_OCCUPANCY_RATE, 2);

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END FN_GET_PROPERTY_OCCUPANCY;
/