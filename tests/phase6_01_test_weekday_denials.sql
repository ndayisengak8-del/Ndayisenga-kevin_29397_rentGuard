/*
Student Name : Ndayisenga Kevin
Student ID   : 29397
Group        : C
Project      : RentGuard Rwanda
Course       : INSY 8311
Phase        : VI
Purpose      : Test DML denial on weekdays
*/

-- Check the current database date.
SELECT SYSDATE AS DATABASE_DATE,
       TO_CHAR(SYSDATE, 'DAY') AS DAY_NAME
FROM DUAL;

-- Test UPDATE on an existing landlord record.
-- Expected on Monday-Friday: ORA-20061.
-- Run this statement separately to observe the error.

UPDATE LANDLORD
SET FULL_NAME = FULL_NAME
WHERE LANDLORD_ID = 1;

-- Check whether the denied attempt was recorded.
SELECT LOG_ID,
       TABLE_NAME,
       RECORD_ID,
       ACTION,
       CHANGED_BY,
       OPERATION_RESULT,
       ERROR_MESSAGE
FROM AUDIT_LOG
WHERE TABLE_NAME = 'LANDLORD'
ORDER BY LOG_ID DESC;