/*
Student Name : Ndayisenga Kevin
Student ID   : 29397
Group        : C
Project      : RentGuard Rwanda
Course       : INSY 8311
Phase        : VI

Purpose:
Compound trigger to restrict and audit
INSERT, UPDATE and DELETE operations on TENANT.
*/

CREATE OR REPLACE TRIGGER CT_TENANT_RESTRICTION
FOR INSERT OR UPDATE OR DELETE ON TENANT
COMPOUND TRIGGER

    -- BEFORE EACH ROW:
    -- Block forbidden operations and record DENIED attempts.

    BEFORE EACH ROW IS
    BEGIN
        IF CHECK_FORBIDDEN_DATE(SYSDATE) = 'FORBIDDEN' THEN

            LOG_AUDIT_ATTEMPT(
                P_TABLE_NAME => 'TENANT',
                P_RECORD_ID => 0,
                P_ACTION => CASE
                    WHEN INSERTING THEN 'INSERT'
                    WHEN UPDATING THEN 'UPDATE'
                    WHEN DELETING THEN 'DELETE'
                END,
                P_RESULT => 'DENIED',
                P_ERROR_MESSAGE =>
                    'DML operations are forbidden on weekdays and public holidays.'
            );

            RAISE_APPLICATION_ERROR(
                -20061,
                'DML operations are forbidden on weekdays and public holidays.'
            );
        END IF;
    END BEFORE EACH ROW;

    -- AFTER EACH ROW:
    -- Record successful operations as ALLOWED.

    AFTER EACH ROW IS
    BEGIN
        LOG_AUDIT_ATTEMPT(
            P_TABLE_NAME => 'TENANT',
            P_RECORD_ID => 0,
            P_ACTION => CASE
                WHEN INSERTING THEN 'INSERT'
                WHEN UPDATING THEN 'UPDATE'
                WHEN DELETING THEN 'DELETE'
            END,
            P_RESULT => 'ALLOWED'
        );
    END AFTER EACH ROW;

END CT_TENANT_RESTRICTION;
/