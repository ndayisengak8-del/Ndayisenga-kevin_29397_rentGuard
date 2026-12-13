-- ============================================================
-- Name    : Ndayisenga Kevin
-- Student : 29397
-- Group   : c
-- Project : RentGuard Rwanda
-- Course  : INSY 8311 - Database Development with PL/SQL

ALTER SESSION SET CONTAINER = a_29397_kevin_rentguard_db;
SHOW CON_NAME

-- Data tablespace
CREATE TABLESPACE rentguard_data
  DATAFILE SIZE 100M
  AUTOEXTEND ON NEXT 10M MAXSIZE 1G;

-- Index tablespace
CREATE TABLESPACE rentguard_idx
  DATAFILE SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Temporary tablespace
CREATE TEMPORARY TABLESPACE rentguard_temp
  TEMPFILE SIZE 50M
  AUTOEXTEND ON NEXT 10M MAXSIZE 500M;

-- Defaults + unlimited quotas for the admin user
ALTER USER kevin_admin
  DEFAULT TABLESPACE   rentguard_data
  TEMPORARY TABLESPACE rentguard_temp
  QUOTA UNLIMITED ON rentguard_data
  QUOTA UNLIMITED ON rentguard_idx;
