-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase V: PL/SQL Development
-- Purpose: COMPLETE THIS DESCRIPTION BEFORE EXECUTION.
-- IMPORTANT: Confirm all table and column names against the Phase IV Oracle schema.
-- Purpose: Package body: implement public routines and at least one private helper.
-- TODO: Implement after verifying the actual Phase IV schema.


-- =====================================================
-- RENTGUARD PHASE V
-- PACKAGE BODY: RENT_PKG
-- Schema: KEVIN_ADMIN
-- =====================================================

CREATE OR REPLACE PACKAGE BODY RENT_PKG AS

    -- ================================================
    -- 1. CREATE LEASE
    -- ================================================

    PROCEDURE PR_CREATE_LEASE (
        P_UNIT_ID       IN NUMBER,
        P_TENANT_ID     IN NUMBER,
        P_START_DATE    IN DATE,
        P_END_DATE      IN DATE,
        P_MONTHLY_RENT  IN NUMBER,
        P_LEASE_ID      OUT NUMBER
    )
    IS
    BEGIN

        KEVIN_ADMIN.PR_CREATE_LEASE(
            P_UNIT_ID,
            P_TENANT_ID,
            P_START_DATE,
            P_END_DATE,
            P_MONTHLY_RENT,
            P_LEASE_ID
        );

    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END PR_CREATE_LEASE;


    -- ================================================
    -- 2. GENERATE INVOICE
    -- ================================================

    PROCEDURE PR_GENERATE_INVOICE (
        P_LEASE_ID       IN NUMBER,
        P_PERIOD_MONTH  IN DATE,
        P_DUE_DATE       IN DATE,
        P_INVOICE_ID     OUT NUMBER
    )
    IS
    BEGIN

        KEVIN_ADMIN.PR_GENERATE_INVOICE(
            P_LEASE_ID,
            P_PERIOD_MONTH,
            P_DUE_DATE,
            P_INVOICE_ID
        );

    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END PR_GENERATE_INVOICE;


    -- ================================================
    -- 3. RECORD PAYMENT
    -- ================================================

    PROCEDURE PR_RECORD_PAYMENT (
        P_INVOICE_ID IN NUMBER,
        P_AMOUNT     IN NUMBER,
        P_METHOD     IN VARCHAR2
    )
    IS
    BEGIN

        KEVIN_ADMIN.PR_RECORD_PAYMENT(
            P_INVOICE_ID,
            P_AMOUNT,
            P_METHOD
        );

    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END PR_RECORD_PAYMENT;


    -- ================================================
    -- 4. PROCESS ARREARS
    -- ================================================

    PROCEDURE PR_PROCESS_ARREARS
    IS
    BEGIN

        KEVIN_ADMIN.PR_PROCESS_ARREARS;

    EXCEPTION
        WHEN OTHERS THEN
            RAISE;
    END PR_PROCESS_ARREARS;


    -- ================================================
    -- 5. DISPLAY UNPAID INVOICES
    -- EXPLICIT CURSOR + BULK COLLECT
    -- ================================================

    PROCEDURE PR_DISPLAY_UNPAID_INVOICES
    IS

        CURSOR C_UNPAID_INVOICES IS
            SELECT
                I.INVOICE_ID,
                I.LEASE_ID,
                I.DUE_DATE,
                GREATEST(
                    I.AMOUNT_DUE
                    + I.LATE_FEE
                    - NVL(
                        (
                            SELECT SUM(P.AMOUNT)
                            FROM PAYMENT P
                            WHERE P.INVOICE_ID = I.INVOICE_ID
                        ), 0
                    ),
                    0
                ) AS OUTSTANDING_BALANCE
            FROM RENT_INVOICE I
            WHERE GREATEST(
                I.AMOUNT_DUE
                + I.LATE_FEE
                - NVL(
                    (
                        SELECT SUM(P.AMOUNT)
                        FROM PAYMENT P
                        WHERE P.INVOICE_ID = I.INVOICE_ID
                    ), 0
                ),
                0
            ) > 0;

        TYPE T_INVOICE_TAB IS TABLE OF
            C_UNPAID_INVOICES%ROWTYPE;

        V_INVOICES T_INVOICE_TAB;

    BEGIN

        OPEN C_UNPAID_INVOICES;

        LOOP

            FETCH C_UNPAID_INVOICES
            BULK COLLECT INTO V_INVOICES
            LIMIT 100;

            EXIT WHEN V_INVOICES.COUNT = 0;

            FOR I IN 1 .. V_INVOICES.COUNT LOOP

                DBMS_OUTPUT.PUT_LINE(
                    'Invoice ID: ' ||
                    V_INVOICES(I).INVOICE_ID ||
                    ' | Lease ID: ' ||
                    V_INVOICES(I).LEASE_ID ||
                    ' | Balance: ' ||
                    V_INVOICES(I).OUTSTANDING_BALANCE
                );

            END LOOP;

        END LOOP;

        CLOSE C_UNPAID_INVOICES;

    EXCEPTION
        WHEN OTHERS THEN

            IF C_UNPAID_INVOICES%ISOPEN THEN
                CLOSE C_UNPAID_INVOICES;
            END IF;

            RAISE;

    END PR_DISPLAY_UNPAID_INVOICES;


    -- ================================================
    -- 6. SYNCHRONIZE INVOICE STATUS
    -- BULK COLLECT + FORALL
    -- ================================================

    PROCEDURE PR_SYNC_INVOICE_STATUS
    IS

        CURSOR C_INVOICE_STATUS IS
            SELECT
                I.INVOICE_ID,
                CASE
                    WHEN GREATEST(
                        I.AMOUNT_DUE
                        + I.LATE_FEE
                        - NVL(SUM(P.AMOUNT), 0),
                        0
                    ) = 0
                    THEN 'PAID'
                    ELSE 'UNPAID'
                END AS EXPECTED_STATUS
            FROM RENT_INVOICE I
            LEFT JOIN PAYMENT P
                ON I.INVOICE_ID = P.INVOICE_ID
            GROUP BY
                I.INVOICE_ID,
                I.AMOUNT_DUE,
                I.LATE_FEE;

        TYPE T_STATUS_TAB IS TABLE OF
            C_INVOICE_STATUS%ROWTYPE;

        V_STATUSES T_STATUS_TAB;

    BEGIN

        OPEN C_INVOICE_STATUS;

        LOOP

            FETCH C_INVOICE_STATUS
            BULK COLLECT INTO V_STATUSES
            LIMIT 100;

            EXIT WHEN V_STATUSES.COUNT = 0;

            FORALL I IN 1 .. V_STATUSES.COUNT

                UPDATE RENT_INVOICE
                SET STATUS = V_STATUSES(I).EXPECTED_STATUS
                WHERE INVOICE_ID = V_STATUSES(I).INVOICE_ID
                AND STATUS <> V_STATUSES(I).EXPECTED_STATUS;

        END LOOP;

        CLOSE C_INVOICE_STATUS;

    EXCEPTION
        WHEN OTHERS THEN

            IF C_INVOICE_STATUS%ISOPEN THEN
                CLOSE C_INVOICE_STATUS;
            END IF;

            RAISE;

    END PR_SYNC_INVOICE_STATUS;

END RENT_PKG;
/
