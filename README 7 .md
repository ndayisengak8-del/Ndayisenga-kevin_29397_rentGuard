# RentGuard Rwanda
## Rental Billing and Rent Arrears Tracker

**An Oracle Database and PL/SQL-Based Rental Property Management System**

---

## Project Information

| Item | Details |
|---|---|
| **Student Name** | Ndayisenga Kevin |
| **Student ID** | 29397 |
| **Group** | C |
| **PDB Name** | `C_29397_KEVIN_RENTGUARD_DB` |
| **Admin Schema** | `KEVIN_ADMIN` |
| **Course** | INSY 8311 – Database Development with PL/SQL |
| **Instructor** | Eric Maniraguha |
| **Institution** | Adventist University of Central Africa (AUCA) |
| **Academic Year** | 2026–2027, Semester I |
| **Repository** | [RentGuard Rwanda – GitHub](https://github.com/ndayisengak8-del/Ndayisenga-kevin_29397_rentGuard) |

---

## Table of Contents

1. [Project Overview](#1-project-overview)
2. [Problem Statement and Objectives](#2-problem-statement-and-objectives)
3. [Dataset and Data Source](#3-dataset-and-data-source)
4. [Business Process – Phase I](#4-business-process--phase-i)
5. [Database Design – Phase II](#5-database-design--phase-ii)
6. [System Implementation](#6-system-implementation)
7. [PLSQL Features and Security – Phases V and VI](#7-plsql-features-and-security--phases-v-and-vi)
8. [Innovation: Smart Automation and Web Application](#8-innovation-smart-automation-and-web-application)
9. [Data Pipeline and Challenges](#9-data-pipeline-and-challenges)
10. [Future Improvements](#10-future-improvements)
11. [Repository Structure](#11-repository-structure)
12. [References](#12-references)

---

## 1. Project Overview

**RentGuard Rwanda** is an Oracle Database and PL/SQL-based rental property management system designed to help landlords manage rental properties, tenants, leases, rent invoices, payments, and outstanding balances.

The system focuses on improving rent billing, payment tracking, and arrears management through database automation, business rules, auditing, and scheduled reports.

It provides a centralized database solution that helps landlords monitor rental activities and identify overdue payments more efficiently.

### Main Features

- Rental property and unit management.
- Landlord and tenant registration.
- Lease creation and management.
- Automatic monthly rent invoice generation.
- Rent payment recording and tracking.
- Automatic calculation of outstanding balances and late fees.
- Overdue invoice identification and arrears alerts.
- Database auditing and security controls.
- Scheduled arrears processing and monthly reports.
- Web-based dashboard for monitoring rental activities.

## 2. Problem Statement and Objectives

### 2.1 Problem Statement

Many small landlords in Kigali manage rental payments using notebooks, paper records, and mobile phone messages.

These manual methods can result in:

- Forgotten or delayed rent payments.
- Incorrect calculation of outstanding balances.
- Difficulty tracking partial payments.
- Failure to identify expired leases.
- Duplicate rental arrangements for the same unit and period.
- Difficulty preparing accurate rental income and arrears reports.

RentGuard Rwanda addresses these challenges by providing a centralized and automated rental management database.

### 2.2 Main Objective

To develop an Oracle Database system using PL/SQL that manages rental leases, records rent payments, calculates outstanding balances, and automatically identifies overdue payments.

### 2.3 Specific Objectives

1. Store and manage landlords, properties, units, tenants, leases, invoices, and payments.
2. Organize the database tables according to Third Normal Form (3NF).
3. Develop PL/SQL procedures and functions for invoice generation, late fee calculation, and balance management.
4. Implement database triggers to enforce business rules and record database operations in an audit log.
5. Use cursors and bulk processing to manage leases and invoices efficiently.
6. Implement DBMS_SCHEDULER jobs for automatic overdue invoice checking and monthly arrears reporting.

---

## 3. Dataset and Data Source

### 3.1 Original Dataset

| Item | Description |
|---|---|
| **Dataset Name** | House Rent Prediction Dataset |
| **Author** | Sourav Banerjee |
| **Source** | Kaggle |
| **Records** | 4,746 |
| **Columns** | 12 |
| **File Size** | 553.7 KB |
| **Original File** | `data/raw/House_Rent_Dataset.csv` |
| **Collection/Documentation Date** | 2026-11-30 |
| **License** | Other (specified in description), according to Kaggle |

**Dataset link:** [House Rent Prediction Dataset – Kaggle](https://www.kaggle.com/datasets/iamsouravbanerjee/house-rent-prediction-dataset)

### 3.2 Dataset Usage

The original dataset contains residential rental listings from six Indian cities.

It is used to provide sample property and unit information for the RentGuard database.

Since the original dataset does not contain actual landlords, tenants, leases, invoices, or payment records, these records were created as fictional test data for academic purposes.

The rental amounts were converted from INR to RWF using the project conversion rate of 12.9388.

### 3.3 Dataset Limitation

The dataset represents the Indian rental market rather than the Rwandan rental market. Therefore, it is used as a sample data source for demonstrating database design, data cleaning, transformation, and loading.

The original CSV file was preserved unchanged.

For the complete dataset quality assessment, see:

[`data/dataset_card.md`](data/dataset_card.md)

---

## 4. Business Process – Phase I

### Process: Monthly Rent Billing and Payment Tracking

The business process explains how RentGuard manages monthly rent billing and payment tracking.

**Main actors:**

- **Landlord:** Manages rental properties and monitors payments.
- **Tenant:** Receives rent invoices and makes payments.
- **RentGuard System:** Generates invoices, records payments, calculates balances, and identifies overdue invoices.
- **Scheduled Job:** Automatically checks overdue invoices and prepares arrears reports.

### Business Process Diagram

The process was modelled using **diagrams.net (draw.io)**.

**Published diagram:**

[View RentGuard Business Process Diagram](https://drive.google.com/file/d/1-_YlF8Zsu_Lkh7CbX-r9QmnmB38mmyf0/view?usp=sharing)

**Project files:** [`docs/business_process/`](docs/business_process/)

---

## 5. Database Design – Phase II

### 5.1 Entity Relationship Diagram (ERD)

The database design contains 17 related tables organized to reduce data redundancy and maintain data integrity.

![RentGuard Entity Relationship Diagram](docs/design/erd.png)

### 5.2 Database Tables

The main database entities include:

- `CITY`
- `LOCALITY`
- `PROPERTY`
- `UNIT`
- `LANDLORD`
- `TENANT`
- `LEASE`
- `RENT_INVOICE`
- `PAYMENT`
- `LATE_FEE_RULE`
- `ARREARS_ALERT`
- `AUDIT_LOG`

The remaining tables support relationships and additional system operations.

### 5.3 Normalization

The database was normalized from Unnormalized Form (UNF) to Third Normal Form (3NF).

This process helps to:

- Reduce unnecessary data duplication.
- Maintain consistent information.
- Improve data integrity.
- Establish appropriate relationships between tables.

**Supporting documentation:**

- [Database Normalization](docs/design/normalization.md)
- [Data Dictionary](docs/design/data_dictionary.md)
- [Entity Relationship Diagram](docs/design/erd.png)

---

## 6. System Implementation

### 6.1 Technologies and Tools

| Technology / Tool | Purpose |
|---|---|
| Oracle Database | Database management |
| Oracle SQL Developer | SQL and PL/SQL development |
| PL/SQL | Business logic and database automation |
| DBMS_SCHEDULER | Scheduled database jobs |
| Python 3.10+ | Web application development |
| Flask | Web application framework |
| python-oracledb | Python-to-Oracle connectivity |
| diagrams.net | Business process modelling |
| Git and GitHub | Version control and project hosting |
| SQL Trace and TKPROF | Performance analysis |

### 6.2 Database Environment

| Component | Configuration |
|---|---|
| **PDB** | `C_29397_KEVIN_RENTGUARD_DB` |
| **Administrative User** | `KEVIN_ADMIN` |
| **Application User** | `RENTGUARD_APP` |
| **Test User** | `RENTGUARD_TEST` |
| **Data Tablespace** | `RENTGUARD_DATA` |
| **Index Tablespace** | `RENTGUARD_IDX` |
| **Temporary Tablespace** | `RENTGUARD_TEMP` |

### 6.3 Prerequisites

Before running the project, ensure that you have:

1. Oracle Database installed and running.
2. Oracle SQL Developer or SQL*Plus.
3. An account with SYSDBA privileges for database setup.
4. Python 3.10 or later for the innovation application.
5. Git for accessing the project repository.

**Important:** Replace `<your_password>` in the setup scripts with your own password. Never upload database passwords or other sensitive credentials to GitHub.

### 6.4 Installation and Execution Order

Execute the scripts in the following order.

| Step | Scripts | Connection | Expected Result |
|---|---|---|---|
| 1 | `database/setup/01_create_pdb.sql` | SYSDBA, CDB$ROOT | Creates and opens the PDB and saves its state. |
| 2 | `database/setup/02_create_user.sql` | SYSDBA, inside PDB | Creates and unlocks `KEVIN_ADMIN` with DBA privileges. |
| 3 | `database/setup/03_tablespaces.sql` | SYSDBA, inside PDB | Creates the data, index, and temporary tablespaces. |
| 4 | `database/setup/04_archive_log.sql` | SYSDBA, CDB$ROOT | Checks the database archive log mode. |
| 5 | `database/setup/05_verify.sql` | KEVIN_ADMIN | Verifies the database environment. |
| 6 | `database/schema/01_create_tables.sql` to `03_indexes.sql` | KEVIN_ADMIN | Creates tables, constraints, and indexes. |
| 7 | `database/schema/04_referential_action_tests.sql`, `05_create_views.sql` | KEVIN_ADMIN | Tests foreign key actions and creates views. |
| 8 | `database/schema/06_create_staging.sql` to `10_validate.sql` | KEVIN_ADMIN | Creates staging tables, imports, cleans, loads, and validates data. |
| 9 | `plsql/functions/01..05_*.sql` | KEVIN_ADMIN | Creates five PL/SQL functions. |
| 10 | `plsql/procedures/01..04_*.sql` and `plsql/packages/01_rent_pkg_spec.sql`, `02_rent_pkg_body.sql` | KEVIN_ADMIN | Creates procedures and the RENT_PKG package. |
| 11 | `database/audit/01_create_holidays_table.sql`, `03_create_audit_log_sequence.sql` | KEVIN_ADMIN | Creates the holidays table and audit sequence. |
| 12 | `plsql/functions/06_check_forbidden_date.sql`, `plsql/procedures/05_log_audit_attempt.sql` | KEVIN_ADMIN | Creates the date validation function and audit procedure. |
| 13 | `plsql/triggers/01_simple_triggers.sql`, `02_compound_trigger.sql` | KEVIN_ADMIN | Creates business-rule and auditing triggers. |
| 14 | `innovation/sql/01..03` and `05_app_user.sql` | KEVIN_ADMIN | Creates automation objects, scheduler jobs, and the application user. |
| 15 | `tests/test_*.sql`, `tests/phase6_*.sql` | KEVIN_ADMIN | Runs Phase V and VI tests. |
| 16 | `queries/*.sql`, `innovation/sql/04_run_and_monitor.sql` | KEVIN_ADMIN | Executes security, auditing, and job-monitoring queries. |
| 17 | `innovation/README.md` | As documented | Configures and launches the Flask web application. |

**Important implementation notes:**

- Import the original CSV during Step 8 before running the cleaning and loading scripts.
- `04_archive_log.sql` checks ARCHIVELOG mode. Enabling ARCHIVELOG is a CDB-level operation and should only be performed on an installation you control.
- Execute `database/audit/02b_extend_audit_log.sql` only if `DESC AUDIT_LOG` shows that `OPERATION_RESULT` or `ERROR_MESSAGE` is missing.
- Follow the individual script instructions where additional configuration is required.

---

## 7. PL/SQL Features and Security – Phases V and VI

This section describes the main PL/SQL components used to implement the business rules, automation, security, and auditing requirements.

### 7.1 Stored Procedures

| Procedure | Purpose |
|---|---|
| `PR_CREATE_LEASE` | Validates tenant, unit, lease dates, and rent before creating a lease. |
| `PR_GENERATE_INVOICE` | Generates one rent invoice per lease per month. |
| `PR_RECORD_PAYMENT` | Validates and records tenant payments. |
| `PR_PROCESS_ARREARS` | Identifies overdue invoices and creates arrears alerts without duplicates. |

### 7.2 Stored Functions

| Function | Purpose |
|---|---|
| `FN_GET_TENANT_BALANCE` | Calculates a tenant's outstanding balance. |
| `FN_CALC_LATE_FEE` | Calculates late fees using the active `LATE_FEE_RULE`. |
| `FN_GET_INVOICE_BALANCE` | Calculates the remaining balance on an invoice. |
| `FN_GET_LANDLORD_INCOME` | Calculates landlord rental income. |
| `FN_GET_PROPERTY_OCCUPANCY` | Calculates property occupancy. |

### 7.3 PL/SQL Package: RENT_PKG

The `RENT_PKG` package groups related rental management procedures into one reusable package.

It contains:

- The four main rental management procedures.
- `PR_DISPLAY_UNPAID_INVOICES`, which uses an explicit cursor and BULK COLLECT.
- `PR_SYNC_INVOICE_STATUS`, which uses BULK COLLECT and FORALL for bulk processing.

### 7.4 Analytical SQL and Window Functions

The project uses analytical SQL functions to support rental business analysis.

Examples include:

- `RANK()` – Ranks landlords according to rental income.
- `SUM() OVER()` – Compares payment totals.
- Running totals – Tracks cumulative payments.
- Overdue analysis – Helps identify outstanding invoices.

The implementation files are available in:

`plsql/analytics/`

### 7.5 Database Triggers and Business Rules

RentGuard implements simple row-level triggers and a compound trigger on the `TENANT` table.

The system uses the `CHECK_FORBIDDEN_DATE` function to enforce the following rule:

**INSERT, UPDATE, and DELETE operations are denied Monday to Friday and on dates registered in the `HOLIDAYS` table.**

When the rule is violated, Oracle raises:

`ORA-20061: DML operations are forbidden on weekdays and public holidays.`

### 7.6 Audit Logging

The system uses `LOG_AUDIT_ATTEMPT` to record database operation attempts.

It uses `PRAGMA AUTONOMOUS_TRANSACTION` so that denied operations can still be recorded even when the original DML operation is rolled back.

The audit log records:

- Database username.
- Operation date and time.
- Target table.
- Operation type.
- Operation result.
- Error message.

Operations are recorded as:

- `ALLOWED` – When the operation is permitted.
- `DENIED` – When the operation is rejected.

### 7.7 Database Security and Access Control

The project uses three database accounts with different responsibilities.

| User | Responsibility |
|---|---|
| `KEVIN_ADMIN` | Database owner and administrative user. |
| `RENTGUARD_TEST` | Limited-privilege account used to test access restrictions. |
| `RENTGUARD_APP` | Application account with SELECT and EXECUTE privileges only. |

The application account accesses database functionality through permitted PL/SQL procedures rather than receiving unrestricted table access.

Security implementation:

`queries/02_security_roles_privileges.sql`

### 7.8 SQL Injection Prevention

The system uses static SQL and bind variables in its database operations.

The web application also binds user-supplied parameters when executing database queries.

The project includes SQL injection checks that:

- Scan `USER_SOURCE` for dynamic SQL.
- Test how injected text is handled.
- Demonstrate parameterized database operations.

Implementation:

`queries/03_sql_injection_checks.sql`

### 7.9 Performance Analysis

The project compares INSERT and UPDATE performance using:

- SQL Trace.
- TKPROF.
- Execution statistics.

Supporting files:

`trace/`

### 7.10 Testing and Evidence

Testing scripts and screenshots are maintained in:

- `tests/`
- `screenshots/phase*/`

The screenshots provide evidence of database implementation and testing. Each phase's evidence identifies the PDB name.

---

## 8. Innovation: Smart Automation and Web Application

RentGuard includes a Smart Automation feature that extends the database functionality beyond manual SQL execution.

### 8.1 Database Automation

The project uses two DBMS_SCHEDULER jobs:

| Scheduled Job | Function |
|---|---|
| Nightly Arrears Check | Automatically checks overdue invoices and processes arrears. |
| Monthly Arrears Report | Prepares monthly arrears reports. |

These jobs help reduce manual work and improve the consistency of rent monitoring.

The existing database triggers continue enforcing the weekday and public holiday restrictions, including when operations are initiated by scheduled jobs.

### 8.2 Flask Web Dashboard

A web application was developed using:

- Python.
- Flask.
- python-oracledb.
- Oracle Database.

The application connects to the RentGuard PDB using the restricted `RENTGUARD_APP` account.

It provides a web interface for accessing rental management functionality through permitted database operations.

### 8.3 Running the Application

For detailed installation instructions, database configuration, and application execution, see:

[`innovation/README.md`](innovation/README.md)

**Local application address:**

`http://127.0.0.1:5000`

---

## 9. Data Pipeline and Challenges

### 9.1 Data Pipeline

The RentGuard data pipeline follows these main stages:

![RentGuard Data Pipeline](docs/pipeline/data_pipeline.png)

**Pipeline explanation:**

1. **Raw Data Collection:** Obtain the original Kaggle rental dataset.
2. **Data Quality Assessment:** Identify missing, inconsistent, and unstructured values.
3. **Database Design:** Design and normalize the database into 3NF.
4. **Database Setup:** Create the PDB, users, tablespaces, and database tables.
5. **Data Cleaning and Transformation:** Clean and prepare the imported data.
6. **Data Loading:** Load the validated data into the final database tables.
7. **Business Logic:** Implement PL/SQL functions, procedures, and packages.
8. **Security and Auditing:** Apply triggers, access control, and audit logging.
9. **Automation:** Configure scheduled jobs and the Flask application.
10. **Reporting:** Generate arrears alerts, reports, and dashboard information.

### 9.2 Challenges and Solutions

| Challenge | Solution |
|---|---|
| The original dataset is from India and does not contain tenants, leases, or payments. | Used the dataset for property and unit information and created clearly labelled fictional records for landlords, tenants, leases, invoices, and payments. |
| The `Floor` column contained combined values such as `1 out of 3`, words such as Ground and Basement, and 961 rows with these non-numeric values. | Separated floor number and total floors. Ground was represented as 0 and basement levels as -1 and -2. |
| Four localities contained unwanted spaces. | Trimmed text values during data cleaning. |
| 3,444 rows contained multiple tenant preferences. | Moved preferences into the `UNIT_PREFERENCE` junction table. |
| The same locality name appeared in different cities. | Used a unique constraint on the combination of locality name and city. |
| ARCHIVELOG is configured at the CDB level rather than independently for each PDB. | Documented the limitation and kept the enable commands commented for use only on a controlled installation. |
| Denied database operations needed to remain in the audit log after rollback. | Used an autonomous transaction in `LOG_AUDIT_ATTEMPT`. |
| Weekday, weekend, and holiday rules required different test cases. | Tested the `CHECK_FORBIDDEN_DATE` function using fixed dates and the `HOLIDAYS` table. |
| Scheduled jobs could be blocked by weekday triggers. | Allowed the jobs to handle `ORA-20061`, log `DENIED_BY_RULE`, and avoid bypassing the business rule. |

---

## 10. Future Improvements

The following features could be added in future versions:

1. **Mobile Money Integration:** Allow tenants to pay rent through mobile money services.
2. **SMS Notifications:** Send automated rent reminders to tenants.
3. **Email Notifications:** Use UTL_MAIL to notify landlords about overdue invoices.
4. **Role-Based Login:** Introduce separate landlord, manager, and tenant accounts.
5. **Advanced Dashboard:** Add charts using Power BI or Grafana to visualize arrears and rental income trends.
6. **Rwandan Rental Dataset:** Integrate real Rwandan rental market data.
7. **Multilingual Interface:** Support both Kinyarwanda and English.

---

## 11. Repository Structure

The project repository is organized into the following main directories:

```text
Ndayisenga-kevin_29397_rentGuard/
│
├── README.md
│
├── data/
│   ├── raw/
│   └── dataset_card.md
│
├── docs/
│   ├── research/
│   ├── proposal/
│   ├── business_process/
│   ├── design/
│   ├── pipeline/
│   ├── presentation/
│   └── phase6_outline/
│
├── database/
│   ├── setup/
│   ├── schema/
│   └── audit/
│
├── plsql/
│   ├── functions/
│   ├── procedures/
│   ├── packages/
│   ├── analytics/
│   └── triggers/
│
├── queries/
│
├── tests/
│
├── trace/
│
├── innovation/
│   ├── README.md
│   ├── sql/
│   ├── app/
│   └── screenshots/
│
├── screenshots/
│   ├── phase3/
│   ├── phase4/
│   ├── phase5/
│   ├── phase6/
│   └── phase7/
│
└── scripts/
```

---

## 12. References

Banerjee, S. (n.d.). *House rent prediction dataset* [Data set]. Kaggle. https://www.kaggle.com/datasets/iamsouravbanerjee/house-rent-prediction-dataset

Bassett, & Pisano. (2022). *Property management: An industry of fragmented technology solutions.* https://doi.org/10.7250/itms-2022-0002

Khan et al. (2025). *RENTEASE.* https://doi.org/10.22214/ijraset.2025.70796

National Institute of Statistics of Rwanda. (2025). *EICV7 main indicators report.* https://www.statistics.gov.rw/

Oracle. (n.d.). *Coding PL/SQL subprograms and packages.* Oracle Database Documentation. https://docs.oracle.com/en/database/oracle/oracle-database/26/adfns/coding-subprograms-and-packages.html

Buildium. (n.d.). *Property management features.* https://www.buildium.com/features/

---

## Project Summary

RentGuard Rwanda demonstrates the development of a rental property management solution using Oracle Database and PL/SQL.

The project brings together database design, normalization, data cleaning, stored procedures, functions, packages, triggers, auditing, security, analytical SQL, and scheduled automation.

By combining these database technologies with a Flask web application, RentGuard aims to improve rental billing, payment tracking, and arrears management for small landlords.

