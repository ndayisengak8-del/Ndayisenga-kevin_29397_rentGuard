```sql
/*
Student Name : Ndayisenga Kevin
Student ID   : 29397
Group        : C
Project      : RentGuard Rwanda
Course       : INSY 8311
Purpose      : Demonstrate SQL injection protection checks
*/

-- 1. Test a SQL-like input as ordinary text
SELECT
    'Kevin'' OR ''1''=''1' AS TEST_INPUT
FROM DUAL;

-- Expected result:
-- Kevin' OR '1'='1

-- 2. Search stored PL/SQL source for dynamic SQL
SELECT
    NAME,
    TYPE,
    LINE,
    TEXT
FROM USER_SOURCE
WHERE UPPER(TEXT) LIKE '%EXECUTE IMMEDIATE%'
   OR UPPER(TEXT) LIKE '%DBMS_SQL%'
ORDER BY NAME, TYPE, LINE;

-- 3. Check important RentGuard procedures and package source
SELECT
    NAME,
    TYPE,
    COUNT(*) AS SOURCE_LINES
FROM USER_SOURCE
WHERE NAME IN (
    'PR_RECORD_PAYMENT',
    'PR_CREATE_LEASE',
    'PR_GENERATE_INVOICE',
    'PR_PROCESS_ARREARS',
    'RENT_PKG'
)
GROUP BY NAME, TYPE
ORDER BY NAME, TYPE;

-- 4. Display source code for the selected procedures and package
SELECT
    NAME,
    TYPE,
    LINE,
    TEXT
FROM USER_SOURCE
WHERE NAME IN (
    'PR_RECORD_PAYMENT',
    'PR_CREATE_LEASE',
    'PR_GENERATE_INVOICE',
    'PR_PROCESS_ARREARS',
    'RENT_PKG'
)
ORDER BY NAME, TYPE, LINE;
```