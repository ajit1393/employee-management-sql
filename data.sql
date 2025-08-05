-- data.sql
INSERT INTO departments (dept_id, dept_name) VALUES
(1, 'HR'), (2, 'Engineering'), (3, 'Marketing'), (4, 'Finance');

INSERT INTO employees (first_name, last_name, email, hire_date, department) VALUES
('Ajit', 'Khandale', 'ajit.k@example.com', '2021-01-15', 1),
('Ravi', 'Sharma', 'ravi.s@example.com', '2020-02-20', 2),
('Sneha', 'Patil', 'sneha.p@example.com', '2019-05-10', 2),
('Aarti', 'Joshi', 'aarti.j@example.com', '2021-09-18', 3),
('Mohit', 'Verma', 'mohit.v@example.com', '2022-07-12', 4),
('Komal', 'Deshmukh', 'komal.d@example.com', '2020-11-30', 1),
('Suresh', 'Kumar', 'suresh.k@example.com', '2018-04-23', 2),
('Preeti', 'Singh', 'preeti.s@example.com', '2019-08-25', 3),
('Tina', 'Gupta', 'tina.g@example.com', '2021-06-16', 1),
('Amar', 'Yadav', 'amar.y@example.com', '2023-03-19', 4);

INSERT INTO projects (project_name, dept_id) VALUES
('Recruitment Drive', 1),
('Website Revamp', 2),
('SEO Campaign', 3),
('Budget Planning', 4);

INSERT INTO attendance (emp_id, date, status) VALUES
(1, '2023-08-01', 'Present'),
(2, '2023-08-01', 'Absent'),
(3, '2023-08-01', 'Present'),
(4, '2023-08-01', 'Present'),
(5, '2023-08-01', 'Present');