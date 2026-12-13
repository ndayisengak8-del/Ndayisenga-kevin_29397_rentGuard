/*
 Student: Ndayisenga Kevin | ID: 29397 | Group: C
 Project: RentGuard Rwanda - Rental Billing and Rent Arrears Tracker
 Phase IV
 NOTE: Draft reconstructed from the supplied logical data dictionary and CSV.
 Confirm physical column names, datatypes, existing constraint names, and tablespace
 against your Oracle schema before executing. These scripts are for documentation/
 reproducibility and are not proof that the commands were previously executed.
*/

-- IMPORTANT:
-- The logical dictionary says LANDLORD, LEASE, TENANT and billing records are
-- synthetic. Source CSV contains rental listings only, not tenant/payment records.
-- This load therefore focuses on lookup, property, unit and preference data.
-- Assign one fictional landlord per imported listing only if that is your approved
-- project data-generation rule. Do not invent tenant/lease/payment rows.

-- Load distinct lookup values (run only when target tables are empty or adapt to MERGE).
INSERT INTO CITY (CITY_NAME)
SELECT DISTINCT CITY_NAME FROM RENTAL_DATA_CLEAN
WHERE CITY_NAME IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM CITY c WHERE c.CITY_NAME=RENTAL_DATA_CLEAN.CITY_NAME);

INSERT INTO AREA_TYPE (AREA_TYPE_NAME)
SELECT DISTINCT AREA_TYPE_NAME FROM RENTAL_DATA_CLEAN
WHERE AREA_TYPE_NAME IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM AREA_TYPE a WHERE a.AREA_TYPE_NAME=RENTAL_DATA_CLEAN.AREA_TYPE_NAME);

INSERT INTO FURNISHING_STATUS (FURNISHING_NAME)
SELECT DISTINCT FURNISHING_NAME FROM RENTAL_DATA_CLEAN
WHERE FURNISHING_NAME IS NOT NULL
  AND NOT EXISTS (SELECT 1 FROM FURNISHING_STATUS f WHERE f.FURNISHING_NAME=RENTAL_DATA_CLEAN.FURNISHING_NAME);

INSERT INTO TENANT_PREFERENCE (PREFERENCE_NAME)
SELECT DISTINCT TRIM(REGEXP_SUBSTR(TENANT_PREFERRED,'[^/]+',1,LEVEL))
FROM RENTAL_DATA_CLEAN
CONNECT BY REGEXP_SUBSTR(TENANT_PREFERRED,'[^/]+',1,LEVEL) IS NOT NULL
   AND PRIOR SOURCE_ROW_ID=SOURCE_ROW_ID
   AND PRIOR SYS_GUID() IS NOT NULL
MINUS
SELECT PREFERENCE_NAME FROM TENANT_PREFERENCE;

-- Locality is unique within city.
INSERT INTO LOCALITY (LOCALITY_NAME, CITY_ID)
SELECT DISTINCT d.LOCALITY_NAME, c.CITY_ID
FROM RENTAL_DATA_CLEAN d JOIN CITY c ON c.CITY_NAME=d.CITY_NAME
WHERE d.LOCALITY_NAME IS NOT NULL
AND NOT EXISTS (SELECT 1 FROM LOCALITY l
 WHERE l.LOCALITY_NAME=d.LOCALITY_NAME AND l.CITY_ID=c.CITY_ID);

-- This section requires existing landlord records and a stable source-row mapping.
-- Use the mapping table created by your existing implementation if available.
-- No speculative PROPERTY/UNIT inserts are issued here because the logical model
-- does not specify the synthetic landlord assignment or source-to-key mapping.
