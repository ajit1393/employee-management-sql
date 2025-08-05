# Employee-Management-sql
A simple Employee Management project using MySQL. Includes schema, data, and practice queries for joins and data cleaning.

# Employee Management SQL Project

This project demonstrates the use of SQL to manage employee data. It includes schema creation, data insertion, and sample queries using JOINs and data cleaning operations.

## 📁 Files
- `schema.sql`: Table creation for Employees, Departments, Projects, and Attendance
- `data.sql`: Sample data insertions (18 employees and related departments/projects)
- `queries.sql`: Practice questions and JOIN examples

## 📌 Topics Covered
- Table creation
- SQL INSERT operations
- INNER JOIN, LEFT JOIN
- Data cleaning using string functions
- Filtering and aggregating

## ✅ How to Use
1. Import `schema.sql` to create tables
2. Run `data.sql` to insert sample data
3. Practice queries using `queries.sql`

## 🧠 Sample Queries
```sql
-- Display employee name with department name
SELECT e.first_name, d.dept_name
FROM employees e
JOIN departments d ON e.department = d.dept_id;
🔧 Tech Used
MySQL 8.x

Git/GitHub

🙋‍♂️ Author
Ajit Khandale
