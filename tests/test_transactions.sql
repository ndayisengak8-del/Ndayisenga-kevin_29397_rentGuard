-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Demonstrate COMMIT, ROLLBACK, SAVEPOINT, and that a failed operation leaves data unchanged.
-- TODO: Implement after verifying the actual Phase IV schema.


/*
============================================================
PROJECT: RENTGUARD
PHASE V: TRANSACTION MANAGEMENT
STUDENT: Ndayisenga Kevin
STUDENT ID: 29397
GROUP: C
SCHEMA: KEVIN_ADMIN
============================================================

TRANSACTION COMMANDS:
1. SAVEPOINT
2. ROLLBACK TO SAVEPOINT
3. ROLLBACK
4. COMMIT
============================================================
*/


/*
============================================================
TEST 1: VERIFY EXISTING INVOICE
============================================================
*/

SELECT
    INVOICE_ID,
    LEASE_ID,
    AMOUNT_DUE,
    STATUS
FROM RENT_INVOICE
WHERE INVOICE_ID = 2;


/*
============================================================
TEST 2: CREATE A SAVEPOINT
============================================================
*/

SAVEPOINT BEFORE_TEST_UPDATE;


/*
============================================================
TEST 3: PERFORM A TEMPORARY UPDATE
============================================================
*/

UPDATE RENT_INVOICE
SET STATUS = 'PAID'
WHERE INVOICE_ID = 2;


/*
============================================================
TEST 4: VERIFY TEMPORARY UPDATE
============================================================
*/

SELECT
    INVOICE_ID,
    STATUS
FROM RENT_INVOICE
WHERE INVOICE_ID = 2;


/*
============================================================
TEST 5: ROLLBACK TO SAVEPOINT
============================================================
*/

ROLLBACK TO BEFORE_TEST_UPDATE;


/*
============================================================
TEST 6: VERIFY ROLLBACK
============================================================
*/

SELECT
    INVOICE_ID,
    STATUS
FROM RENT_INVOICE
WHERE INVOICE_ID = 2;


/*
============================================================
TEST 7: COMMIT TRANSACTION
============================================================
*/

COMMIT;


/*
============================================================
TEST 8: FINAL VERIFICATION
============================================================
*/

SELECT
    INVOICE_ID,
    STATUS
FROM RENT_INVOICE
WHERE INVOICE_ID = 2;


/*
============================================================
TEST 9: FULL ROLLBACK DEMONSTRATION
============================================================
*/

SAVEPOINT BEFORE_SECOND_TEST;

UPDATE RENT_INVOICE
SET STATUS = 'PAID'
WHERE INVOICE_ID = 2;

ROLLBACK;

SELECT
    INVOICE_ID,
    STATUS
FROM RENT_INVOICE
WHERE INVOICE_ID = 2;


/*
============================================================
END OF TRANSACTION MANAGEMENT TEST
============================================================
*/
