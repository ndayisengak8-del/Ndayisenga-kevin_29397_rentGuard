/*
Student Name : Ndayisenga Kevin
Student ID   : 29397
Group        : C
Project      : RentGuard Rwanda
Course       : INSY 8311
Phase        : VI
Purpose      : View and verify audit log records
*/

-- Display the latest audit records.
SELECT LOG_ID,
       TABLE_NAME,
       RECORD_ID,
       ACTION,
       CHANGED_BY,
       CHANGED_AT,
       OPERATION_RESULT,
       ERROR_MESSAGE
FROM AUDIT_LOG
ORDER BY LOG_ID DESC;

-- Count allowed and denied operations.
SELECT OPERATION_RESULT,
       COUNT(*) AS TOTAL_ATTEMPTS
FROM AUDIT_LOG
GROUP BY OPERATION_RESULT
ORDER BY OPERATION_RESULT;

-- Display only denied operations.
SELECT LOG_ID,
       TABLE_NAME,
       RECORD_ID,
       ACTION,
       CHANGED_BY,
       CHANGED_AT,
       ERROR_MESSAGE
FROM AUDIT_LOG
WHERE OPERATION_RESULT = 'DENIED'
ORDER BY LOG_ID DESC;

-- Display only allowed operations.
SELECT LOG_ID,
       TABLE_NAME,
       RECORD_ID,
       ACTION,
       CHANGED_BY,
       CHANGED_AT
FROM AUDIT_LOG
WHERE OPERATION_RESULT = 'ALLOWED'
ORDER BY LOG_ID DESC;