
# RENTGUARD RWANDA
## Phase IV: Tables, Data Loading and Validation

**Project:** RentGuard Rwanda — Rental Billing and Rent Arrears Tracker  
**Student:** Ndayisenga Kevin  
**Student ID:** 29397  
**Group:** C

---

## 1. Introduction

This report presents the Phase IV implementation and validation work for the RentGuard Rwanda database project. It covers database table creation, constraints, referential actions, indexes, views, data staging, data cleaning, final data loading, and database validation.

The report follows the ten tasks outlined in the Phase IV assignment. It describes the work completed so far and identifies the remaining activities and evidence required before final submission.

## 2. Task Progress Summary

**Tasks 1–2: Database Design and Documentation**

Database design and table documentation have been prepared.

Remaining work:
- Confirm that the final ERD matches the implemented Oracle tables.
- Ensure that the data dictionary documents every database column.

**Task 3: Tables and Constraints**

The project reports the creation of 17 database tables and 126 constraints.

Remaining work:
- Verify the actual table and constraint counts.
- Confirm that all constraints are ENABLED and VALIDATED.

**Task 4: Referential Actions**

Foreign-key delete rules have been implemented and inspected.

Remaining work:
- Demonstrate CASCADE, SET NULL, and NO ACTION behavior using safe test records.
- Include evidence showing the results of the demonstrations.

**Task 5: Indexes**

The project reports 43 indexes in the `RENTGUARD_IDX` tablespace.

Remaining work:
- Verify the index names and indexed columns.
- Confirm the tablespace placement.
- Include the required execution-plan comparisons.

**Task 6: Views**

The reporting view `VW_PROPERTY_RENTAL_REPORT` has been created successfully and queried.

Remaining work:
- Complete and test the summary view using `GROUP BY`.
- Complete and test the protected view using `WITH READ ONLY` or `WITH CHECK OPTION`.
- Include query results for all three views.

**Task 7: Data Staging and Import**

The raw rental dataset has been staged and imported.

Remaining work:
- Document the import procedure.
- Include the staging-table count and sample records as evidence.

**Task 8: Data Cleaning**

Data-cleaning operations have been performed on the rental dataset.

Remaining work:
- Document the cleaning operations.
- Record the number of rows affected by each cleaning operation.

**Task 9: Final Table Loading**

Final data has been loaded into the main property and unit-related tables.

Remaining work:
- Document the parent-before-child loading order.
- Include final table counts and validation results.

**Task 10: Validation and Testing**

Several validation queries have been executed successfully.

Remaining work:
- Check for orphan child records.
- Confirm that constraints remain enabled and validated.
- Complete join, `GROUP BY`, and subquery tests.
- Complete audit-log validation.

## 3. Data Source and Interpretation

The project uses the Kaggle House Rent Prediction dataset, which contains 4,746 rental-listing records.

These records represent rental-property listings. They should not be described as verified tenant records, signed leases, rent invoices, or actual payment transactions.

The project notes report that rental amounts were converted from Indian Rupees (INR) to Rwandan Francs (RWF) using an exchange rate of 1 INR = 12.9388 RWF.

The exchange rate and its effective date should be confirmed using the original project evidence before the conversion rate is presented as a final verified fact.

## 4. Database Implementation Summary

The following implementation totals have been reported:

- 17 database tables.
- 126 database constraints.
- 43 indexes.
- Index tablespace: `RENTGUARD_IDX`.

These totals should be verified against Oracle's data dictionary before final submission.

## 5. Referential Actions — Task 4

Foreign-key constraints were inspected using Oracle's `USER_CONSTRAINTS` data dictionary view.

The inspection returned 19 foreign-key constraints. All 19 were reported as ENABLED and VALIDATED.

The observed delete rules include:

- **CASCADE:** Configured for the two `UNIT_PREFERENCE` foreign keys.
- **SET NULL:** Configured for `FK_RENT_INVOICE_LATE_FEE_RULE`.
- **NO ACTION:** Configured for the remaining foreign keys.

This inspection confirms the configured delete rules. Separate test demonstrations are still required to prove the actual behavior of CASCADE, SET NULL, and NO ACTION.

Oracle does not support `ON UPDATE CASCADE`. Changes to referenced keys therefore need to be handled using an appropriate database design or controlled update procedure.

## 6. Views — Task 6

The reporting view `VW_PROPERTY_RENTAL_REPORT` was successfully created. Its status was confirmed as VALID.

The view was queried successfully and returned ten sample records.

The view joins information from the following database tables:

- PROPERTY
- LANDLORD
- LOCALITY
- CITY
- UNIT
- FURNISHING_STATUS

The report displays property and unit identifiers, landlord information, locality, city, bedroom count, bathrooms, property size, monthly rent, and furnishing status.

The remaining view requirements are:

- A summary view using `GROUP BY`.
- A protected view using `WITH READ ONLY` or `WITH CHECK OPTION`.

The final submission should include successful query results for all three views.

## 7. Data Staging and Import — Task 7

The raw rental dataset was imported into the staging process.

The recorded staging total is 4,746 records.

The staging process preserves the original rental-listing information before cleaning and transformation. This supports traceability between the imported source data and the final database records.

The final submission should include the SQL import procedure, staging-table count, and sample staging records.

## 8. Data Cleaning — Task 8

The cleaning process transformed the imported rental information into structured values suitable for database loading.

The cleaned table, `RENTAL_DATA_CLEAN`, contains 4,746 records.

The following validation checks were successfully executed:

- Total cleaned records: 4,746.
- Invalid numeric records: 0.
- Missing rent values: 0.
- Missing property-size values: 0.
- Missing BHK values: 0.
- Missing bathroom values: 0.

The numeric checks used the actual cleaned-table columns:

- `RENT_RWF`
- `SIZE_SQFT_NUM`
- `BHK_NUM`
- `BATHROOMS_NUM`

These results confirm that all 4,746 cleaned records passed the tested numeric and missing-value checks.

## 9. Final Data Loading — Task 9

The final rental-property data was loaded into the main database tables.

The following record counts were returned by Oracle:

- PROPERTY: 4,746 records.
- UNIT: 4,746 records.
- UNIT_PREFERENCE: 4,746 records.
- RENTAL_IMPORT_MAP: 4,746 records.

The results show that each of the four inspected tables contains 4,746 records.

The final submission should also document the loading order and include checks for orphan records and referential integrity.

## 10. Validation and Testing — Task 10

Database validation is being carried out through Oracle SQL queries and inspection of database dictionary views.

The completed checks include:

- Successful execution of the reporting view.
- Inspection of foreign-key constraints and delete rules.
- Verification of cleaned-data record totals.
- Checks for invalid numeric values.
- Checks for missing rent, size, BHK, and bathroom values.
- Verification of final record counts in PROPERTY, UNIT, UNIT_PREFERENCE, and RENTAL_IMPORT_MAP.

Additional checks required before final submission include:

1. Confirming that all constraints are ENABLED and VALIDATED.
2. Checking for orphan child records.
3. Testing joins between related tables.
4. Running `GROUP BY` and subquery tests.
5. Verifying the summary and protected views.
6. Completing the audit-log and reporting validation.

## 11. Remaining Work Before Final Submission

The following activities should be completed to provide full evidence for Phase IV.

**Task 3 — Tables and Constraints**
- Confirm the total number of tables and constraints.
- Verify primary-key, foreign-key, unique, and check constraints.
- Confirm that all constraints are enabled and validated.

**Task 4 — Referential Actions**
- Demonstrate CASCADE using test records.
- Demonstrate SET NULL using test records.
- Demonstrate a rejected parent deletion under NO ACTION.
- Include the foreign-key delete-rule query results.

**Task 5 — Indexes**
- Verify all 43 reported indexes.
- Confirm their indexed columns and tablespace placement.
- Include execution plans before and after indexing where required.

**Task 6 — Views**
- Complete the reporting, summary, and protected views.
- Query each view and save the results as evidence.

**Tasks 7–10 — Data Processing and Validation**
- Include staging and import evidence.
- Document the cleaning operations.
- Record the final loading procedure.
- Perform orphan-record checks.
- Complete join, `GROUP BY`, and subquery tests.
- Complete audit-log validation.
- Save all required screenshots.

## 12. Conclusion

Phase IV of the RentGuard Rwanda project has progressed through database implementation, rental-data staging, cleaning, final-table loading, and several validation activities.

The current Oracle results confirm that the reporting view is valid and returns data. The inspected foreign-key constraints are enabled and validated. The cleaned dataset contains 4,746 records, with no invalid or missing values in the tested numeric columns. The four inspected final tables each contain 4,746 records.

Some requirements, particularly referential-action demonstrations, the remaining views, index execution-plan comparisons, orphan checks, and audit validation, still require supporting evidence.

The final submission should include the executed SQL scripts, Oracle query results, screenshots, updated ERD, and data dictionary. Only activities supported by actual database output should be presented as fully completed.