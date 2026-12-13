/*
 Student: Ndayisenga Kevin | ID: 29397 | Group: C
 Project: RentGuard Rwanda - Rental Billing and Rent Arrears Tracker
 Phase IV
 NOTE: Draft reconstructed from the supplied logical data dictionary and CSV.
 Confirm physical column names, datatypes, existing constraint names, and tablespace
 against your Oracle schema before executing. These scripts are for documentation/
 reproducibility and are not proof that the commands were previously executed.
*/

-- Supplemental validation constraints. Run only if equivalent checks do not
-- already exist; duplicate constraints must not be added to an existing schema.
ALTER TABLE PROPERTY ADD CONSTRAINT CK_PROPERTY_TOTAL_FLOORS
  CHECK (TOTAL_FLOORS IS NULL OR TOTAL_FLOORS >= 0);
ALTER TABLE UNIT ADD CONSTRAINT CK_UNIT_BHK CHECK (BHK > 0);
ALTER TABLE UNIT ADD CONSTRAINT CK_UNIT_BATHROOMS CHECK (BATHROOMS > 0);
ALTER TABLE UNIT ADD CONSTRAINT CK_UNIT_SIZE CHECK (SIZE_SQFT > 0);
ALTER TABLE UNIT ADD CONSTRAINT CK_UNIT_RENT CHECK (MONTHLY_RENT_RWF >= 0);
ALTER TABLE LEASE ADD CONSTRAINT CK_LEASE_DATES CHECK (END_DATE >= START_DATE);
ALTER TABLE LEASE ADD CONSTRAINT CK_LEASE_STATUS CHECK (STATUS IN ('ACTIVE','ENDED'));
ALTER TABLE LATE_FEE_RULE ADD CONSTRAINT CK_LATE_FEE_GRACE CHECK (GRACE_DAYS >= 0);
ALTER TABLE LATE_FEE_RULE ADD CONSTRAINT CK_LATE_FEE_PERCENT CHECK (FEE_PERCENT >= 0);
ALTER TABLE RENT_INVOICE ADD CONSTRAINT CK_INVOICE_AMOUNTS
  CHECK (AMOUNT_DUE >= 0 AND LATE_FEE >= 0);
ALTER TABLE PAYMENT ADD CONSTRAINT CK_PAYMENT_AMOUNT CHECK (AMOUNT > 0);
ALTER TABLE ARREARS_ALERT ADD CONSTRAINT CK_ALERT_IS_READ CHECK (IS_READ IN ('Y','N'));

-- Confirm all constraints are enabled and validated.
SELECT CONSTRAINT_NAME, TABLE_NAME, CONSTRAINT_TYPE, STATUS, VALIDATED
FROM USER_CONSTRAINTS
ORDER BY TABLE_NAME, CONSTRAINT_TYPE, CONSTRAINT_NAME;
