# 🏥 Hospital Management System using MySQL

<p align="center">
  <b>A Database Management Project using SQL and MySQL Workbench</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Database-MySQL-blue?style=for-the-badge&logo=mysql" />
  <img src="https://img.shields.io/badge/Language-SQL-orange?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Tool-MySQL%20Workbench-lightgrey?style=for-the-badge" />
  <img src="https://img.shields.io/badge/Project-Hospital%20Management-green?style=for-the-badge" />
</p>

---

## 📌 About the Project

The **Hospital Management System** is a database management project developed using **MySQL**. It is designed to store, organize and manage important hospital-related information in a structured way.

Hospitals handle different types of information every day, including patient details, doctor information, appointments, medical records, billing and departments. Managing this information manually can become difficult.

This project demonstrates how a relational database can be used to maintain hospital records and retrieve useful information through SQL queries.

The project covers basic and advanced SQL concepts, starting from database creation and CRUD operations to joins, subqueries, aggregate functions, window functions and conditional statements.

## 🎯 Project Objectives

The main objectives of this project are:

- To create a structured database for hospital management.
- To maintain patient personal and registration details.
- To store doctor information and their specializations.
- To manage patient appointments and appointment status.
- To maintain medical records, diagnosis and prescriptions.
- To manage billing details and payment status.
- To organize doctors according to hospital departments.
- To establish relationships between different database tables.
- To perform data retrieval and analysis using SQL queries.
- To understand practical applications of SQL in a real-world database system.

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| MySQL | Database management |
| MySQL Workbench | Writing and executing SQL queries |
| SQL | Creating tables, managing records and retrieving data |

## 🗄️ Database Information

**Database Name:** `hospital_management`

The database consists of seven main tables.

### 1. Patients

Stores information about patients registered in the hospital.

| Column | Description |
|---|---|
| patient_id | Unique patient ID (Primary Key) |
| name | Patient name |
| dob | Date of birth |
| gender | Patient gender |
| phone_number | Contact number |
| email | Email address |
| address | Residential address |
| registration_date | Registration date |
| admission_date | Hospital admission date |
| discharge_date | Hospital discharge date |

### 2. Doctors

Stores details of doctors working in the hospital.

| Column | Description |
|---|---|
| doctor_id | Unique doctor ID (Primary Key) |
| name | Doctor name |
| specialization | Medical specialization |
| phone_number | Contact number |
| email | Email address |
| experience_years | Years of experience |
| consultation_fee | Doctor consultation fee |

### 3. Appointments

Maintains appointments booked by patients with doctors.

| Column | Description |
|---|---|
| appointment_id | Unique appointment ID (Primary Key) |
| patient_id | Patient reference (Foreign Key) |
| doctor_id | Doctor reference (Foreign Key) |
| appointment_date | Appointment date |
| status | Scheduled, Completed or Cancelled |

### 4. Medical_Records

Stores patient diagnosis and treatment information.

| Column | Description |
|---|---|
| record_id | Unique medical record ID (Primary Key) |
| patient_id | Patient reference (Foreign Key) |
| doctor_id | Doctor reference (Foreign Key) |
| diagnosis | Patient diagnosis |
| prescription | Prescribed medicines or treatment |
| treatment_date | Date of treatment |

### 5. Billing

Maintains invoices and payment information.

| Column | Description |
|---|---|
| invoice_id | Unique invoice ID (Primary Key) |
| patient_id | Patient reference (Foreign Key) |
| appointment_id | Appointment reference (Foreign Key) |
| amount | Invoice amount |
| payment_status | Paid, Pending or Cancelled |
| payment_date | Payment date |

### 6. Departments

Stores hospital department details.

| Column | Description |
|---|---|
| department_id | Unique department ID (Primary Key) |
| department_name | Department name |
| location | Department floor or location |

### 7. Doctor_Department

Connects doctors with their respective departments.

| Column | Description |
|---|---|
| doctor_id | Doctor reference (Foreign Key) |
| department_id | Department reference (Foreign Key) |

The combination of `doctor_id` and `department_id` acts as the composite primary key.

## 🔗 Database Relationships

The project uses Primary Keys (PK) and Foreign Keys (FK) to establish relationships between tables.

- Patients and Appointments: One patient can have multiple appointments.
- Doctors and Appointments: One doctor can handle multiple appointments.
- Patients and Medical_Records: A patient can have multiple medical records.
- Doctors and Medical_Records: A doctor can create multiple medical records.
- Patients and Billing: Billing records are connected to patients.
- Appointments and Billing: Billing records are connected to appointments.
- Doctors and Departments: Doctors are connected to departments through the Doctor_Department mapping table.

These relationships help maintain data consistency and reduce unnecessary duplication.

## 📚 SQL Tasks and Concepts Implemented

This project includes 12 tasks covering different SQL concepts.

### Task 1 – CRUD Operations

- Insert new patient, doctor and appointment records.
- Update patient address details.
- Delete cancelled appointments older than six months.
- Retrieve records using SELECT statements.

**Concepts:** INSERT, UPDATE, DELETE, SELECT.

### Task 2 – SQL Clauses

- Find patients registered within the last year.
- Display the top five highest-paying patients.
- Find doctors with consultation fees above ₹1,000.

**Concepts:** WHERE, GROUP BY, HAVING, ORDER BY, LIMIT.

### Task 3 – SQL Operators

- Find scheduled appointments for a particular doctor.
- Find doctors specializing in Cardiology or Neurology.
- Find patients who have not visited within the past year.

**Concepts:** AND, OR, NOT, IN.

### Task 4 – Sorting and Grouping

- Sort doctors according to their specialization.
- Count the number of patients assigned to each doctor.
- Calculate department-wise revenue.

**Concepts:** ORDER BY, GROUP BY, COUNT, SUM.

### Task 5 – Aggregate Functions

- Calculate total hospital revenue.
- Find the most visited doctor.
- Calculate average consultation fees.
- Find maximum and minimum consultation fees.

**Concepts:** SUM, AVG, MAX, MIN, COUNT.

### Task 6 – Primary and Foreign Keys

- Establish relationships between medical records, patients and doctors.
- Connect billing records with appointments.
- Verify table relationships.

**Concepts:** PRIMARY KEY, FOREIGN KEY, REFERENCES.

### Task 7 – SQL Joins

- Display doctors with their department names.
- Display all patients and their completed appointments.
- Find appointments without payments.
- Find patients who have never booked an appointment.

**Concepts:** INNER JOIN, LEFT JOIN, RIGHT JOIN and FULL OUTER JOIN using UNION.

### Task 8 – Subqueries

- Find doctors who handled more than 50 patients.
- Find the patient who spent the most on treatments.
- Find appointments handled by Dermatology specialists.

**Concepts:** Nested Queries, IN, GROUP BY, HAVING.

### Task 9 – Date and Time Functions

- Extract the month from appointment dates.
- Calculate hospital stay duration.
- Display treatment dates in DD-MM-YYYY format.

**Concepts:** MONTH, YEAR, DATEDIFF, DATE_FORMAT.

### Task 10 – String Functions

- Convert patient names into uppercase.
- Remove extra spaces from doctor names.
- Handle missing phone numbers.

**Concepts:** UPPER, TRIM, COALESCE.

### Task 11 – Window Functions

- Rank doctors according to the number of patients treated.
- Calculate cumulative monthly revenue.
- Display the running total of appointments.

**Concepts:** RANK(), SUM() OVER(), COUNT() OVER().

### Task 12 – CASE Expressions

- Categorize patients based on the number of medical records.
- Classify doctors according to their years of experience.

**Concepts:** CASE, WHEN, THEN, ELSE.

## 📂 Project Structure

```text
Hospital-Management-System/
│
├── hospital_management.sql
│
└── README.md
```

## ⚙️ How to Run the Project

Follow these steps to execute the project:

1. Install MySQL Server and MySQL Workbench.
2. Clone or download this GitHub repository.
3. Open MySQL Workbench.
4. Connect to your MySQL server.
5. Open the `hospital_management.sql` file.
6. Execute the SQL statements.
7. Check the database and tables using `SHOW TABLES`.
8. Execute individual queries to view the results.

**Note:** The SQL file is intended to create the database and its tables with sample records. Run it on a fresh setup to avoid duplicate database or primary-key errors. Window functions require MySQL 8.0 or later.

## 📊 Expected Project Outcomes

After completing this project, the database can be used to:

- Maintain organized patient and doctor information.
- Track appointments and their statuses.
- Store medical records and treatment details.
- Manage invoices and payment information.
- View department-wise revenue.
- Identify patient and doctor information using SQL queries.
- Perform basic database analysis using aggregate and window functions.

## 🎓 Learning Outcomes

While developing this project, I gained practical knowledge of:

- Database creation and table management.
- Data insertion, updating and deletion.
- Primary and foreign key relationships.
- SQL filtering, sorting and grouping.
- Aggregate functions and joins.
- Subqueries and nested queries.
- Date and string manipulation functions.
- Window functions and CASE expressions.
- Working with MySQL Workbench.

## 📸 Project Screenshots

This section presents the screenshots of the Hospital Management System project executed using MySQL Workbench. Each screenshot demonstrates the SQL queries performed during the project along with their respective output results.

### 1. Database Structure
Displays all the tables created in the Hospital Management System database, showing the overall database structure.

![Database Structure](Screenshots/Database_Structure.png)

### 2. Patient Records
Displays the patient information stored in the database, including patient IDs, names, contact details, addresses, and registration dates.

![Patient Records](Screenshots/Patient_Records.png)

### 3. Doctor and Department JOIN
Demonstrates the use of INNER JOIN to combine doctor details with department information and identify the department associated with each doctor.

![Doctor Department Join](Screenshots/Doctor_Department_Join.png)

### 4. Data Filtering
Demonstrates the use of the WHERE clause to retrieve patient records based on registration dates and ORDER BY to arrange the results.

![Data Filtering](Screenshots/Data_Filtering.png)

### 5. Grouping and Aggregation
Shows how GROUP BY and COUNT() are used to calculate the number of different patients associated with each doctor.

![Grouping Aggregation](Screenshots/Grouping_Aggregation.png)

### 6. SQL JOIN Operations
Demonstrates the use of LEFT JOIN to combine patient and appointment records. It also displays patients who do not have any appointments.

![SQL Joins](Screenshots/SQL_Joins.png)

### 7. Subqueries
Demonstrates the use of nested SQL queries to identify the patient with the highest total billing amount.

![Subqueries](Screenshots/Subqueries.png)

### 8. Date and String Functions
Demonstrates SQL functions such as UPPER() for converting patient names into uppercase and DATE_FORMAT() for displaying dates in a specified format.

![Date and String Functions](Screenshots/Date_String_Functions.png)

### 9. Advanced SQL Concepts
Demonstrates the use of CASE statements, COUNT(), and LEFT JOIN to classify patients into different risk categories based on their medical records.

![Advanced SQL](Screenshots/Advanced_SQL.png)

---

These screenshots provide evidence of the SQL queries executed and their corresponding outputs, covering the major database operations and concepts implemented in this project.

## ⭐ Conclusion

The Hospital Management System project helped me understand how relational databases are designed and used to manage real-world information.

By completing this project, I gained hands-on experience with MySQL and learned how different SQL concepts work together to store, retrieve, update and analyze data.

This project represents my practical learning and understanding of database management using SQL.

---

<p align="center">
  <b>⭐ Thank you for visiting my project! ⭐</b>
</p>
