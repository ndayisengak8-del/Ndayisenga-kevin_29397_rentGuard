-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Package specification: expose related public RentGuard procedures/functions.
-- TODO: Implement after verifying the actual Phase IV schema.


-- =====================================================
-- RENTGUARD PHASE V
-- PACKAGE SPECIFICATION: RENT_PKG
-- Schema: KEVIN_ADMIN
-- =====================================================

CREATE OR REPLACE PACKAGE RENT_PKG AS

    -- Create a new lease
    PROCEDURE PR_CREATE_LEASE (
        P_UNIT_ID       IN NUMBER,
        P_TENANT_ID     IN NUMBER,
        P_START_DATE    IN DATE,
        P_END_DATE      IN DATE,
        P_MONTHLY_RENT  IN NUMBER,
        P_LEASE_ID      OUT NUMBER
    );

    -- Generate rent invoice
    PROCEDURE PR_GENERATE_INVOICE (
        P_LEASE_ID       IN NUMBER,
        P_PERIOD_MONTH  IN DATE,
        P_DUE_DATE       IN DATE,
        P_INVOICE_ID     OUT NUMBER
    );

    -- Record tenant payment
    PROCEDURE PR_RECORD_PAYMENT (
        P_INVOICE_ID IN NUMBER,
        P_AMOUNT     IN NUMBER,
        P_METHOD     IN VARCHAR2
    );

    -- Process arrears
    PROCEDURE PR_PROCESS_ARREARS;

    -- Display unpaid invoices using bulk collection
    PROCEDURE PR_DISPLAY_UNPAID_INVOICES;

    -- Synchronize invoice payment statuses using FORALL
    PROCEDURE PR_SYNC_INVOICE_STATUS;

END RENT_PKG;
/
