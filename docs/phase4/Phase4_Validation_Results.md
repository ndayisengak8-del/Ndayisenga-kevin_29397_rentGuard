# RENTGUARD RWANDA
## PHASE IV — VALIDATION RESULTS AND EVIDENCE CHECKLIST

**Project:** RentGuard Rwanda — Rental Billing and Rent Arrears Tracker  
**Student:** Ndayisenga Kevin  
**Student ID:** 29397  
**Group:** C

---

## 1. Introduction

This document presents the reported implementation totals, data validation results, additional data-processing notes, and evidence checklist for Phase IV of the RentGuard Rwanda database project.

It is intended to support the final verification of the database implementation using Oracle SQL Developer.

The figures in this document were recorded in the earlier Phase IV project notes. They should be confirmed against the current Oracle database output before being presented as final verified results.

## 2. Reported Database Implementation Totals

The earlier project notes report the following implementation totals:

- **Database tables:** 17 tables.
- **Database constraints:** 126 constraints.
- **Database indexes:** 43 indexes.
- **Index tablespace:** `RENTGUARD_IDX`.

The following verification activities are required:

- Confirm that all 17 tables exist in the Oracle database.
- Confirm that all 126 constraints exist.
- Check the constraint names and types, including primary keys, foreign keys, unique constraints, and check constraints.
- Confirm that all constraints are ENABLED and VALIDATED.
- Confirm that all 43 indexes exist.
- Verify the indexed columns and confirm that the indexes are stored in the `RENTGUARD_IDX` tablespace.

## 3. Previously Reported Data Validation Results

The earlier Phase IV project notes record the following data-processing and loading results:

**Staging and cleaning**
- `RENTAL_DATA_STG`: 4,746 records.
- `RENTAL_DATA_CLEAN`: 4,746 records.

**Final database tables**
- `PROPERTY`: 4,746 records.
- `UNIT`: 4,746 records.
- `UNIT_PREFERENCE`: 4,746 records.
- `RENTAL_IMPORT_MAP`: 4,746 records.

**Additional validation results**
- Invalid import mappings: 0.
- Invalid numeric checks: 0.
- `AUDIT_LOG`: 9,492 records.

These values are previously reported results. They must be compared with current Oracle query output before final submission.

## 4. Additional Data-Processing Notes

The earlier project notes also record the following data-cleaning and transformation details:

**Floor information**
- Two inconsistent floor descriptions were retained with `FLOOR_NO_NUM` set to NULL.
- Four records had `TOTAL_FLOORS_NUM` set to NULL.
- Upper-basement floor value: -1, affecting 23 records.
- Lower-basement floor value: -2, affecting 11 records.

**Tenant preference distribution**
- Bachelors and Family: 3,444 records.
- Bachelors: 830 records.
- Family: 472 records.

**Monthly rent values in Rwandan Francs**
- Minimum rent: RWF 15,526.56.
- Maximum rent: RWF 45,285,800.
- Average rent: RWF 452,773.27.

These figures should also be checked against the current database before being treated as verified final results.

## 5. Screenshot and Evidence Checklist

The following screenshots and query results should be collected and saved in the project's `screenshots/` folder.

### Database connection and structure

- [ ] Screenshot showing the connected Oracle Pluggable Database (PDB) name.
- [ ] Screenshot showing the complete inventory of all 17 database tables.
- [ ] Screenshot showing all 126 constraints, including their names, types, ENABLED status, and VALIDATED status.
- [ ] Screenshot showing all 43 indexes, their indexed columns, and their `RENTGUARD_IDX` tablespace placement.

### Task 4 — Referential Actions

- [ ] CASCADE demonstration showing the parent deletion and the resulting child-row deletion.
- [ ] SET NULL demonstration showing the parent deletion and the resulting nullable foreign-key value.
- [ ] NO ACTION demonstration showing the rejected parent deletion and the corresponding Oracle error.

### Task 6 — Views

- [ ] Query result for the reporting view.
- [ ] Query result for the summary view using `GROUP BY`.
- [ ] Query result for the protected view using `WITH READ ONLY` or `WITH CHECK OPTION`.

### Task 7 — Data Staging and Import

- [ ] Screenshot showing the successful raw-data staging import.
- [ ] Screenshot showing the staging-table record count.
- [ ] Screenshot showing sample staging records.

### Task 8 — Data Cleaning

- [ ] Screenshot showing the cleaned-data record count.
- [ ] Screenshot showing the invalid numeric validation result.
- [ ] Screenshot showing missing-value validation results.
- [ ] Evidence of the cleaning operations and their affected-row counts.

### Task 9 — Final Table Loading

- [ ] Screenshot showing the final record counts for PROPERTY, UNIT, UNIT_PREFERENCE, and RENTAL_IMPORT_MAP.
- [ ] Evidence showing the final-table loading procedure and loading order.

### Task 10 — Validation and Testing

- [ ] Screenshot showing the orphan-row validation query and its result.
- [ ] Screenshot showing successful JOIN tests.
- [ ] Screenshot showing successful GROUP BY tests.
- [ ] Screenshot showing successful subquery tests.
- [ ] Screenshot showing the audit-log record count and action distribution.
- [ ] Screenshot showing the execution plan before and after the selected index.

## 6. Evidence Storage

All screenshots should be saved in the project's `screenshots/` directory.

Use clear filenames that identify the evidence being presented. For example:

- `01_database_connection.png`
- `02_table_inventory.png`
- `03_constraint_inventory.png`
- `04_index_inventory.png`
- `05_referential_actions.png`
- `06_views.png`
- `07_staging_data.png`
- `08_cleaning_results.png`
- `09_final_table_validation.png`
- `10_reporting_and_audit.png`

Additional screenshots may be included for separate CASCADE, SET NULL, NO ACTION, orphan checks, and execution-plan demonstrations.

## 7. Important Verification Note

The figures and results in this document are based on the earlier Phase IV project notes. They are not independently verified by this document.

Before final submission:

1. Execute the relevant SQL validation queries in Oracle SQL Developer.
2. Compare the actual results with the previously reported figures.
3. Correct any differences found.
4. Save screenshots of successful query results.
5. Ensure that every completed task has supporting SQL scripts and evidence.

Only results confirmed by actual Oracle output should be described as verified.

## 8. Conclusion

This document provides a structured record of the reported Phase IV implementation totals, data-processing results, and evidence requirements for the RentGuard Rwanda database project.

It serves as a final verification checklist to help ensure that the database structure, constraints, indexes, referential actions, views, data-loading procedures, and validation activities are properly documented.

The completed submission should contain the executed SQL scripts, verified Oracle query results, screenshots, database documentation, and other required project deliverables.