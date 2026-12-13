/*
Student Name : Ndayisenga Kevin
Student ID   : 29397
Group        : C
Project      : RentGuard Rwanda
Course       : INSY 8311
Phase        : VI

Purpose:
Simple triggers to restrict DML operations
and audit allowed and denied attempts.
*/

-- SIMPLE TRIGGER PATTERN
-- The existing database has separate restriction
-- and audit triggers for the eight tables listed above.

-- BEFORE EACH ROW:
-- 1. Check whether today's date is forbidden.
-- 2. If forbidden, record the attempt as DENIED.
-- 3. Raise an application error to stop the operation.

-- AFTER EACH ROW:
-- 1. Record the successful operation as ALLOWED.

-- Example restriction trigger for LANDLORD:

CREATE OR REPLACE TRIGGER TRG_LANDLORD_RESTRICT
BEFORE INSERT OR UPDATE OR DELETE ON LANDLORD
FOR EACH ROW
BEGIN
    IF CHECK_FORBIDDEN_DATE(SYSDATE) = 'FORBIDDEN' THEN

        LOG_AUDIT_ATTEMPT(
            P_TABLE_NAME => 'LANDLORD',
            P_RECORD_ID => NVL(:NEW.LANDLORD_ID, :OLD.LANDLORD_ID),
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
END;
/