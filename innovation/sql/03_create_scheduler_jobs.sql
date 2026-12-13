/*
Student Name : Ndayisenga Kevin
Student ID   : 29397
Group        : C
Project      : RentGuard Rwanda
Phase        : VII - Innovation (Smart Automation)
Purpose      : Create the two DBMS_SCHEDULER jobs (nightly + monthly).
*/
BEGIN
  DBMS_SCHEDULER.CREATE_JOB (
    job_name        => 'RG_NIGHTLY_ARREARS_JOB',
    job_type        => 'STORED_PROCEDURE',
    job_action      => 'PR_NIGHTLY_ARREARS_CHECK',
    repeat_interval => 'FREQ=DAILY;BYHOUR=1;BYMINUTE=0;BYSECOND=0',
    enabled         => TRUE,
    comments        => 'RentGuard: nightly late fees + arrears alerts');

  DBMS_SCHEDULER.CREATE_JOB (
    job_name        => 'RG_MONTHLY_REPORT_JOB',
    job_type        => 'STORED_PROCEDURE',
    job_action      => 'PR_MONTHLY_ARREARS_REPORT',
    repeat_interval => 'FREQ=MONTHLY;BYMONTHDAY=1;BYHOUR=2;BYMINUTE=0;BYSECOND=0',
    enabled         => TRUE,
    comments        => 'RentGuard: monthly arrears report');
END;
/
