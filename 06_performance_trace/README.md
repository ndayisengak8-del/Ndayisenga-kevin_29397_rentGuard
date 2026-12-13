# RentGuard Rwanda – Performance Trace

**Student Name:** Ndayisenga Kevin  
**Student ID:** 29397  
**Group:** C  
**Course:** INSY 8311  
**Project:** RentGuard Rwanda  

## 1. Purpose

This folder contains the performance tracing results for two different database transactions using Oracle SQL Trace and TKPROF.

The purpose is to examine how Oracle processes SQL statements by comparing parsing, execution, fetching, CPU time, elapsed time, and database activity.

## 2. Tools Used

- **Oracle SQL Developer:** Used to execute the SQL transactions.
- **Oracle SQL Trace:** Used to collect database performance information.
- **TKPROF:** Used to format the trace files into readable performance reports.

## 3. Transactions Tested

### Transaction 1: INSERT

The first transaction inserted one test record into `RG_TRACE_TEST`.

```sql
INSERT INTO RG_TRACE_TEST
    (TEST_ID, DESCRIPTION, AMOUNT)
VALUES
    (1, 'First performance test', 5000);

COMMIT;
```

**TKPROF output:** `RG_DML_TRACE1.prf`

### Transaction 2: UPDATE

The second transaction updated the amount of the inserted record.

```sql
UPDATE RG_TRACE_TEST
SET AMOUNT = 8000
WHERE TEST_ID = 1;

COMMIT;
```

**TKPROF output:** `RG_DML_TRACE2.prf`

## 4. Performance Comparison

| Measurement | INSERT | UPDATE |
|---|---:|---:|
| Parse count | 1 | 1 |
| Execute count | 1 | 1 |
| Fetch count | 0 | 0 |
| Rows processed | 1 | 1 |
| CPU time | 0.02 sec | 0.00 sec |
| Elapsed time | 0.03 sec | 0.00 sec |
| Disk reads | 7 | 0 |
| Consistent reads (Query) | 12 | 1 |
| Current mode reads | 96 | 3 |

## 5. Explanation

Both transactions successfully processed one row.

The INSERT transaction used more CPU time, elapsed time, disk reads, and database reads than the UPDATE transaction in this test.

The UPDATE transaction showed lower resource usage in the captured results.

These measurements come from two small test transactions. They do not prove that UPDATE operations are always faster than INSERT operations.

## 6. Files in This Folder

The formatted TKPROF reports are stored in the project's `trace/` folder:

- `RG_DML_TRACE1.prf` – INSERT transaction report.
- `RG_DML_TRACE2.prf` – UPDATE transaction report.

Screenshots of the performance results are stored in:

- `screenshots/04_performance/INSERT_TKPROF.png`
- `screenshots/04_performance/UPDATE_TKPROF.png`

## 7. Conclusion

Oracle SQL Trace and TKPROF helped examine the performance of two different SQL transactions. The reports provided information about parsing, execution, fetching, CPU time, elapsed time, and database reads.

The results show that both transactions completed successfully, while the INSERT used more resources than the UPDATE in this particular test.