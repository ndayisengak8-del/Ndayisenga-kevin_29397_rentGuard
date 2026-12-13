-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Test every function with normal, boundary, NULL/not-found, and invalid inputs as applicable.
-- TODO: Implement after verifying the actual Phase IV schema.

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