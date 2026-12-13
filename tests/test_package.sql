-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Test each public package routine and verify package compilation.
-- TODO: Implement after verifying the actual Phase IV schema.


-- ============================================================
-- RENTGUARD SYSTEM
-- PHASE V: PACKAGE TESTING
-- PACKAGE: RENT_PKG
-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Schema: KEVIN_ADMIN
-- ============================================================

SET SERVEROUTPUT ON;

-- ============================================================
-- TEST 1: VERIFY PACKAGE STATUS
-- ============================================================

SELECT
    OBJECT_NAME,
    OBJECT_TYPE,
    STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'RENT_PKG'
ORDER BY OBJECT_TYPE;


-- ============================================================
-- TEST 2: TEST PR_DISPLAY_UNPAID_INVOICES
-- Explicit cursor + BULK COLLECT
-- ============================================================

BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 2: DISPLAY UNPAID INVOICES');

    RENT_PKG.PR_DISPLAY_UNPAID_INVOICES;

    DBMS_OUTPUT.PUT_LINE(
        'Unpaid invoice display completed successfully.'
    );

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(
            'ERROR: ' || SQLERRM
        );
END;
/


-- ============================================================
-- TEST 3: TEST PR_SYNC_INVOICE_STATUS
-- BULK COLLECT + FORALL
-- ============================================================

BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 3: SYNCHRONIZE INVOICE STATUS');

    RENT_PKG.PR_SYNC_INVOICE_STATUS;

    DBMS_OUTPUT.PUT_LINE(
        'Invoice status synchronization completed.'
    );

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(
            'ERROR: ' || SQLERRM
        );
END;
/

COMMIT;


-- ============================================================
-- TEST 4: TEST PR_PROCESS_ARREARS
-- ============================================================

BEGIN
    DBMS_OUTPUT.PUT_LINE('TEST 4: PROCESS ARREARS');

    RENT_PKG.PR_PROCESS_ARREARS;

    DBMS_OUTPUT.PUT_LINE(
        'Arrears processing completed successfully.'
    );

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE(
            'ERROR: ' || SQLERRM
        );
END;
/


-- ============================================================
-- TEST 5: VERIFY INVOICE BALANCES
-- ============================================================

SELECT
    INVOICE_ID,
    LEASE_ID,
    AMOUNT_DUE,
    LATE_FEE,
    STATUS,
    FN_GET_INVOICE_BALANCE(INVOICE_ID)
        AS OUTSTANDING_BALANCE
FROM RENT_INVOICE
ORDER BY INVOICE_ID;


-- ============================================================
-- TEST 6: TEST TENANT BALANCE THROUGH FUNCTION
-- ============================================================

SELECT
    TENANT_ID,
    FULL_NAME,
    FN_GET_TENANT_BALANCE(TENANT_ID)
        AS OUTSTANDING_BALANCE
FROM TENANT;


-- ============================================================
-- TEST 7: TEST LANDLORD INCOME THROUGH FUNCTION
-- ============================================================

SELECT
    LANDLORD_ID,
    FULL_NAME,
    FN_GET_LANDLORD_INCOME(LANDLORD_ID)
        AS TOTAL_INCOME
FROM LANDLORD;


-- ============================================================
-- TEST 8: TEST PROPERTY OCCUPANCY THROUGH FUNCTION
-- ============================================================

SELECT
    PROPERTY_ID,
    FN_GET_PROPERTY_OCCUPANCY(PROPERTY_ID)
        AS OCCUPANCY_PERCENTAGE
FROM PROPERTY
FETCH FIRST 10 ROWS ONLY;


-- ============================================================
-- TEST 9: VERIFY FINAL INVOICE STATUSES
-- ============================================================

SELECT
    INVOICE_ID,
    STATUS
FROM RENT_INVOICE
ORDER BY INVOICE_ID;


-- ============================================================
-- TEST 10: FINAL PACKAGE VALIDATION
-- ============================================================

SELECT
    OBJECT_NAME,
    OBJECT_TYPE,
    STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'RENT_PKG'
AND STATUS = 'VALID'
ORDER BY OBJECT_TYPE;


-- ============================================================
-- END OF RENTGUARD PACKAGE TESTING
-- ============================================================
