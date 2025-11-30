📊 Employee HR Analytics — SQL Project

A complete end-to-end Human Resources (HR) analytics project built using MySQL, focused on employee performance, salary insights, attendance trends, and department-level analytics.

This project simulates a real-world HR database and performs 20+ analytics queries that HR teams typically use for workforce planning, performance evaluation, salary analysis, and operational decision-making.

🔥 Project Highlights

✔️ Created a fully structured HR database with 6 relational tables

✔️ Added realistic employee, salary, performance & attendance data

✔️ Performed 20+ advanced SQL analytics queries

✔️ Used window functions, joins, aggregations, date functions

✔️ Identified key insights across departments, salaries, performance & attendance

✔️ Organized all SQL scripts neatly for reproducibility

🗂️ Project Structure
employee-hr-sql/
├── create_tables.sql      # All CREATE TABLE statements
├── insert_data.sql        # Dataset for all tables
├── queries.sql            # 20+ HR analytics queries
└── README.md              # Documentation

🛠️ Tech Stack

MySQL 8.0

MySQL Workbench

VS Code

SQL (Joins, Window Functions, Aggregation, Subqueries)

🏗️ Database Schema (Six Tables)

departments

roles

employees

salaries

attendance

performance

Each table is connected via foreign keys, forming a complete HR data model.

📥 1. How to Recreate the Database

Run the SQL script:

create_tables.sql

📦 2. Insert the Data

Run:

insert_data.sql


This will populate all 6 tables with realistic HR data, including expanded attendance for deeper analytics.

🔍 3. Run HR Analytics Queries

Use:

queries.sql


This file contains 20+ queries such as:

⭐ Employee Salary Insights

Department-wise salary spending

Average salary per job role

Highest paid employees

⭐ Performance Insights

Employees eligible for increment

Quarter-over-quarter performance change

Top performers who are underpaid

⭐ Attendance Insights

Monthly attendance summary

Employees with high absenteeism

Employees with both Present & Absent in a month

⭐ Company-wide Metrics

Total employees

Total departments

Company average performance

Total salary expenditure

📈 Sample Insights (from actual results)

Engineering has the highest salary expenditure.

EMP012 (Rahul Kumar) is among the top performers with rating 4.5.

Several employees have a mix of Present + Absent, showing real attendance variations.

Underpaid top performers can be identified for salary revision.

📄 Use Cases

HR analytics dashboards

Workforce planning

Performance evaluation

Salary benchmarking

Attendance monitoring

🙋‍♀️ Author

Mohita Jangid
BCA (Final Year) — Data Science
Aspiring Data Analyst | SQL • Python • Power BI