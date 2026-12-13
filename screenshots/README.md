# RENTGUARD — PHASE V: PL/SQL DEVELOPMENT

**Course:** INSY 8311 – Database Development with PL/SQL  
**Project:** RentGuard – Rental Property Management System  
**Student:** Ndayisenga Kevin  
**Student ID:** 29397  
**Group:** C  
**Academic Year:** 2026–2027  
**Semester:** I  
**Instructor:** Eric Maniraguha  
**Database Schema:** KEVIN_ADMIN

---

# 1. PROJECT OVERVIEW

RentGuard is a rental property management system developed using Oracle Database and PL/SQL.

It manages rental properties, landlords, tenants, leases, invoices, payments and arrears.

Phase V implements the database business logic using:

- Stored procedures.
- Stored functions.
- PL/SQL packages.
- Explicit cursors and bulk processing.
- Analytical window functions.
- Exception handling.
- Transaction management.
- Testing and validation.

---

# 2. PL/SQL IMPLEMENTATION

## 2.1 Stored Procedures

RentGuard contains four stored procedures.

| Procedure | Purpose |
|---|---|
| PR_CREATE_LEASE | Creates a rental lease. |
| PR_GENERATE_INVOICE | Generates a rental invoice. |
| PR_RECORD_PAYMENT | Records a tenant payment. |
| PR_PROCESS_ARREARS | Processes overdue invoices and creates alerts. |

Procedures keep important business operations inside the database, improving consistency and reuse.

### Screenshot 1: Oracle Database and PDB Information

This screenshot shows the Oracle database name, PDB name and connected schema.

![ PDB Information](<Screenshot 2026-12-06 112704-1.png>)

### Screenshot 2: Stored Procedures Compilation

This screenshot confirms the compilation status of the four stored procedures.

![Stored Procedures](<Screenshot 2026-12-06 112924-1.png>)

## 2.2 Stored Functions

RentGuard contains five stored functions.

| Function | Purpose |
|---|---|
| FN_GET_TENANT_BALANCE | Calculates a tenant's outstanding balance. |
| FN_CALC_LATE_FEE | Calculates late fees. |
| FN_GET_LANDLORD_INCOME | Calculates landlord income. |
| FN_GET_PROPERTY_OCCUPANCY | Calculates property occupancy. |
| FN_GET_INVOICE_BALANCE | Calculates an invoice's outstanding balance. |

Functions make business calculations reusable in SQL and PL/SQL.

### Screenshot 3: Stored Functions Compilation

This screenshot confirms that the five functions were compiled successfully.

![Stored Functions Compilation](<Screenshot 2026-12-06 113113-1.png>)

## 2.3 PL/SQL Package

The `RENT_PKG` package groups related rental management procedures.

It includes invoice processing, payment operations, arrears processing and bulk invoice operations.

### Screenshot 4: Package Compilation

This screenshot shows the compilation status of the package specification and package body.

![ Package Compilation](<Screenshot 2026-12-06 114644.png>)

## 2.4 Explicit Cursors and Bulk Processing

RentGuard uses explicit cursors to retrieve invoice records.

It also uses:

- `BULK COLLECT` to retrieve multiple records.
- `FORALL` to perform bulk updates.

These features help process multiple records efficiently.

### Screenshot 5: Cursor and Bulk Processing

This screenshot shows the explicit cursor, BULK COLLECT and FORALL implementation.

![Cursor and Bulk Processing](<Screenshot 2026-12-06 114751.png>)

---

# 3. ANALYTICAL WINDOW FUNCTIONS

RentGuard uses four analytical queries to answer business questions.

## 3.1 Landlord Income Ranking

**Window function:** `RANK()`

Ranks landlords according to rental payments received.

**Business purpose:** Identifies landlords with the highest rental income.

**Test result:** One landlord ranked, with income of 284,653.60 RWF.

### Screenshot 6: Landlord Income Ranking

![Landlord Income Ranking](<Screenshot 2026-12-06 114858.png>)

## 3.2 Monthly Invoice Income and Running Total

**Window function:** `SUM() OVER()`

Calculates monthly invoiced rent and the cumulative total.

**Business purpose:** Helps management monitor monthly billing.

**Test result:** Two months recorded, with total invoiced rent of 569,307.20 RWF.

### Screenshot 7: Monthly Invoice Income

![ Monthly Invoice Income](<Screenshot 2026-12-06 115030.png>)

## 3.3 Tenant Payment History

**Window function:** `SUM() OVER(PARTITION BY ...)`

Calculates cumulative payments made by each tenant.

**Business purpose:** Helps management monitor tenant payment history.

**Test result:** One payment recorded, totalling 284,653.60 RWF.

### Screenshot 8: Tenant Payment History

![Tenant Payment History](<Screenshot 2026-12-06 115144.png>)
![ Tenant Payment History](<Screenshot 2026-12-06 115144-1.png>)

## 3.4 Property Occupancy Ranking

**Window function:** `RANK()`

Ranks properties according to their occupancy percentages.

**Business purpose:** Identifies properties with low occupancy.

**Test result:** 4,746 properties analysed.

### Screenshot 9: Property Occupancy Ranking

![Property Occupancy Ranking](<Screenshot 2026-12-06 115334.png>)

---

# 4. TRANSACTION MANAGEMENT

Transaction management protects important rental records.

RentGuard demonstrates:

| Command | Purpose |
|---|---|
| COMMIT | Saves changes. |
| ROLLBACK | Cancels uncommitted changes. |
| SAVEPOINT | Marks a point in a transaction. |
| ROLLBACK TO SAVEPOINT | Reverses changes after a savepoint. |

Transaction control should normally be managed by the calling program so that related operations can succeed or fail together.

### Screenshot 10: Transaction Management

This screenshot shows the savepoint, rollback and transaction verification tests.

![Transaction Management](<Screenshot 2026-12-06 115449.png>)

---

# 5. EXCEPTION HANDLING

Exception handling helps RentGuard respond to errors clearly.

Examples of Oracle exceptions include:

| Exception | Meaning |
|---|---|
| NO_DATA_FOUND | Requested record does not exist. |
| TOO_MANY_ROWS | Query returned more than one row unexpectedly. |
| DUP_VAL_ON_INDEX | Duplicate value found. |
| VALUE_ERROR | Invalid value or conversion. |
| ZERO_DIVIDE | Division by zero. |
| OTHERS | Other unexpected errors. |

Business-rule errors can also be raised using `RAISE_APPLICATION_ERROR`.

### Screenshot 11: Exception Handling

This screenshot shows the exception-handling implementation and test results.

![ Exception Handling](<Screenshot 2026-12-06 115628.png>)



---

# 6. TESTING AND VALIDATION

RentGuard uses three main testing categories.

## 6.1 Normal Input Testing

Checks that valid operations work correctly.

Examples:
- Creating a lease.
- Generating an invoice.
- Recording a payment.
- Calculating tenant balances.
- Calculating late fees.

## 6.2 Edge-Case Testing

Checks unusual but possible situations.

Examples:
- Tenant with no outstanding balance.
- Invoice with no payments.
- Exact payment of an invoice.
- Property with no occupied units.
- Late fee at the grace-period boundary.

## 6.3 Invalid Input Testing

Checks that incorrect inputs are rejected.

Examples:
- Nonexistent tenant ID.
- Invalid lease ID.
- Negative payment amount.
- Invalid lease dates.
- Nonexistent invoice ID.

## 6.4 Test Results

Each test should record:

| Field | Description |
|---|---|
| Test ID | Unique test reference. |
| Object tested | Procedure, function or package. |
| Category | Normal, edge case or invalid. |
| Input | Values supplied. |
| Expected result | Expected output or error. |
| Actual result | Actual Oracle result. |
| Status | PASS or FAIL. |

The test scripts and results are stored in the `tests/` directory.

### Screenshot 12: Final Testing Results

This screenshot shows the results of the RentGuard testing activities.

![Final Testing Results](<Screenshot 2026-12-06 115812.png>)

---

# 7. DESIGN QUESTIONS

## Question 1: Why should business logic live in the database?

Database procedures and functions centralize business rules, reduce duplicated code and allow multiple applications to use the same logic.

## Question 2: How can code handle column changes?

Oracle `%TYPE` and `%ROWTYPE` can be used to declare variables based on existing table columns and row structures.

Example:

```sql
V_INVOICE_ID RENT_INVOICE.INVOICE_ID%TYPE;
V_INVOICE RENT_INVOICE%ROWTYPE;
```

## Question 3: How are changing business values managed?

RentGuard stores late-fee settings in `LATE_FEE_RULE`. This allows administrators to change grace periods and fee percentages without rewriting the late-fee function.

## Question 4: How are errors handled?

Predefined Oracle exceptions and user-defined exceptions help identify errors. `RAISE_APPLICATION_ERROR` can provide meaningful business error messages.

## Question 5: Where should COMMIT happen?

The calling program should normally control COMMIT and ROLLBACK so related database operations can be managed as one transaction.

## Question 6: What do analytical results tell management?

The queries help management compare landlord income, monitor monthly billing, review tenant payments and identify properties with low occupancy.

## Question 7: How is successful compilation verified?

`USER_OBJECTS` checks object status, while `USER_ERRORS` displays compilation errors.

## Question 8: Why use naming conventions?

Consistent prefixes make procedures, functions, packages, cursors, parameters and variables easier to identify and maintain.

| Element | Convention | Example |
|---|---|---|
| Procedure | PR_ | PR_CREATE_LEASE |
| Function | FN_ | FN_GET_TENANT_BALANCE |
| Package | Descriptive name | RENT_PKG |
| Cursor | CUR_ | CUR_UNPAID_INVOICES |
| Exception | EX_ | EX_INVALID_PAYMENT |
| Parameter | P_ | P_TENANT_ID |
| Variable | V_ | V_INVOICE_ID |
| Constant | C_ | C_DEFAULT_GRACE_DAYS |


# 9. CONCLUSION

Phase V implements RentGuard business logic using Oracle PL/SQL.

The project includes stored procedures, functions, a package, cursor and bulk processing, analytical queries, exception handling and transaction management.

Testing, screenshots and documentation provide evidence of the implementation and its results.