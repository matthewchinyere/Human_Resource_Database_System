# HR Staff Management System (MySQL Template Pack)
This project Provides a ready-to-use HR database schema with a sample data and reporting queries.
It is designed for small businesses, HR managers, and analysts who want to manage staff records, attendance, payroll, and performance reviews.
## Features
- Employee Managment
- Attendace Tracking
- Performance Review
- Payroll System
- Leave Request

## Contents
- `schema/` → SQL schema (tables, relationships)
- `data/` → Sample data inserts
- `queries/` → Pre-built reporting queries
## Reporting Queries
Reporting queries include the following 
1. Queries that list all the employees with their department. for this query,
   sql join clause was use since two tables are involve in the query, which includes the employee table and the department table.
2. query that list the employees attendance summary for the month of march 2026. for this query join clause was use
   to achieve the result since two tables - the attendance table and the employee table were invlove in the query.
3. Top Performance by Department - This query list the employees who are performing well according to their department.
   Sql join clause were use since we are querrying two tables. the MAX function was use to calculate the employee score base on
   their department.
4. other queries includes pending leave and payroll report which calcute the employee net pay.
N/B the queries, the schema and the demo dataset are all included in the hr_management_db.sql file
while the ERD diagram is contained in the hr_db-erd.mwb file.

