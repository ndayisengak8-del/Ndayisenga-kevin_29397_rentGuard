# RentGuard Rwanda: Rental Billing and Rent Arrears Tracker

## Phase I – Business Process Modeling

### 1. Introduction

RentGuard Rwanda is a rental property management database project designed to help landlords and property managers manage rent billing, track tenant payments, monitor outstanding balances and identify overdue rent.

Before designing the database, it is important to understand how the rental management process works. This phase focuses on modeling one important business process to show how different users and the system perform their activities.

### 2. Selected Business Process

The selected business process is **Monthly Rent Billing and Payment Tracking**.

This process explains how RentGuard manages monthly rent payments, from creating rent invoices to recording payments and identifying tenants who have not paid on time.

The process includes the following activities:

- Retrieving active lease and tenant information.
- Creating monthly rent invoices.
- Recording payments received from tenants.
- Updating payment records and outstanding balances.
- Checking for overdue rent.
- Creating arrears alerts for unpaid rent.
- Helping landlords and property managers follow up on outstanding payments.

### 3. Actors and Their Responsibilities

The business process involves four main actors:

**1. Landlord / Property Manager**
- Maintains property, unit and tenant information.
- Records rent payments received from tenants.
- Reviews payment records and outstanding balances.
- Follows up with tenants who have unpaid rent.

**2. Tenant**
- Receives information about the monthly rent amount and payment due date.
- Makes rent payments through the agreed payment channel.

**3. RentGuard System (Oracle Database and PL/SQL)**
- Retrieves active lease and tenant information.
- Creates monthly rent invoices.
- Validates payment information.
- Calculates paid amounts and outstanding balances.
- Updates invoice and payment records.

**4. Scheduled Database Job**
- Checks invoices that remain unpaid after their due dates.
- Applies late fees where applicable.
- Creates arrears alerts for overdue payments.

### 4. Modeling Tool

The business process diagram was created using **diagrams.net (draw.io)**.

### 5. Published Business Process Diagram

The published diagram can be accessed using the following Google Drive link:

**[View RentGuard Rwanda Business Process Diagram](https://drive.google.com/file/d/1-_YlF8Zsu_Lkh7CbX-r9QmnmB38mmyf0/view?usp=sharing)**


### 6. Supporting Documents

The following documents support this phase:

- **Business Process Diagram:** `docs/business_process/business_process_diagram.pdf`
- **Business Process Explanation:** `docs/business_process/business_process_explanation.pdf`

The diagram PDF provides a visual representation of the process, while the explanation document describes the activities, actors and decisions involved.


### 7. Conclusion

Phase I helps establish a clear understanding of how monthly rent billing and payment tracking work in RentGuard Rwanda. The business process model identifies the main actors, their responsibilities, activities and decisions.

This understanding will guide the next stages of database design and implementation, ensuring that the database supports the actual needs of landlords, property managers and tenants.