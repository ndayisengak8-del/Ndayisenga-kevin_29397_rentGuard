-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Record a tenant payment and update/derive the invoice balance consistently.
-- TODO: Implement after verifying the actual Phase IV schema.

-- ============================================================
-- 3. PR_RECORD_PAYMENT
-- Purpose:
-- Record a payment against an existing invoice.
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_RECORD_PAYMENT (
    P_INVOICE_ID IN NUMBER,
    P_AMOUNT     IN NUMBER,
    P_METHOD     IN VARCHAR2
)
AS
    V_INVOICE_COUNT NUMBER;
    V_PAYMENT_ID    NUMBER;
BEGIN
    IF P_AMOUNT IS NULL OR P_AMOUNT <= 0 THEN
        RAISE_APPLICATION_ERROR(-20031,
            'Payment amount must be greater than zero.');
    END IF;

    IF P_METHOD IS NULL OR LENGTH(TRIM(P_METHOD)) = 0 THEN
        RAISE_APPLICATION_ERROR(-20032,
            'Payment method is required.');
    END IF;

    SELECT COUNT(*)
    INTO V_INVOICE_COUNT
    FROM RENT_INVOICE
    WHERE INVOICE_ID = P_INVOICE_ID;

    IF V_INVOICE_COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20033,
            'Invoice does not exist.');
    END IF;

    INSERT INTO PAYMENT (
        INVOICE_ID,
        PAID_ON,
        AMOUNT,
        METHOD
    )
    VALUES (
        P_INVOICE_ID,
        SYSDATE,
        P_AMOUNT,
        UPPER(TRIM(P_METHOD))
    )
    RETURNING PAYMENT_ID INTO V_PAYMENT_ID;

    DBMS_OUTPUT.PUT_LINE(
        'Payment recorded successfully. Payment ID: ' ||
        V_PAYMENT_ID
    );

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(-20034,
            'Invalid payment value.');

    WHEN OTHERS THEN
        RAISE;
END PR_RECORD_PAYMENT;
/
