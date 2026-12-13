# RENTGUARD RWANDA – PHASE IV
## Database Implementation, Data Loading, Testing and Validation

**Student Name:** Ndayisenga Kevin  
**Student ID:** 29397  
**Group:** C  
**Project Title:** RentGuard Rwanda – Rental Billing and Rent Arrears Tracker  


## 1. PROJECT OVERVIEW

RentGuard Rwanda is a rental billing and rent arrears tracking database project. Phase IV focuses on implementing the database structure, defining constraints, creating indexes and views, importing rental data, cleaning data, loading final tables, and validating the database.

This folder contains the SQL scripts, project documentation, validation results, and screenshots showing the database implementation and testing process.


## 2. PROJECT FOLDER STRUCTURE

The project is organized as follows:

RentGuard_Phase_IV/
│
├── README.md
│
├── sql/
│   └── phase4/
│       ├── 01_create_tables.sql
│       ├── 02_constraints.sql
│       ├── 03_indexes.sql
│       ├── 04_referential_action_tests.sql
│       ├── 05_create_views.sql
│       ├── 06_create_staging.sql
│       ├── 07_load_staging.sql
│       ├── 08_clean_data.sql
│       ├── 09_load_final_tables.sql
│       └── 10_validate.sql
│
├── docs/
│   └── phase4/
│       ├── Phase4_Report.md
│       └── Phase4_Validation_Results.md
│
└── screenshots/
    ├── 01_tables.png
    ├── 02_constraints.png
    ├── 03_indexes.png
    ├── 04_foreign_keys.png
    ├── 05_referential_actions.png
    ├── 06_views.png
    ├── 07_staging_data.png
    ├── 08_cleaning_results.png
    ├── 09_final_table_validation.png
    └── 10_reporting_and_audit.png
```

---

## 3. DESCRIPTION OF SQL FILES

| File | Description |
|---|---|
| 01_create_tables.sql | Contains database table creation statements. |
| 02_constraints.sql | Defines and checks database integrity constraints. |
| 03_indexes.sql | Contains index creation statements and index checks. |
| 04_referential_action_tests.sql | Tests foreign-key delete actions such as CASCADE, SET NULL and NO ACTION. |
| 05_create_views.sql | Creates reporting, summary and read-only views. |
| 06_create_staging.sql | Creates the staging table for raw rental data. |
| 07_load_staging.sql | Provides instructions and checks for importing the CSV dataset. |
| 08_clean_data.sql | Cleans imported data and checks invalid or missing values. |
| 09_load_final_tables.sql | Contains final data-loading steps and related instructions. |
| 10_validate.sql | Performs database validation, row-count checks, relationship checks and reporting queries. |

---

## 4. SCREENSHOTS AND EVIDENCE

All screenshots must be saved inside the **screenshots/** folder.

Screenshots are captured from Oracle SQL Developer after running the SQL statements and checking the results.

### Screenshot 1: Database Tables

**Filename:** `01_tables.png`
![Database Tables](<Screenshot 2026-12-05 181912.png>)


![Database Tables](<Screenshot 2026-12-05 182110.png>)

Evidence:
- List of database tables.
- Total number of tables.
- Table names displayed in Oracle SQL Developer.

### Screenshot 2: Database Constraints

**Filename:** `02_constraints.png`

![Database Constraints](<Screenshot 2026-12-05 182255.png>)

![Total Constraints](<Screenshot 2026-12-05 182413.png>)


Evidence:
- Primary key constraints.
- Foreign key constraints.
- Unique constraints.
- Check constraints.
- Constraint status showing ENABLED and VALIDATED where applicable.

### Screenshot 3: Database Indexes

**Filename:** `03_indexes.png`

![Database Indexes](<Screenshot 2026-12-05 182616.png>)

![Total Indexes](<Screenshot 2026-12-05 182841.png>)

Evidence:
- Index names.
- Associated table names.
- Index uniqueness.
- Index status.
- Tablespace information.

### Screenshot 4: Foreign Key Relationships

**Filename:** `04_foreign_keys.png`

![Foreign Key Relationships](<Screenshot 2026-12-05 183128.png>)


Evidence:
- Foreign key names.
- Referenced parent tables.
- Delete rules for relationships.

### Screenshot 5: Referential Action Testing

**Filename:** `05_referential_actions.png`
![alt text](<Screenshot 2026-12-05 184011.png>)

![referential_actions](<Screenshot 2026-12-05 184909.png>)

Evidence:
- CASCADE delete demonstration.
- SET NULL demonstration.
- NO ACTION restriction demonstration.
- SQL output showing the test results.

### Screenshot 6: Database Views

**Filename:** `06_views.png`

![Database Views](<Screenshot 2026-12-05 184909-1.png>)

Evidence:
- Created view names.
- Reporting view results.
- Summary view results.
- Read-only view results.

### Screenshot 7: Staging Data Import

**Filename:** `07_staging_data.png`

![ Staging Data](<Screenshot 2026-12-05 185501.png>)

![staging_data](<Screenshot 2026-12-05 185732.png>)

Evidence:
- Staging table.
- Imported rental dataset records.
- Total number of imported records.

### Screenshot 8: Data Cleaning


![Total Cleaning](<Screenshot 2026-12-05 190003.png>)
![cleaning_results](<Screenshot 2026-12-05 190003-1.png>)

Evidence:
- Cleaned data records.
- Invalid numeric value checks.
- Missing-value checks.
- Data cleaning results.

### Screenshot 9: Final Table Validation

**Filename:** `09_final_table_validation.png`

![Final Table Validation](<Screenshot 2026-12-05 191027.png>)

Evidence:
- Final table row counts.
- Property and unit records.
- Foreign key relationship checks.
- Orphan record checks.

### Screenshot 10: Reporting and Audit

**Filename:** `10_reporting_and_audit.png`
![Reporting and Audit](<Screenshot 2026-12-05 191550.png>)

Evidence:
- SQL reporting query results.
- Average rent calculations.
- Grouping and subquery results.
- Audit log records.


## 5. DATABASE TESTING AND VALIDATION

The database is tested to check:

- Whether the required tables exist.
- Whether constraints are enabled and validated.
- Whether indexes exist and are valid.
- Whether foreign key relationships work correctly.
- Whether referential actions behave as expected.
- Whether the required views return results.
- Whether the staging table contains imported records.
- Whether data cleaning was successful.
- Whether final tables contain the expected records.
- Whether orphan records are present.
- Whether reporting queries and audit records work correctly.


## 6. FINAL DELIVERABLES

The Phase IV project contains:

1. Database table creation scripts.
2. Database constraint definitions and checks.
3. Index creation scripts.
4. Referential action testing scripts.
5. Database views.
6. Staging table creation and data import instructions.
7. Data cleaning scripts.
8. Final table loading scripts.
9. Database validation scripts.
10. Phase IV report and validation report.
11. Oracle SQL Developer screenshots showing implementation and testing evidence.



