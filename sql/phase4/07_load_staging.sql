/*
 Student: Ndayisenga Kevin | ID: 29397 | Group: C
 Project: RentGuard Rwanda - Rental Billing and Rent Arrears Tracker
 Phase IV
 NOTE: Draft reconstructed from the supplied logical data dictionary and CSV.
 Confirm physical column names, datatypes, existing constraint names, and tablespace
 against your Oracle schema before executing. These scripts are for documentation/
 reproducibility and are not proof that the commands were previously executed.
*/

-- Load the CSV using Oracle SQL Developer:
-- 1. Right-click RENTAL_DATA_STG > Import Data.
-- 2. Select House_Rent_Dataset.csv.
-- 3. Map CSV columns in this exact order:
--    Posted On, BHK, Rent, Size, Floor, Area Type, Area Locality, City,
--    Furnishing Status, Tenant Preferred, Bathroom, Point of Contact.
-- 4. Map to the corresponding *_RAW columns; do not map SOURCE_ROW_ID or LOAD_DATE.
-- 5. Finish import, then run these checks.
SELECT COUNT(*) AS STAGING_ROW_COUNT FROM RENTAL_DATA_STG;
SELECT * FROM RENTAL_DATA_STG FETCH FIRST 10 ROWS ONLY;
SELECT COUNT(*) AS MISSING_CITY
FROM RENTAL_DATA_STG WHERE TRIM(CITY_RAW) IS NULL;
SELECT COUNT(*) AS MISSING_RENT
FROM RENTAL_DATA_STG WHERE TRIM(RENT_RAW) IS NULL;
