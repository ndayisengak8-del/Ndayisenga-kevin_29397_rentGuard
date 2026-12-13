# Innovation - Smart Automation + RentGuard web app

**Student:** Ndayisenga Kevin · **ID:** 29397 · **Group:** C · **PDB:** `C_29397_KEVIN_RENTGUARD_DB`

## What it does
In Phase 0 I chose **Smart Automation** (DBMS_SCHEDULER). It is built as proposed, and I added a small web app so a landlord can see and use the data outside SQL Developer.

| Part | Tool | What it does |
|---|---|---|
| Nightly job `RG_NIGHTLY_ARREARS_JOB` (01:00 daily) | DBMS_SCHEDULER + `PR_NIGHTLY_ARREARS_CHECK` | Updates late fees with `FN_CALC_LATE_FEE`, then calls `RENT_PKG.PR_PROCESS_ARREARS` to create arrears alerts (no duplicates). Logs each run in `JOB_RUN_LOG`. |
| Monthly job `RG_MONTHLY_REPORT_JOB` (1st of month, 02:00) | DBMS_SCHEDULER + `PR_MONTHLY_ARREARS_REPORT` | Writes one row per landlord into `ARREARS_MONTHLY_REPORT` (billed, collected, outstanding). |
| Web app `app/rentguard_app.py` | Python 3 · Flask · python-oracledb (thin mode) | Dashboard of overdue invoices, alerts, job runs and the audit log; a form that calls `PR_RECORD_PAYMENT`; a button that runs the nightly check; a tenant search. |

"Overdue" is derived (unpaid and past due date, view `VW_OVERDUE_INVOICES`) instead of a new invoice status, because `PR_SYNC_INVOICE_STATUS` only knows `PAID`/`UNPAID`.

## Security
- The app logs in as **RENTGUARD_APP**: `CREATE SESSION`, `SELECT` on a few views/tables and `EXECUTE` on two procedures. It has **no INSERT/UPDATE/DELETE** on any table, so it can only change data through PL/SQL.
- The Phase VI weekday/holiday triggers still fire. A payment made on a weekday is refused with `ORA-20061` and the attempt is written to `AUDIT_LOG` as `DENIED` (autonomous transaction).
- Every query uses **bind variables** (`:q`, `:n`); `callproc` passes parameters separately. Typing `Kevin' OR '1'='1` into the search is treated as plain text.
- The scheduled job catches `ORA-20061` and logs `DENIED_BY_RULE` in `JOB_RUN_LOG` instead of bypassing the rule.
- No password is stored in the code. Credentials come from environment variables (`app/.env.example` has placeholders only).

## Tool versions
Oracle Database (the version running your PDB - check with `SELECT banner FROM v$version;`), Python 3.10+, Flask 3.x, python-oracledb 2.x. *(Write the exact versions you used here.)*

## How to run
1. In SQL Developer connect as `KEVIN_ADMIN` to the service `c_29397_kevin_rentguard_db` and run, in order:
   `sql/01_job_run_log.sql` → `sql/02_automation_procedures.sql` → `sql/03_create_scheduler_jobs.sql` → `sql/05_app_user.sql` (replace `<your_password>`).
2. Test the jobs on demand with `sql/04_run_and_monitor.sql`.
3. Start the app:
   ```bash
   cd innovation/app
   pip install -r requirements.txt
   export RG_DB_USER=RENTGUARD_APP
   export RG_DB_PASSWORD=<your_password>
   export RG_DB_DSN=localhost:1521/c_29397_kevin_rentguard_db
   python rentguard_app.py        # open http://127.0.0.1:5000
   ```
   (Windows PowerShell: `$env:RG_DB_USER="RENTGUARD_APP"` etc.)
4. Demo: open the dashboard (header shows the PDB name) → record a payment → open the audit log table on the page. On a weekday you will see the `ORA-20061` message and a `DENIED` audit row.

## Screenshots
See `screenshots/` (list of required images in `screenshots/README.md`).
