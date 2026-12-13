# RentGuard – Phase III: Database Creation

## 1. Student and Project Information

Description  Details 

 Student Name : Kevin Ndayisenga 
 Student ID : 29397 
 Group :C 
 Project Name : RentGuard 
 Phase : III  Database Creation 


## 2. Project Description

RentGuard is a database-backed project designed to manage rental-related information and operations.

Phase III focuses on creating and configuring the Oracle Database environment required by the RentGuard application.

The main objective of this phase is to establish a properly configured Oracle Pluggable Database (PDB), create an administrative user, configure tablespaces, enable ARCHIVELOG mode, and configure the HTTPS port.



## 3. Database Configuration

### 3.1 Pluggable Database (PDB)

A dedicated Oracle Pluggable Database was created for the RentGuard project.

 Configuration : Value 

 PDB Name : C_29397_KEVIN_RENTGUARD_DB 

 Open Mode : READ WRITE

 State Persistence | SAVE STATE 

The `SAVE STATE` configuration ensures that the PDB automatically returns to its saved open state when the Container Database restarts.

### 3.2 Administrative User

An administrative database user was created to manage the RentGuard database.

 Configuration | Value 

 Username : KEVIN_ADMIN 
 Role : DBA 
 Default Tablespace : RENTGUARD_DATA 
 Temporary Tablespace : RENTGUARD_TEMP 
 Data Tablespace Quota : UNLIMITED 
 Index Tablespace Quota : UNLIMITED 

The user was granted the necessary database privileges and permissions to manage the project database.

### 3.3 Tablespaces

Three tablespaces were created to organize database storage.

| Tablespace | Type | Initial Size | Autoextend | Maximum Size |
|---|---|---:|---|---:|
| RENTGUARD_DATA | Permanent | 100 MB | YES | 1 GB |
| RENTGUARD_IDX | Permanent | 50 MB | YES | 500 MB |
| RENTGUARD_TEMP | Temporary | 50 MB | YES | 500 MB |

**Purpose of each tablespace:**

- **RENTGUARD_DATA:** Stores the main database tables and application data.
- **RENTGUARD_IDX:** Provides storage for database indexes to support efficient data retrieval.
- **RENTGUARD_TEMP:** Provides temporary storage for database operations such as sorting and other intermediate processing.

All tablespaces are configured with automatic storage extension.

### 3.4 ARCHIVELOG Mode

ARCHIVELOG mode was enabled at the Container Database (CDB) level.

Configuration details:

- Database: XE
- Container: CDB$ROOT
- Archive Log Mode: ARCHIVELOG
- Automatic Archival: Enabled

ARCHIVELOG mode allows Oracle Database to archive redo log files, supporting database recovery and backup operations.

### 3.5 HTTPS Port Configuration

The Oracle Database HTTPS port was configured using the Oracle XDB configuration package.

| Configuration | Value |

| HTTPS Port | 5597 |

| Configuration Package | DBMS_XDB_CONFIG |

| Procedure | SETHTTPSPORT |

The HTTPS port allows access to Oracle XML DB HTTPS services through the configured port.


### Description of SQL Files

| File | Description |
|---|---|
| 01_create_pdb.sql | Creates the RentGuard Pluggable Database and configures its open state. |
| 02_create_user.sql | Creates the KEVIN_ADMIN user and grants the required privileges. |
| 03_tablespaces.sql | Creates the data, index, and temporary tablespaces. |
| 04_archive_log.sql | Configures ARCHIVELOG mode and the HTTPS port. |
| 05_verify.sql | Contains SQL commands for checking the database configuration. |

The `screenshots` folder contains evidence of the database creation and configuration process.

---

## 5. Implementation Procedure

The database setup was organized into five main steps:

**Step 1: Create the Pluggable Database**

The RentGuard PDB was created with the name `C_29397_KEVIN_RENTGUARD_DB` and configured to open in READ WRITE mode.

![Created Pluggable Database](<Screenshot 2026-11-30 164551.png>)

**Step 2: Create the Administrative User**

The `KEVIN_ADMIN` user was created inside the RentGuard PDB and granted DBA privileges and the required tablespace quotas.
![Create the Administrative User](<Screenshot 2026-11-30 164953.png>)

**Step 3: Create Tablespaces**

Three tablespaces were created to separate application data, indexes, and temporary database operations.
![Create Tablespaces](<Screenshot 2026-11-30 165053.png>)

**Step 4: Configure ARCHIVELOG and HTTPS**

ARCHIVELOG mode was configured at the CDB level, and the Oracle HTTPS port was set to 5597.
![ Configure ARCHIVELOG and HTTPS](<Screenshot 2026-11-30 165157.png>)

**Step 5: Verify the Configuration**

SQL verification commands were executed to confirm that the database, user, tablespaces, and other configurations were correctly established.
![Verify the Configuration](<Screenshot 2026-12-05 100335.png>)
---

## 6. How to Execute the SQL Scripts

Connect to Oracle Database using an account with the necessary administrative privileges.

Execute the SQL scripts in the following order:

```sql
@database/setup/01_create_pdb.sql

@database/setup/02_create_user.sql

@database/setup/03_tablespaces.sql

@database/setup/04_archive_log.sql

@database/setup/05_verify.sql
```

**Important:** Execute each script in the appropriate container. PDB creation and ARCHIVELOG configuration require CDB-level administrative access, while the administrative user and PDB tablespaces must be created in the correct RentGuard PDB context.

ARCHIVELOG mode changes require the appropriate database restart procedure.

---

## 7. Database Verification

The following configurations should be checked after implementation:

- Confirm that the RentGuard PDB exists.
- Confirm that the PDB is open in READ WRITE mode.
- Confirm that the PDB saved state is configured.
- Confirm that the KEVIN_ADMIN user exists.
- Confirm that the DBA role and tablespace quotas are granted.
- Confirm that all three tablespaces exist with their expected sizes and storage settings.
- Confirm that the Container Database is running in ARCHIVELOG mode.
- Confirm that automatic archival is enabled.
- Confirm that the HTTPS port is configured to 5597.

The verification commands are provided in:

`database/setup/05_verify.sql`

---

## 8. Expected Outcome

At the end of Phase III, the RentGuard Oracle Database environment should be successfully created and configured.

The completed database setup provides:

1. A dedicated Pluggable Database for RentGuard.
2. An administrative user with the required privileges.
3. Separate tablespaces for data, indexes, and temporary operations.
4. ARCHIVELOG configuration for database recovery support.
5. An HTTPS port configured to 5597.
6. SQL verification scripts and screenshot evidence.

---

## 9. Conclusion

Phase III successfully establishes the database foundation for the RentGuard project.

The Oracle Database environment is organized to support data storage, database administration, and recovery operations. The configuration also provides a structured foundation for subsequent development phases of the RentGuard application.

**Project:** RentGuard  
**Student:** Kevin Ndayisenga  
**Student ID:** 29397  
**Group:** Group C