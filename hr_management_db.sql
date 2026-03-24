-- create database
create database human_resource_db;

-- ask mysql to use the database
use human_resource_db;

-- 1 department table
create table departments(
department_id int primary key,
department_name varchar(100)
);

-- 2 employees
create table employees(
employee_id int PRIMARY key,
first_name varchar(100),
last_name varchar(100),
department_id int,
hire_date date,
salary DECIMAL(10,2),
job_title varchar(100),
foreign key (department_id) references departments(department_id)
);

-- 3 attendance
create table attendance(
attendance_id int primary key,
employee_id int,
date date,
status VARCHAR(100),
FOREIGN KEY (employee_id) REFERENCES employees (employee_id)
);

-- 4 performance review table
create table performance_review(
review_id int PRIMARY key,
employee_id int,
review_date date,
score int,
comments text,
FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- 5 payroll
create table payroll(
payroll_id int primary key,
employee_id int, 
pay_date date,
base_salary decimal(10,2),
bonus decimal(10,2),
deduction decimal(10,2),
FOREIGN KEY(employee_id) REFERENCES employees (employee_id)
);

-- 6 leave request
create table leave_request(
leave_id INT primary key,
employee_id int,
start_date date,
end_date date,
leave_type varchar(50),
status varchar(20),
FOREIGN KEY (employee_id) references employees(employee_id)
);

-- insert data into the department table
insert into departments values
(1, 'Human Resource'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Sales');


-- insert data into the employee table
insert into employees values
(101, 'Joe', 'Doe', 1, '2023-01-15', 50000, 'HR Manager'),
(102, 'Jane', 'Smith', 2, '2024-03-10', 60000, 'Software Engineer'),
(103, 'Micheal', 'Brown', '3', '2023-07-20', 700000, 'Senior Accountant'),
(104, 'Emily', 'Davis', 4, '2024-02-05', 55000, 'Sales Executive'),
(105, 'david',  'Wilson', 2, '2025-06-12', 65000, 'System Administrator'),
(106, 'Sarah', 'Johson', 4, '2024-09-12', 58000, 'Sales Associate'),
(107, 'Matthew', 'Okafor', 1, '2024-03-20', 65000, 'Data Analyst'),
(108, 'Sandra', 'Smith', 2, '2023-05-12', 75000, 'Project Manager'),
(109, 'Jeremiah', 'Adams', 3, '2024-08-13', 60000, 'Assistant Senior Accountant'),
(110, 'Fidelis', 'Chukwu', 1, '2023-09-18', 75000, 'HR Manager');


-- insert data into the attendance table
insert into attendance values
(1, 101, '2026-03-01', 'Present'), (2, 102, '2026-03-01', 'Absent'),
(3, 103, '2026-03-01', 'Present'), (4, 104, '2026-03-01', 'Leave'),
(5, 105, '2026-03-01', 'Present'), (6, 106, '2026-03-01', 'Present'),
(7, 107, '2026-03-01', 'Present'), (8, 108, '2026-03-01', 'Present'),
(9, 109, '2026-03-01', 'Leave'), (10, 110, '2026-03-02', 'Present');

-- Performance Review
insert into performance_review values
(1, 101, '2025-12-01', 8, 'Strong Leadership'),
(2, 102, '2025-12-01', 9, 'Excellent coding Skill'),
(3, 103, '2025-12-01', 7, 'Good Financial Analysis'),
(4, 104, '2025-12-01', 6, 'Need improvement in sales target'),
(5, 105, '2025-12-01', 8, 'Reliable System System Support');

INSERT into performance_review values
(7, 106, '2025-12-01', 7, 'Promising Sales Potential');

-- payrolls
insert into payroll values
(1, 101, '2026-02-28', 50000, 2000, 500),
(2, 102, '2026-02-28', 60000, 3000, 1000),
(3, 103, '2026-02-28', 70000, 2500, 700),
(4, 104, '2026-02-28', 55000, 1300, 300),
(5, 105, '2026-02-28', 65000, 2000, 600),
(6, 106, '2026-02-28', 58000, 1800, 400),
(7, 107, '2026-02-28', 68000, 900, 500);

-- leave Request
insert into leave_request values
(1, 101, '2026-01-01', '1016-01-15', 'Vacation', 'Approved'),
(2, 102, '2026-02-05', '2026-02-07', 'Sick', 'Approved'),
(3, 103, '2026-03-01', '2026-03-03', 'Sick', 'Pending'),
(4, 104, '2026-03-20', '2024-03-25', 'Vacation', 'Rejected'),
(5, 105, '206-03-15', '2026-03-18', 'Vacation', 'Pending');


-- the queries
-- employee list with department
select e.first_name, e.last_name, e.job_title, d.department_name
from employees e join departments d 
on d.department_id = e.department_id;

-- attendance summary for march 2026
SELECT 
    e.first_name,
    e.last_name,
    SUM(CASE
        WHEN a.status = 'Present' THEN 1
        ELSE 0
    END) AS days_present,
    SUM(CASE
        WHEN a.status = 'Absent' THEN 1
        ELSE 0
    END) AS days_absent,
    SUM(CASE
        WHEN a.status = 'Leave' THEN 1
        ELSE 0
    END) AS days_on_leave
FROM
    employees e
        JOIN
    attendance a ON e.employee_id = a.employee_id
WHERE
    MONTH(a.date) = 3
        AND YEAR(a.date) = '2026'
GROUP BY e.employee_id;

-- Top Performance Per Department
SELECT 
    e.first_name,
    e.last_name,
     d.department_name,
    MAX(p.score) AS top_score
FROM
    performance_review p
        JOIN
    employees e ON p.employee_id = e.employee_id
        JOIN
    departments d ON e.department_id = d.department_id
GROUP BY d.department_name, e.first_name, e.last_name;

-- Payroll Report (Net Pay calculation)
SELECT 
    e.first_name,
    e.last_name,
    p.base_salary,
    p.bonus,
    p.deduction,
    (p.base_salary + p.bonus - p.deduction) AS net_pay
FROM
    employees e
        JOIN
    payroll p ON e.employee_id = p.employee_id
WHERE
    p.pay_date = '2026-02-28';
    
-- pending leave
SELECT 
    e.first_name,
    e.last_name,
    l.leave_type,
    l.start_date,
    l.end_date,
    l.status
FROM
    employees e
        JOIN
    leave_request l ON e.employee_id = l.employee_id
WHERE
    l.status = 'Pending';
select * from leave_request;

