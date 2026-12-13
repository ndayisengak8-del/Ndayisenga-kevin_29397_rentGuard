-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Test every procedure with normal, boundary, and invalid inputs. Record expected and actual results.
-- TODO: Implement after verifying the actual Phase IV schema.

SELECT OBJECT_NAME, STATUS
FROM USER_OBJECTS
WHERE OBJECT_TYPE = 'PROCEDURE'
  AND OBJECT_NAME IN (
      'PR_CREATE_LEASE',
      'PR_GENERATE_INVOICE',
      'PR_RECORD_PAYMENT',
      'PR_PROCESS_ARREARS'
  )
ORDER BY OBJECT_NAME;