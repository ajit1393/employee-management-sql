-- queries.sql

-- 1. List all employees
SELECT * FROM employees;

-- 2. Show employee names with department names
SELECT e.first_name, e.last_name, d.dept_name
FROM employees e
JOIN departments d ON e.department = d.dept_id;

-- 3. Count of employees per department
SELECT d.dept_name, COUNT(e.id) AS total_employees
FROM departments d
LEFT JOIN employees e ON d.dept_id = e.department
GROUP BY d.dept_name;

-- 4. List projects and their corresponding department names
SELECT p.project_name, d.dept_name
FROM projects p
JOIN departments d ON p.dept_id = d.dept_id;

-- 5. Display attendance for all employees on a specific date
SELECT e.first_name, e.last_name, a.date, a.status
FROM employees e
JOIN attendance a ON e.id = a.emp_id
WHERE a.date = '2023-08-01';