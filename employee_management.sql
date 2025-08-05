USE employee_management;

-- Departments table
CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(50) NOT NULL,
    location VARCHAR(100),
    budget DECIMAL(12, 2)
    );
    
    -- Jobs table
CREATE TABLE jobs (
    job_id INT PRIMARY KEY AUTO_INCREMENT,
    job_title VARCHAR(100) NOT NULL,
    min_salary DECIMAL(10, 2),
    max_salary DECIMAL(10, 2)
);


-- Employees table
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20),
    hire_date DATE NOT NULL,
    job_id INT,
    salary DECIMAL(10, 2),
    manager_id INT,
    dept_id INT,
    FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
    FOREIGN KEY (manager_id) REFERENCES employees(emp_id)
    );
    
    
    -- Projects table
CREATE TABLE projects (
    project_id INT PRIMARY KEY AUTO_INCREMENT,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget DECIMAL(12, 2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Employee projects (junction table)
CREATE TABLE employee_projects (
    emp_id INT,
    project_id INT,
    hours_worked DECIMAL(5, 2),
    role VARCHAR(50),
    PRIMARY KEY (emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id),
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);


-- Salary history
CREATE TABLE salary_history (
    history_id INT PRIMARY KEY AUTO_INCREMENT,
    emp_id INT,
    old_salary DECIMAL(10, 2),
    new_salary DECIMAL(10, 2),
    change_date DATE,
    reason VARCHAR(200),
    FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);



-- Insert sample data
INSERT INTO departments (dept_name, location, budget) VALUES
('Executive', 'Floor 10', 1000000),
('HR', 'Floor 5', 500000),
('IT', 'Floor 7', 800000),
('Marketing', 'Floor 3', 600000),
('Sales', 'Floor 2', 700000),
('Finance', 'Floor 4', 550000);

INSERT INTO jobs (job_title, min_salary, max_salary) VALUES
('CEO', 200000, 500000),
('HR Manager', 60000, 90000),
('HR Associate', 40000, 55000),
('IT Manager', 80000, 120000),
('Software Developer', 60000, 100000),
('Marketing Manager', 70000, 110000),
('Sales Manager', 65000, 120000),
('Sales Representative', 40000, 80000),
('Accountant', 50000, 85000);

-- Insert employees (CEO first as they have no manager)
INSERT INTO employees (first_name, last_name, email, phone, hire_date, job_id, salary, manager_id, dept_id) VALUES
('John', 'Smith', 'john.smith@company.com', '555-1001', '2010-05-15', 1, 350000, NULL, 1),
('Sarah', 'Johnson', 'sarah.johnson@company.com', '555-1002', '2012-08-20', 2, 85000, 1, 2),
('Michael', 'Williams', 'michael.williams@company.com', '555-1003', '2013-03-10', 3, 50000, 2, 2),
('Emily', 'Brown', 'emily.brown@company.com', '555-1004', '2014-11-05', 4, 100000, 1, 3),
('David', 'Jones', 'david.jones@company.com', '555-1005', '2015-06-15', 5, 75000, 4, 3),
('Jessica', 'Miller', 'jessica.miller@company.com', '555-1006', '2016-09-22', 5, 80000, 4, 3),
('Robert', 'Davis', 'robert.davis@company.com', '555-1007', '2017-01-30', 6, 90000, 1, 4),
('Jennifer', 'Wilson', 'jennifer.wilson@company.com', '555-1008', '2018-04-12', 7, 95000, 1, 5),
('Thomas', 'Taylor', 'thomas.taylor@company.com', '555-1009', '2019-07-18', 8, 60000, 8, 5),
('Lisa', 'Anderson', 'lisa.anderson@company.com', '555-1010', '2020-02-25', 9, 65000, 1, 6);

INSERT INTO projects (project_name, start_date, end_date, budget, dept_id) VALUES
('CRM Implementation', '2023-01-15', '2023-06-30', 150000, 3),
('Website Redesign', '2023-03-01', '2023-08-15', 120000, 4),
('Employee Portal', '2023-02-10', '2023-05-20', 80000, 3),
('Sales Training Program', '2023-04-05', '2023-09-30', 50000, 5),
('Financial System Upgrade', '2023-05-01', NULL, 200000, 6);

INSERT INTO employee_projects (emp_id, project_id, hours_worked, role) VALUES
(4, 1, 120.5, 'Project Lead'),
(5, 1, 80.0, 'Developer'),
(6, 1, 60.0, 'Developer'),
(7, 2, 95.5, 'Project Lead'),
(4, 3, 45.0, 'Consultant'),
(5, 3, 110.0, 'Lead Developer'),
(8, 4, 75.0, 'Trainer'),
(9, 4, 60.0, 'Assistant'),
(10, 5, 50.0, 'Project Lead');

INSERT INTO salary_history (emp_id, old_salary, new_salary, change_date, reason) VALUES
(2, 80000, 85000, '2022-01-15', 'Annual raise'),
(3, 45000, 50000, '2022-01-15', 'Promotion'),
(4, 95000, 100000, '2022-06-20', 'Performance bonus'),
(5, 70000, 75000, '2022-01-15', 'Annual raise'),
(7, 85000, 90000, '2022-08-10', 'Market adjustment');

select * from employees;

-- List all employees with their departments:

SELECT e.first_name, e.last_name, d.dept_name
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id;

-- Show total salary budget by department:
SELECT d.dept_name, SUM(e.salary) AS total_salary
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
GROUP BY d.dept_name;

-- Show total salary budget by department:

select d.dept_name,sum(e.salary) as total_salary
from employees e
join departments d On e.dept_id=d.dept_id
group by d.dept_name;

-- Display first_name and last_name concatenated as full_name for all employees
select concat(first_name," " ,last_name) as full_name from employees;

select concat(first_name," " ,last_name) as full_name,email, phone, hire_date, job_id, salary, manager_id, dept_id  from employees;

-- Show employees hired between January 1, 2023 and December 31, 2023
select * from employees where hire_date between '2020-01-01' and '2023-12-31';

-- Display employees with salary greater than 80000, ordered by salary descending

select * from employees where salary>80000 order by salary desc;

-- Show employees from either IT or Sales departments
select * from employees;
select * from departments;

select * from employees e join departments d 
on e.dept_id=d.dept_id 
where d.dept_name in ('IT','Sales');

-- Find employees whose last_name contains 'son' (case insensitive)

select * from employees 
where last_name like '%son%';

-- Display employees where phone number is NULL

select * from employees where phone is null ;

-- Show employee names along with their department names

select e.first_name, e.last_name,d.dept_name
from employees e
join departments d
on e.dept_id=d.dept_id;

-- Display all departments including those with no employees

select d.dept_name,
count(e.emp_id) as number_of_employees
from  departments d 
left join employees e
on e.dept_id=d.dept_id
group by d.dept_name;

-- Show employee names alongside their manager's name
use employee_management;

select * from jobs ;
select * from employees;

SELECT 
    e.emp_id AS employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.salary AS employee_salary,
    m.emp_id AS manager_id,
    CONCAT(m.first_name, ' ', m.last_name) AS manager_name,
    m.salary AS manager_salary
FROM 
    employees e
LEFT JOIN 
    employees m ON e.manager_id = m.emp_id
ORDER BY 
    e.last_name, e.first_name ;
    
-- Calculate average, min, max salary per department

select * from departments;

select d.dept_name,
max(e.salary) as Max_Salary, 
min(e.salary) as Min_Salary,
Avg(e.salary) as AVG_Salary
from departments d left join employees e
on e.dept_id=d.dept_id
group by d.dept_name;

SELECT 
    d.dept_name,
    MAX(e.salary) as Max_Salary, 
    MIN(e.salary) as Min_Salary,
    AVG(e.salary) as AVG_Salary,
    COUNT(e.emp_id) as Employee_Count
FROM departments d 
LEFT JOIN employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name
ORDER BY d.dept_name;

-- Count how many employees hold each job title

select * from jobs;
select * from departments;

select j.job_title,count(e.emp_id) as No_of_employee
from jobs j left join employees e
on j.job_id = e.job_id
group by j.job_title
ORDER BY No_of_employee DESC;

-- Compare total employee salaries against department budgets

select d.dept_name,
sum(e.salary) as total_salaries,
d.budget as Department_Budget,
(d.budget-sum(e.salary)) as Budget_Remaining,
Round((sum(e.salary)/d.budget)*100,2) as Percentage_of_budget_utilization
from employees e left join departments d
on e.dept_id=d.dept_id
group by d.dept_name,d.budget
order by d.dept_name;

-- Find employees who earn more than their department's average salary
select * from departments;

select d.dept_name,e.emp_id,e.first_name,e.last_name,e.salary, dept_avg.avg_salary
from employees e join departments d
on e.dept_id=d.dept_id
join (select dept_id,avg(salary) as avg_salary 
from employees group by dept_id) as dept_avg
on e.dept_id=dept_avg.dept_id
where e.salary>dept_avg.avg_salary
order by d.dept_name, e.salary desc;




-- Identify departments that have no projects assigned
select * from departments;
select * from projects;

-- Method 1: Using LEFT JOIN with NULL check

select d.dept_name,p.project_name 
from departments d left join projects p
on d.dept_id=p.dept_id
where project_id is null;

-- Method 2: Using NOT EXISTS (often more efficient)
SELECT d.dept_id, d.dept_name
FROM departments d
WHERE NOT EXISTS (
    SELECT 1
    FROM projects p
    WHERE p.dept_id = d.dept_id
);

-- Method 3: Using NOT IN (with subquery)
SELECT d.dept_id, d.dept_name
FROM departments d
WHERE d.dept_id NOT IN (
    SELECT DISTINCT dept_id
    FROM projects
    WHERE dept_id IS NOT NULL
);

-- Find the employee with the second highest salary
select * from employees;

select max(salary) from employees;

select * from employees 
where salary=(select max(salary) from employees
 where salary < (select max(salary)from employees));

-- Update salaries for IT department employees

-- Basic Update (10% Raise for All IT Employees)
UPDATE employees e
JOIN departments d ON e.dept_id = d.dept_id
SET e.salary = e.salary * 1.10  -- 10% increase
WHERE d.dept_name = 'IT';

-- Conditional Update (Different Raises Based on Criteria)

UPDATE employees e
JOIN departments d ON e.dept_id = d.dept_id
SET e.salary = CASE
    WHEN e.salary < 70000 THEN e.salary * 1.15  -- 15% for lower salaries
    ELSE e.salary * 1.08                        -- 8% for higher salaries
END
WHERE d.dept_name = 'IT';

-- Update with Salary Cap (Prevent Exceeding Budget)

UPDATE employees e
JOIN departments d ON e.dept_id = d.dept_id
SET e.salary = LEAST(e.salary * 1.10, 120000)  -- 10% raise but max 120K
WHERE d.dept_name = 'IT';

-- Update Based on Performance (Assuming Performance Data Exists)
UPDATE employees e
JOIN departments d ON e.dept_id = d.dept_id
JOIN performance_reviews p ON e.emp_id = p.emp_id
SET e.salary = CASE p.rating
    WHEN 'Excellent' THEN e.salary * 1.15
    WHEN 'Good' THEN e.salary * 1.10
    ELSE e.salary * 1.05
END
WHERE d.dept_name = 'IT';


-- Update salaries for IT department employees
select * from employees ;
select * from departments;

update employees e join departments d
on	e.dept_id=d.dept_id
set e.salary=e.salary*1.10 
where d.dept_name='IT';

-- Reverts the original values of salary 
SELECT 
    emp_id,
    first_name,
    last_name,
    ROUND(salary / 1.10, 2) AS old_salary,
    salary AS current_salary,
    salary - ROUND(salary / 1.10, 2) AS raise_amount
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE d.dept_name = 'IT';

select * from employees;

-- Ensure all emails use '@company.com' domain
SELECT emp_id, first_name, last_name, email
FROM employees
WHERE email NOT LIKE '%@company.com' 
   OR email IS NULL;
   
SELECT emp_id, email 
FROM employees 
WHERE email NOT LIKE '%@company.com';

-- Remove projects that ended before 2023
select * from projects;

-- SAFETY FIRST: View projects that will be deleted
select * from projects  where end_date <'2022-01-31';

-- CONFIRM COUNT (recommended)
select count(*) as project_to_delete from projects where end_date < '2022-12-31';

-- BACKUP (if possible)
CREATE TABLE archived_pre_2023_projects AS
SELECT * FROM projects
WHERE end_date < '2023-01-01';

-- EXECUTE DELETION
DELETE FROM projects
WHERE end_date < '2023-01-01';

-- VERIFY
SELECT COUNT(*) AS remaining_projects
FROM projects
WHERE end_date < '2023-01-01';  -- Should return 0

-- Update all phone numbers to follow (XXX) XXX-XXXX format

SELECT 
    emp_id,
    first_name,
    last_name,
    phone AS current_format,
CONCAT('(', 
        SUBSTRING(REPLACE(REPLACE(REPLACE(phone, ' ', ''), '-', ''), 1, 3), 
        ') ',
        SUBSTRING(REPLACE(REPLACE(REPLACE(phone, ' ', ''), '-', ''), 4, 3), 
        '-',
        SUBSTRING(REPLACE(REPLACE(REPLACE(phone, ' ', ''), '-', ''), 7, 4)) AS proposed_format
FROM 
    employees
WHERE 
    phone IS NOT NULL
    AND phone NOT REGEXP '^\\([0-9]{3}\\) [0-9]{3}-[0-9]{4}$';

--  Find employees assigned to more than one project

SELECT 
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    COUNT(ep.project_id) AS project_count
FROM 
    employees e
JOIN 
    employee_projects ep ON e.emp_id = ep.emp_id
GROUP BY 
    e.emp_id, e.first_name, e.last_name
HAVING 
    COUNT(ep.project_id) > 1
ORDER BY 
    project_count DESC;

-- -- Show projects that have no employees working on them

select * from projects;
select * from employee_projects;

show tables;

-- Method 1: Using LEFT JOIN with NULL Check

select p.project_id, p.project_name,p.start_date,p.end_date
from projects p left join employee_projects ep
on p.project_id=ep.project_id
where ep.emp_id is null;

-- Method 2: Using NOT EXISTS

select p.project_id,p.project_name
from projects p 
where not exists(
				select 1 from employee_projects ep 
				where ep.project_id=p.project_id
);

-- Method 3: Using NOT IN
SELECT 
    p.project_id,
    p.project_name
FROM 
    projects p
WHERE 
    p.project_id NOT IN (
        SELECT DISTINCT project_id
        FROM employee_projects
        WHERE project_id IS NOT NULL
    );
    
-- Method 4: Using GROUP BY and HAVING

SELECT 
    p.project_id,
    p.project_name
FROM 
    projects p
LEFT JOIN 
    employee_projects ep ON p.project_id = ep.project_id
GROUP BY 
    p.project_id, p.project_name
HAVING 
    COUNT(ep.emp_id) = 0;
    
    
-- Calculate total hours each employee worked across all projects
select * from projects;
select * from employee_projects;

select e.emp_id,concat(e.first_name, ' ', e.last_name) as employee_name,sum(ep.hours_worked) as total_hours_worked
from employees e join employee_projects ep
on e.emp_id=ep.emp_id
group by e.emp_id,e.first_name,e.last_name
order by total_hours_worked desc;

-- Rank employees by salary within their department
select * from departments;

select d.dept_name,concat(e.first_name," ",e.last_name) as employee_name,e.salary,
dense_rank() over (partition by d.dept_name order by e.salary desc) as dept_salary_rank
from employees e join departments d
on e.dept_id=d.dept_id
order by d.dept_name, dept_salary_rank;


-- Show each employee's salary difference from department average

SELECT
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    d.dept_name,
    e.salary,
    ROUND(AVG(e.salary) OVER (PARTITION BY e.dept_id), 2) AS dept_avg_salary,
    ROUND(e.salary - AVG(e.salary) OVER (PARTITION BY e.dept_id), 2) AS salary_diff_from_avg,
    CASE
        WHEN e.salary > AVG(e.salary) OVER (PARTITION BY e.dept_id) THEN 'Above average'
        WHEN e.salary < AVG(e.salary) OVER (PARTITION BY e.dept_id) THEN 'Below average'
        ELSE 'Equal to average'
    END AS salary_comparison
FROM
    employees e
JOIN
    departments d ON e.dept_id = d.dept_id
ORDER BY
    d.dept_name,
    salary_diff_from_avg DESC;
    
    -- Using Common Table Expression
    
    WITH dept_avgs AS (
    SELECT
        emp_id,
        salary,
        AVG(salary) OVER (PARTITION BY dept_id) AS avg_salary
    FROM employees
)
SELECT
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS name,
    d.dept_name,
    e.salary,
    ROUND(a.avg_salary, 2) AS dept_avg,
    ROUND(e.salary - a.avg_salary, 2) AS diff_from_avg
FROM
    employees e
JOIN
    dept_avgs a ON e.emp_id = a.emp_id
JOIN
    departments d ON e.dept_id = d.dept_id
ORDER BY
    d.dept_name,
    diff_from_avg DESC;
    
    -- Calculate cumulative salary costs by hire date
    
    SELECT
    e.emp_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name,
    e.hire_date,
    e.salary,
    SUM(e.salary) OVER (
        ORDER BY e.hire_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_salary_cost
FROM
    employees e
ORDER BY
    e.hire_date;