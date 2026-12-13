/*
 Student: Ndayisenga Kevin | ID: 29397 | Group: C
 Project: RentGuard Rwanda - Rental Billing and Rent Arrears Tracker
 Phase IV
 NOTE: Draft reconstructed from the supplied logical data dictionary and CSV.
 Confirm physical column names, datatypes, existing constraint names, and tablespace
 against your Oracle schema before executing. These scripts are for documentation/
 reproducibility and are not proof that the commands were previously executed.
*/

-- Build a cleaned working table. Numeric conversion uses VALIDATE_CONVERSION
-- so malformed values become NULL rather than terminating the entire load.
-- Exchange factor 12.9388 RWF per INR is recorded in the supplied Phase IV report;
-- confirm the rate/date used by your project before final submission.
CREATE TABLE RENTAL_DATA_CLEAN AS
SELECT
  SOURCE_ROW_ID,
  CASE WHEN VALIDATE_CONVERSION(TRIM(POSTED_ON_RAW) AS DATE, 'YYYY-MM-DD')=1
       THEN TO_DATE(TRIM(POSTED_ON_RAW),'YYYY-MM-DD') END AS POSTED_ON,
  CASE WHEN VALIDATE_CONVERSION(TRIM(BHK_RAW) AS NUMBER)=1
       THEN TO_NUMBER(TRIM(BHK_RAW)) END AS BHK,
  CASE WHEN VALIDATE_CONVERSION(TRIM(RENT_RAW) AS NUMBER)=1
       THEN ROUND(TO_NUMBER(TRIM(RENT_RAW))*12.9388,2) END AS MONTHLY_RENT_RWF,
  CASE WHEN VALIDATE_CONVERSION(TRIM(SIZE_RAW) AS NUMBER)=1
       THEN TO_NUMBER(TRIM(SIZE_RAW)) END AS SIZE_SQFT,
  TRIM(FLOOR_RAW) AS FLOOR_DESCRIPTION,
  TRIM(AREA_TYPE_RAW) AS AREA_TYPE_NAME,
  TRIM(AREA_LOCALITY_RAW) AS LOCALITY_NAME,
  TRIM(CITY_RAW) AS CITY_NAME,
  TRIM(FURNISHING_STATUS_RAW) AS FURNISHING_NAME,
  TRIM(TENANT_PREFERRED_RAW) AS TENANT_PREFERRED,
  CASE WHEN VALIDATE_CONVERSION(TRIM(BATHROOM_RAW) AS NUMBER)=1
       THEN TO_NUMBER(TRIM(BATHROOM_RAW)) END AS BATHROOMS,
  TRIM(POINT_OF_CONTACT_RAW) AS POINT_OF_CONTACT
FROM RENTAL_DATA_STG;

-- Review invalid/missing values before inserting into normalized tables.
SELECT COUNT(*) AS CLEAN_ROWS FROM RENTAL_DATA_CLEAN;
SELECT COUNT(*) AS INVALID_NUMERIC_ROWS
FROM RENTAL_DATA_CLEAN
WHERE BHK IS NULL OR MONTHLY_RENT_RWF IS NULL
   OR SIZE_SQFT IS NULL OR BATHROOMS IS NULL;
SELECT CITY_NAME, COUNT(*) AS ROWS_PER_CITY
FROM RENTAL_DATA_CLEAN GROUP BY CITY_NAME ORDER BY ROWS_PER_CITY DESC;
