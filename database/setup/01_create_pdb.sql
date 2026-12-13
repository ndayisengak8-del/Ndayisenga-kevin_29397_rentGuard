/*
  Name: Ndayisenga Kevin
  Student ID: 29397
  Group: Group C
  Project: RentGuard
*/

ALTER SESSION SET CONTAINER = CDB$ROOT;

CREATE PLUGGABLE DATABASE c_29397_kevin_rentguard_db
  ADMIN USER kevin_admin IDENTIFIED BY kevin
  ROLES = (PDB_DBA)
  FILE_NAME_CONVERT = ('/pdbseed/', '/c_29397_kevin_rentguard_db/');

ALTER PLUGGABLE DATABASE c_29397_kevin_rentguard_db OPEN READ WRITE;
ALTER PLUGGABLE DATABASE c_29397_kevin_rentguard_db SAVE STATE;