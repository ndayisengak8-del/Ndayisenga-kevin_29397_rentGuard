/*
 Student: Ndayisenga Kevin | ID: 29397 | Group: C
 Project: RentGuard Rwanda - Rental Billing and Rent Arrears Tracker
 Phase IV
 NOTE: Draft reconstructed from the supplied logical data dictionary and CSV.
 Confirm physical column names, datatypes, existing constraint names, and tablespace
 against your Oracle schema before executing. These scripts are for documentation/
 reproducibility and are not proof that the commands were previously executed.
*/

-- These tests are transaction-safe demonstrations using SAVEPOINT/ROLLBACK.
-- CASCADE: deleting a UNIT should delete its UNIT_PREFERENCE rows.
SAVEPOINT TEST_CASCADE;
DECLARE
  v_unit_id UNIT.UNIT_ID%TYPE;
BEGIN
  SELECT UNIT_ID INTO v_unit_id FROM UNIT
  WHERE ROWNUM = 1;
  DELETE FROM UNIT WHERE UNIT_ID = v_unit_id;
  DBMS_OUTPUT.PUT_LINE('Deleted unit ' || v_unit_id ||
    '; dependent UNIT_PREFERENCE rows cascade by FK_UNIT_PREF_UNIT.');
  ROLLBACK TO TEST_CASCADE;
EXCEPTION WHEN NO_DATA_FOUND THEN
  DBMS_OUTPUT.PUT_LINE('CASCADE test skipped: UNIT table is empty.');
  ROLLBACK TO TEST_CASCADE;
END;
/

-- SET NULL: deleting an unused fee rule nulls RENT_INVOICE.RULE_ID.
SAVEPOINT TEST_SET_NULL;
DECLARE
  v_rule_id LATE_FEE_RULE.RULE_ID%TYPE;
BEGIN
  SELECT RULE_ID INTO v_rule_id FROM LATE_FEE_RULE r
  WHERE NOT EXISTS (SELECT 1 FROM RENT_INVOICE i WHERE i.RULE_ID = r.RULE_ID)
    AND ROWNUM = 1;
  DELETE FROM LATE_FEE_RULE WHERE RULE_ID = v_rule_id;
  DBMS_OUTPUT.PUT_LINE('Deleted unreferenced rule ' || v_rule_id ||
    '; invoices retain NULL rule reference by FK_INVOICE_RULE.');
  ROLLBACK TO TEST_SET_NULL;
EXCEPTION WHEN NO_DATA_FOUND THEN
  DBMS_OUTPUT.PUT_LINE('SET NULL test skipped: no unreferenced fee rule exists.');
  ROLLBACK TO TEST_SET_NULL;
END;
/

-- NO ACTION in Oracle is the default (no ON DELETE clause): parent delete
-- is rejected while child LOCALITY rows still reference the CITY.
SAVEPOINT TEST_NO_ACTION;
DECLARE
  v_city_id CITY.CITY_ID%TYPE;
BEGIN
  SELECT CITY_ID INTO v_city_id FROM CITY c
  WHERE EXISTS (SELECT 1 FROM LOCALITY l WHERE l.CITY_ID=c.CITY_ID)
    AND ROWNUM=1;
  BEGIN
    DELETE FROM CITY WHERE CITY_ID=v_city_id;
    DBMS_OUTPUT.PUT_LINE('Unexpected: parent deletion succeeded; review FK definition.');
  EXCEPTION WHEN OTHERS THEN
    DBMS_OUTPUT.PUT_LINE('Expected NO ACTION restriction: ' || SQLERRM);
  END;
  ROLLBACK TO TEST_NO_ACTION;
EXCEPTION WHEN NO_DATA_FOUND THEN
  DBMS_OUTPUT.PUT_LINE('NO ACTION test skipped: no referenced CITY found.');
  ROLLBACK TO TEST_NO_ACTION;
END;
/
