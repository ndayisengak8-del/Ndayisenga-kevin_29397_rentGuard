-- ============================================================
-- Name    : Ndayisenga Kevin
-- Student : 29397
-- Group   : A   (<-- change to your real group: A, B, C or D)
-- Project : RentGuard Rwanda
-- Course  : INSY 8311 - Database Development with PL/SQL
-- ============================================================
-- Script 04 : Task 4 - Archive logging
-- Run as  : SYSDBA in the CDB root

-- WHY ARCHIVE LOGGING CANNOT BE ENABLED FOR A SINGLE PDB:
-- Archive logging is based on the redo log. All PDBs in a CDB share ONE set of
-- redo log files and ONE instance, and the archiver process (ARCn) archives
-- those shared redo logs for the whole container. So ARCHIVELOG mode is a
-- CDB-level setting, and changing it needs SYSDBA and a restart of the entire CDB.

-- 1) Check the current mode (SAFE on the shared lab server - take a screenshot)
SELECT name, log_mode FROM v$database;
ARCHIVE LOG LIST

-- 2) ENABLE ARCHIVELOG - ONLY ON YOUR OWN LOCAL INSTALLATION!
--    DO NOT run these lines on the shared lab server.
--    (Uncomment only on your laptop.)
-- SHUTDOWN IMMEDIATE
-- STARTUP MOUNT
-- ALTER DATABASE ARCHIVELOG;
-- ALTER DATABASE OPEN;
-- ALTER PLUGGABLE DATABASE ALL OPEN;
-- SELECT log_mode FROM v$database;   -- should now say ARCHIVELOG
