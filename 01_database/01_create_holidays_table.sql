-- Student: Ndayisenga Kevin
-- Student ID: 29397
-- Group: C
-- Project: RentGuard Rwanda
-- Phase VI | Purpose: Create the public holidays table.
-- Confirm this table does not already exist before running.

CREATE TABLE HOLIDAYS (
    HOLIDAY_ID   NUMBER CONSTRAINT PK_HOLIDAYS PRIMARY KEY,
    HOLIDAY_NAME VARCHAR2(100) NOT NULL,
    HOLIDAY_DATE DATE NOT NULL,
    CONSTRAINT UQ_HOLIDAYS_DATE UNIQUE (HOLIDAY_DATE)
);
