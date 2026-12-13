/*
Student Name : Ndayisenga Kevin
Student ID   : 29397
Group        : C
Project      : RentGuard Rwanda
Course       : INSY 8311
Phase        : VI
Purpose      : Test DML allowed on weekends
*/

-- Check the current database date.
SELECT SYSDATE AS DATABASE_DATE,
       TO_CHAR(SYSDATE, 'DAY') AS DAY_NAME
FROM DUAL;

-- Run on a weekend that is not listed in HOLIDAYS.
UPDATE LANDLORD
SET FULL_NAME = FULL_NAME
WHERE LANDLORD_ID = 1;

-- Save the successful transaction.
COMMIT;

-- Check the audit record.
SELECT LOG_ID,
       TABLE_NAME,
       RECORD_ID,
       ACTION,
       CHANGED_BY,
       OPERATION_RESULT
FROM AUDIT_LOG
WHERE TABLE_NAME = 'LANDLORD'
ORDER BY LOG_ID DESC;