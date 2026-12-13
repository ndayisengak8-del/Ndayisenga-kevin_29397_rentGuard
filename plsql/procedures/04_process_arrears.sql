-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Identify/process overdue invoices and applicable arrears rules.
-- TODO: Implement after verifying the actual Phase IV schema.

-- ============================================================
-- 4. PR_PROCESS_ARREARS
-- Purpose:
-- Find overdue unpaid invoices and create landlord alerts.
-- Avoid creating duplicate alerts for the same invoice.
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_PROCESS_ARREARS
AS
    V_ALERTS_CREATED NUMBER := 0;
BEGIN
    FOR R IN (
        SELECT
            I.INVOICE_ID,
            P.LANDLORD_ID,
            I.AMOUNT_DUE,
            I.LATE_FEE,
            I.DUE_DATE
        FROM RENT_INVOICE I
        JOIN LEASE L
            ON I.LEASE_ID = L.LEASE_ID
        JOIN UNIT U
            ON L.UNIT_ID = U.UNIT_ID
        JOIN PROPERTY P
            ON U.PROPERTY_ID = P.PROPERTY_ID
        WHERE I.STATUS <> 'PAID'
          AND I.DUE_DATE < TRUNC(SYSDATE)
          AND NOT EXISTS (
              SELECT 1
              FROM ARREARS_ALERT A
              WHERE A.INVOICE_ID = I.INVOICE_ID
          )
    )
    LOOP
        INSERT INTO ARREARS_ALERT (
            INVOICE_ID,
            LANDLORD_ID,
            CREATED_AT,
            MESSAGE,
            IS_READ
        )
        VALUES (
            R.INVOICE_ID,
            R.LANDLORD_ID,
            SYSTIMESTAMP,
            'Overdue invoice #' || R.INVOICE_ID ||
            '. Amount due: ' || R.AMOUNT_DUE ||
            ', late fee: ' || R.LATE_FEE ||
            ', due date: ' ||
            TO_CHAR(R.DUE_DATE, 'YYYY-MM-DD'),
            'N'
        );

        V_ALERTS_CREATED := V_ALERTS_CREATED + 1;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE(
        'Arrears processing completed. Alerts created: ' ||
        V_ALERTS_CREATED
    );

EXCEPTION
    WHEN OTHERS THEN
        RAISE;
END PR_PROCESS_ARREARS;
/
