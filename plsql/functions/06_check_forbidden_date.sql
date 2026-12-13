/*
Student Name : Ndayisenga Kevin
Student ID   : 29397
Group        : C
Project      : RentGuard Rwanda
Course       : INSY 8311
Phase        : VI
Purpose      : Check whether DML is allowed on a given date
*/

CREATE OR REPLACE FUNCTION CHECK_FORBIDDEN_DATE (
    P_DATE IN DATE
)
RETURN VARCHAR2
IS
    V_DAY_NUMBER NUMBER;
    V_HOLIDAY_COUNT NUMBER;
BEGIN
    -- Find the day of the week.
    -- Monday = 1, Tuesday = 2, ..., Sunday = 7.
    V_DAY_NUMBER := TRUNC(P_DATE) - TRUNC(P_DATE, 'IW') + 1;

    -- DML is forbidden from Monday to Friday.
    IF V_DAY_NUMBER BETWEEN 1 AND 5 THEN
        RETURN 'FORBIDDEN';
    END IF;

    -- Check whether the date is in the HOLIDAYS table.
    SELECT COUNT(*)
    INTO V_HOLIDAY_COUNT
    FROM HOLIDAYS
    WHERE TRUNC(HOLIDAY_DATE) = TRUNC(P_DATE);

    -- DML is also forbidden on a listed holiday.
    IF V_HOLIDAY_COUNT > 0 THEN
        RETURN 'FORBIDDEN';
    END IF;

    -- DML is allowed on other weekend days.
    RETURN 'ALLOWED';

END CHECK_FORBIDDEN_DATE;
/