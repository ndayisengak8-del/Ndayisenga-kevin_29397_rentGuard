/*
Student Name : Ndayisenga Kevin
Student ID   : 29397
Group        : C
Project      : RentGuard Rwanda
Course       : INSY 8311
Phase        : VI
Purpose      : Test public holiday restrictions
*/

-- Display the holidays stored in the database.
SELECT HOLIDAY_DATE,
       HOLIDAY_NAME
FROM HOLIDAYS
ORDER BY HOLIDAY_DATE;

-- Test the function against selected dates.
SELECT DATE '2027-01-01' AS TEST_DATE,
       CHECK_FORBIDDEN_DATE(DATE '2027-01-01') AS RESULT
FROM DUAL;

SELECT DATE '2027-01-02' AS TEST_DATE,
       CHECK_FORBIDDEN_DATE(DATE '2027-01-02') AS RESULT
FROM DUAL;

SELECT DATE '2027-01-03' AS TEST_DATE,
       CHECK_FORBIDDEN_DATE(DATE '2027-01-03') AS RESULT
FROM DUAL;

SELECT DATE '2027-01-04' AS TEST_DATE,
       CHECK_FORBIDDEN_DATE(DATE '2027-01-04') AS RESULT
FROM DUAL;