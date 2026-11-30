create database payrollAnalytics;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    office_city VARCHAR(100) NOT NULL
);
select * from departments
INSERT INTO departments
    (department_id, department_name, office_city)
VALUES
    (10, 'Engineering', 'Hyderabad'),
    (20, 'Human Resources', 'Bangalore'),
    (30, 'Finance', 'Mumbai'),
    (40, 'Marketing', 'Chennai'),
    (50, 'Sales', 'Delhi');


CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    department_id INT NOT NULL,
    manager_id INT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(20) NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    base_salary DECIMAL(12,2) NOT NULL,
    employee_status VARCHAR(10) NOT NULL
        DEFAULT 'Active',

    CONSTRAINT FK_employees_departments
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id),

    CONSTRAINT FK_employees_manager
        FOREIGN KEY (manager_id)
        REFERENCES employees(employee_id),

    CONSTRAINT CK_employees_salary
        CHECK (base_salary >= 0),

    CONSTRAINT CK_employees_status
        CHECK (employee_status IN ('Active', 'Inactive'))
);
 select * from employees

 INSERT INTO employees
(
    employee_id, department_id, manager_id,
    first_name, last_name, email, phone,
    hire_date, job_title, base_salary, employee_status
)
VALUES
-- Senior manager: no reporting manager
(101, 10, NULL, '  Anita', 'Rao',
 'anita@example.com', NULL,
 '2025-08-01', 'Engineering Manager', 80000, 'Active');
GO

-- Department managers
INSERT INTO employees
VALUES
(102, 20, 101, 'Rahul', 'Sharma',
 'rahul@example.com', '9876543210',
 '2025-09-01', 'HR Manager', 75000, 'Active'),

(103, 30, 101, 'Priya', 'Reddy',
 'priya@example.com', NULL,
 '2025-09-15', 'Finance Manager', 75000, 'Active'),

(104, 40, 101, 'Kiran', 'Kumar',
 'kiran@example.com', '9876543211',
 '2025-10-01', 'Marketing Manager', 70000, 'Active');
GO

-- Team leads
INSERT INTO employees
VALUES
(105, 10, 101, 'Arjun', 'Mehta',
 'arjun@example.com', '9876543212',
 '2025-10-15', 'Team Lead', 65000, 'Active'),

(106, 20, 102, 'Sneha', 'Patel',
 'sneha@example.com', '9876543213',
 '2025-11-01', 'HR Team Lead', 60000, 'Active'),

(107, 30, 103, 'Vikram', 'Singh',
 'vikram@example.com', '9876543214',
 '2025-11-10', 'Finance Team Lead', 62000, 'Active'),

(108, 40, 104, 'Meera', 'Nair',
 'meera@example.com', '9876543215',
 '2025-11-15', 'Marketing Team Lead', 60000, 'Active');
GO

-- Employees
INSERT INTO employees
VALUES
(109, 10, 105, 'Ravi', 'Verma',
 'ravi@example.com', '9876543216',
 '2025-12-01', 'Data Analyst', 50000, 'Active'),

(110, 10, 105, 'Divya', 'Reddy',
 'divya@example.com', '9876543217',
 '2025-12-05', 'Data Analyst', 50000, 'Active'),

(111, 10, 105, '  Suresh', 'Kumar',
 'suresh@example.com', NULL,
 '2025-12-10', 'Junior Analyst', 35000, 'Active'),

(112, 20, 106, 'Neha', 'Gupta',
 'neha@example.com', '9876543218',
 '2025-12-15', 'HR Executive', 40000, 'Active'),

(113, 20, 106, 'Amit', 'Joshi',
 'amit@example.com', '9876543219',
 '2025-12-20', 'HR Executive', 40000, 'Inactive'),

(114, 30, 107, 'Pooja', 'Shah',
 'pooja@example.com', '9876543220',
 '2026-01-01', 'Accountant', 45000, 'Active'),

(115, 30, 107, 'Ramesh', 'Rao',
 'ramesh@example.com', NULL,
 '2026-01-05', 'Accountant', 45000, 'Active'),

(116, 40, 108, 'Kavya', 'Das',
 'kavya@example.com', '9876543221',
 '2026-01-10', 'Marketing Executive', 42000, 'Active'),

(117, 40, 108, 'Manoj', 'Pillai',
 'manoj@example.com', '9876543222',
 '2026-01-15', 'Marketing Executive', 42000, 'Inactive'),

(118, 10, 105, 'Ayesha', 'Khan',
 'ayesha@example.com', '9876543223',
 '2026-02-01', 'Data Engineer', 55000, 'Active'),

(119, 10, 105, 'Nikhil', 'Rao',
 'nikhil@example.com', '9876543224',
 '2026-02-10', 'Data Engineer', 55000, 'Active'),

(120, 20, 106, 'Swathi', 'Reddy',
 'swathi@example.com', '9876543225',
 '2026-02-15', 'HR Assistant', 32000, 'Active'),

(121, 30, 107, 'Gopal', 'Menon',
 'gopal@example.com', '9876543226',
 '2026-03-01', 'Finance Executive', 38000, 'Active'),

(122, 40, 108, '  Lakshmi', 'Devi',
 'lakshmi@example.com', '9876543227',
 '2026-03-10', 'Marketing Assistant', 33000, 'Active'),

-- Newly hired employee: no payroll
(123, 10, 105, 'Harish', 'Naidu',
 'harish@example.com', NULL,
 '2026-06-15', 'Junior Data Analyst', 30000, 'Active'),

-- Employee with no performance reviews
(124, 20, 106, 'Sanjay', 'Kumar',
 'sanjay@example.com', '9876543228',
 '2026-04-01', 'HR Coordinator', 36000, 'Active'),

(125, 30, 107, '  Deepa', 'Sharma',
 'deepa@example.com', '9876543229',
 '2026-04-15', 'Finance Assistant', 34000, 'Inactive');
GO

CREATE TABLE payroll (
    payroll_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    payroll_month DATE NOT NULL,
    basic_pay DECIMAL(12,2) NOT NULL,
    bonus DECIMAL(12,2) NOT NULL DEFAULT 0,
    deductions DECIMAL(12,2) NOT NULL DEFAULT 0,
    payroll_status VARCHAR(10) NOT NULL DEFAULT 'Paid',

    CONSTRAINT FK_payroll_employees
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),

    CONSTRAINT UQ_payroll_employee_month
        UNIQUE (employee_id, payroll_month),

    CONSTRAINT CK_payroll_basic_pay
        CHECK (basic_pay >= 0),

    CONSTRAINT CK_payroll_bonus
        CHECK (bonus >= 0),

    CONSTRAINT CK_payroll_deductions
        CHECK (
            deductions >= 0
            AND deductions <= basic_pay + bonus
        ),

    CONSTRAINT CK_payroll_status
        CHECK (payroll_status IN ('Paid', 'Pending'))
);
GO


WITH Months AS (
    SELECT CAST('2026-01-01' AS DATE) AS payroll_month

    UNION ALL
    SELECT DATEADD(MONTH, 1, payroll_month)
    FROM Months
    WHERE payroll_month < '2026-06-01'
),
PayrollData AS (
    SELECT
        e.employee_id,
        m.payroll_month,
        e.base_salary AS basic_pay,

        CAST(
            CASE
                WHEN e.employee_id % 3 = 0 THEN 5000
                WHEN e.employee_id % 3 = 1 THEN 3000
                ELSE 2000
            END AS DECIMAL(12,2)
        ) AS bonus,

        CAST(
            CASE
                WHEN e.employee_id % 4 = 0 THEN 3000
                WHEN e.employee_id % 4 = 1 THEN 2000
                ELSE 1000
            END AS DECIMAL(12,2)
        ) AS deductions,

        ROW_NUMBER() OVER (
            ORDER BY m.payroll_month, e.employee_id
        ) AS row_num

    FROM employees e
    CROSS JOIN Months m

    WHERE e.employee_id <> 123
)
INSERT INTO payroll (
    payroll_id,
    employee_id,
    payroll_month,
    basic_pay,
    bonus,
    deductions,
    payroll_status
)
SELECT
    row_num,
    employee_id,
    payroll_month,
    basic_pay,
    bonus,
    deductions,

    CASE
        WHEN row_num % 7 = 0 THEN 'Pending'
        ELSE 'Paid'
    END

FROM PayrollData
WHERE row_num <= 100;
GO
select * from payroll

CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    attendance_status VARCHAR(10) NOT NULL DEFAULT 'Present',

    CONSTRAINT FK_attendance_employees
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),

    CONSTRAINT UQ_attendance_employee_date
        UNIQUE (employee_id, attendance_date),

    CONSTRAINT CK_attendance_status
        CHECK (
            attendance_status IN ('Present', 'Absent', 'Leave')
        )
);

WITH AttendanceDates AS (
    SELECT CAST('2026-01-05' AS DATE) AS attendance_date

    UNION ALL

    SELECT DATEADD(DAY, 1, attendance_date)
    FROM AttendanceDates
    WHERE attendance_date < '2026-01-09'
),
AttendanceData AS (
    SELECT
        e.employee_id,
        a.attendance_date,

        CASE
            WHEN (e.employee_id + DAY(a.attendance_date)) % 10 = 0
                THEN 'Absent'

            WHEN (e.employee_id + DAY(a.attendance_date)) % 7 = 0
                THEN 'Leave'

            ELSE 'Present'
        END AS attendance_status,

        ROW_NUMBER() OVER (
            ORDER BY a.attendance_date, e.employee_id
        ) AS row_num

    FROM employees e
    CROSS JOIN AttendanceDates a

    WHERE e.employee_id <> 123
)
INSERT INTO attendance (
    attendance_id,
    employee_id,
    attendance_date,
    attendance_status
)
SELECT
    row_num,
    employee_id,
    attendance_date,
    attendance_status
FROM AttendanceData
WHERE row_num <= 120
OPTION (MAXRECURSION 100);
GO



CREATE TABLE performance_reviews (
    review_id INT PRIMARY KEY,
    employee_id INT NOT NULL,
    review_date DATE NOT NULL,
    score INT NOT NULL,
    comments VARCHAR(255),

    CONSTRAINT FK_reviews_employees
        FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id),

    CONSTRAINT UQ_reviews_employee_date
        UNIQUE (employee_id, review_date),

    CONSTRAINT CK_reviews_score
        CHECK (score BETWEEN 1 AND 5)
);

WITH ReviewData AS (
    SELECT
        employee_id,
        CAST(
            DATEADD(
                DAY,
                employee_id % 20,
                '2026-03-01'
            ) AS DATE
        ) AS review_date,

        CASE
            WHEN employee_id % 5 = 0 THEN 5
            WHEN employee_id % 5 = 1 THEN 4
            WHEN employee_id % 5 = 2 THEN 3
            WHEN employee_id % 5 = 3 THEN 2
            ELSE 1
        END AS score,

        CASE
            WHEN employee_id % 5 = 0 THEN 'Excellent performance'
            WHEN employee_id % 5 = 1 THEN 'Good delivery'
            WHEN employee_id % 5 = 2 THEN 'Average performance'
            WHEN employee_id % 5 = 3 THEN 'Needs improvement'
            ELSE 'Requires additional training'
        END AS comments,

        ROW_NUMBER() OVER (
            ORDER BY employee_id
        ) AS row_num

    FROM employees
    WHERE employee_id NOT IN (123, 124, 125)
)
INSERT INTO performance_reviews (
    review_id,
    employee_id,
    review_date,
    score,
    comments
)
SELECT
    row_num,
    employee_id,
    review_date,
    score,
    comments
FROM ReviewData
WHERE row_num <= 40;

select * from performance_reviews;

ALTER TABLE employees
ADD notes VARCHAR(255) NULL;

select * from employees

/*Add a notes column to employees. Insert a test employee with a valid department and no dependent records, 
hange that employee’s job title, then delete only that employee. Create a separate practice table; rename it, truncate it and drop it.*/

INSERT INTO employees
(
  employee_id,department_id,manager_id,first_name,last_name,email,phone,hire_date,job_title,base_salary,employee_status,notes)
VALUES
(
  999,10,101,'Test','Employee','testemployee@example.com',NULL,'2026-11-27','Junior Analyst',30000.00,'Active','Temporary test employee'
);
SELECT *
FROM employees
WHERE employee_id = 999;

UPDATE employees
SET job_title = 'Senior Data Analyst'
WHERE employee_id = 999;

SELECT employee_id, first_name, job_title
FROM employees
WHERE employee_id = 999;

select * from payroll
where employee_id=999;
select  * from attendance
where employee_id=999;
select  * from performance_reviews
where employee_id=999;

delete from employees
where employee_id=999;

CREATE TABLE practice_data
(
    id INT PRIMARY KEY,
    name VARCHAR(100),
    city VARCHAR(100)
);

INSERT INTO 
(id, name, city)
VALUESpractice_data
(1, 'Rahul', 'Hyderabad'),
(2, 'Priya', 'Bangalore'),
(3, 'Arjun', 'Chennai');

select * from practice_data

EXEC sp_rename
    'practice_data',
    'practice_data_new';

select * from practice_data_new;
TRUNCATE TABLE practice_data_new;

DROP TABLE practice_data_new;

/*Try inserting an employee with an unknown department_id, another employee with an existing employee_id, and a 
performance review with score 6. Try each separately using otherwise valid values. Check the errors.*/
INSERT INTO employees
(
    employee_id, department_id, manager_id,
    first_name, last_name, email, phone,
    hire_date, job_title, base_salary, employee_status
)
VALUES
(
    201, 999, 101,
    'Test', 'Department', 'testdept@example.com', '9876543210',
    '2026-11-27', 'Data Analyst', 30000, 'Active'
);

INSERT INTO employees
(
    employee_id, department_id, manager_id,
    first_name, last_name, email, phone,
    hire_date, job_title, base_salary, employee_status
)
VALUES
(
    101, 10, NULL,
    'Test', 'Duplicate', 'duplicate@example.com', '9876543211',
    '2026-11-27', 'Data Analyst', 30000, 'Active'
);

INSERT INTO performance_reviews
(
    review_id, employee_id, review_date, score, comments
)
VALUES
(
    999, 101, '2026-11-27', 6, 'Testing invalid score'
);

/*Write three queries: (a) active employees hired between 1 Jan 2025 and 30 Jun 2026; (b) employees with base salary 30,000–80,000 
inclusive; (c) five employees with highest base salaries, highest first. Show ID, name and relevant date or salary.
Example: (a) 101 | Anita Rao | 2025-08-01; (b) Anita Rao | 80,000; (c) Senior Architect | 90,000 (first row).*/

select * from employees

select employee_id,
concat(first_name,' ',last_name) AS employee_name,hire_date from employees
where employee_status='Active' AND hire_date BETWEEN '1 Jan 2025' and '30 Jun 2026'
order by hire_date;

select employee_id,
concat(first_name,' ',last_name) AS employee_name,base_salary from employees
where base_salary BETWEEN 30000 and 80000
order by base_salary;

SELECT TOP 5
    employee_id,
    CONCAT(first_name, ' ', last_name) AS employee_name,
    job_title,base_salary
FROM employees
ORDER BY base_salary DESC;

/*(a) Find employees whose job title contains “Engineer” using LIKE. (b) Find employees in department IDs 10 or 20 using IN.
(c) List unique job titles.*/
 select * from employees where job_title like 'Engineer%'
 select * from employees;
 SELECT
    employee_id,
    CONCAT(first_name, ' ', last_name) AS employee_name,
    department_id
FROM employees
WHERE department_id IN (10, 20);

select Distinct(job_title) from employees;
/*Display employee ID, full name in uppercase after trimming spaces, and contact (email first, phone next,
otherwise Contact NA). Also display email in lowercase when present. Use TRIM, CONCAT, UPPER, LOWER and COALESCE.
Do not update stored data*/
SELECT
    employee_id,UPPER(CONCAT(TRIM(first_name), ' ', TRIM(last_name))) AS full_name
    from employees
select employee_id,lower(email) AS lower_case_emai
from employees;
select employee_id, COALESCE(email, phone, 'Contact NA') AS contact
from employees;
/*Display employee ID, a code using the first three letters of the trimmed first name in uppercase followed by a hyphen and employee ID,
last three characters of the trimmed first name, and its length.*/

SELECT employee_id,
CONCAT(UPPER(LEFT(TRIM(first_name),3)),'-',employee_id) AS employee_code,
RIGHT(TRIM(first_name), 3) AS last_three_characters,LEN(TRIM(first_name)) AS name_length
from employees;
/*Join employees with departments. Display employee ID, full name, job title, base salary, department name and office city. 
Include active and inactive employees.*/
SELECT
    e.employee_id,
    CONCAT(TRIM(e.first_name), ' ', TRIM(e.last_name)) AS full_name,
    e.job_title,
    e.base_salary,
    d.department_name,
    d.office_city
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
ORDER BY e.employee_id;
/*Use a SELF JOIN on employees to display employee ID, employee full name and manager full name. 
Include senior employees who have no manager by using a LEFT JOIN.*/
SELECT
    e.employee_id,
    CONCAT(TRIM(e.first_name), ' ', TRIM(e.last_name)) AS employee_name,
    CONCAT(TRIM(m.first_name), ' ', TRIM(m.last_name)) AS manager_name
FROM employees e
LEFT JOIN employees m
    ON e.manager_id = m.employee_id
ORDER BY e.employee_id;
/*Display department name and number of Active employees, including departments with no employees or only Inactive employees.
Use an outer join and count matching employee IDs, not all rows.*/

SELECT d.department_name,COUNT(e.employee_id) AS active_employee_count
FROM departments d LEFT JOIN employees e ON d.department_id = e.department_id
AND e.employee_status = 'Active'
GROUP BY
    d.department_id,
    d.department_name
ORDER BY d.department_id;
/*(a) For Active employees, display department name and minimum, maximum and average base salary.
(b) Use HAVING to show only departments whose average salary is above 60,000.*/
SELECT
    d.department_name,
    MIN(e.base_salary) AS min_salary,
    MAX(e.base_salary) AS max_salary,
    AVG(e.base_salary) AS avg_salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
WHERE e.employee_status = 'Active'
GROUP BY d.department_id, d.department_name
ORDER BY d.department_id;

select * from employees
select * from [dbo].[departments]
SELECT
    d.department_name,
    AVG(e.base_salary) AS avg_salary
FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id
WHERE e.employee_status = 'Active'
GROUP BY
    d.department_id,
    d.department_name
HAVING AVG(e.base_salary) > 60000
ORDER BY avg_salary DESC;
/*For Paid payroll records only, return a single row with total gross pay, 
total net pay and average gross pay per paid record. Round amounts to two decimals using page 2 formulas.*/

SELECT
    ROUND(SUM(basic_pay + bonus), 2) AS total_gross_pay,
    ROUND(SUM(basic_pay + bonus - deductions), 2) AS total_net_pay,
    ROUND(AVG(basic_pay + bonus), 2) AS average_gross_pay
FROM payroll
WHERE payroll_status = 'Paid';
/*For every employee, including those without attendance records, display ID, name, separate counts for Present, Absent and Leave, 
and attendance rate. Use CASE WHEN with COUNT or SUM. Exclude Leave from the rate denominator; use CASE WHEN to return NULL if it is zero*/

select * from [dbo].[attendance]

select * from [dbo].[employees]

SELECT
    e.employee_id,
    CONCAT(TRIM(e.first_name), ' ', TRIM(e.last_name)) AS full_name,
    COUNT(CASE
        WHEN a.attendance_status = 'Present'
        THEN 1
    END) AS Present_Count,

    COUNT(CASE
        WHEN a.attendance_status = 'Absent'
        THEN 1
    END) AS Absent_Count,

    COUNT(CASE
        WHEN a.attendance_status = 'Leave'
        THEN 1
    END) AS Leave_Count,

    CAST(
        100.0 *
        SUM(CASE
            WHEN a.attendance_status = 'Present'
            THEN 1 ELSE 0
        END)
        /
        NULLIF(
            SUM(CASE
                WHEN a.attendance_status IN ('Present', 'Absent')
                THEN 1 ELSE 0
            END),
            0
        )
        AS DECIMAL(5,2)
    ) AS Attendance_Rate

FROM Employees e
LEFT JOIN Attendance a
    ON e.employee_id = a.employee_id

GROUP BY
    e.employee_id,
    e.first_name,
    e.last_name;
/*For Paid records, group by department and pay_month. Display department name, month,
total gross payroll and number of distinct paid employees. Use both grouping columns.*/    
select * from [dbo].[payroll]


SELECT
    d.department_name,
    p.payroll_month,

    SUM(p.basic_pay + p.bonus) AS Total_Gross_Payroll,

    COUNT(DISTINCT p.employee_id) AS Paid_Employees

FROM Payroll p

INNER JOIN Employees e
    ON p.employee_id = e.employee_id

INNER JOIN Departments d
    ON e.department_id = d.department_id

WHERE p.payroll_status = 'Paid'

GROUP BY
    d.department_name,
    p.payroll_month

ORDER BY
    d.department_name,
    p.payroll_month;

/*(a) Use LEFT JOIN to find employees with no performance reviews; show ID and name. 
(b) Use RIGHT JOIN to show every department and its employees, including empty departments.*/


SELECT
    e.employee_id,
    CONCAT(e.first_name, ' ', e.last_name) AS employee_name

FROM Employees e

LEFT JOIN Performance_Reviews pr
    ON e.employee_id = pr.employee_id

WHERE pr.employee_id IS NULL;
/*Display department, employee name, base salary, ROW_NUMBER, RANK and DENSE_RANK
in descending salary order per department. Use employee_id to break ties only for ROW_NUMBER. Include all employees.*/

SELECT
    d.department_name,
    e.first_name,
    e.last_name,
    e.base_salary,

    ROW_NUMBER() OVER (
        PARTITION BY d.department_id
        ORDER BY e.base_salary DESC, e.employee_id
    ) AS row_num,

    RANK() OVER (
        PARTITION BY d.department_id
        ORDER BY e.base_salary DESC
    ) AS salary_rank,

    DENSE_RANK() OVER (
        PARTITION BY d.department_id
        ORDER BY e.base_salary DESC
    ) AS dense_salary_rank

FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id

ORDER BY
    d.department_name,
    e.base_salary DESC;

/*For January–June 2026, display one row per pay_month with total Paid gross payroll, previous month total (LAG) 
and next month total (LEAD). Sort chronologically.*/

WITH MonthlyPayroll AS
(
    SELECT
        payroll_month,
        SUM(basic_pay + bonus) AS total_gross_payroll
    FROM payroll
    WHERE payroll_status = 'Paid'
      AND payroll_month >= '2026-01-01'
      AND payroll_month < '2026-07-01'
    GROUP BY payroll_month
)

SELECT
    payroll_month,
    total_gross_payroll,

    LAG(total_gross_payroll) OVER (
        ORDER BY payroll_month
    ) AS previous_month_total,

    LEAD(total_gross_payroll) OVER (
        ORDER BY payroll_month
    ) AS next_month_total

FROM MonthlyPayroll
ORDER BY payroll_month;
/*Show employee ID, payroll ID, pay_month and sequence number using ROW_NUMBER with
PARTITION BY employee_id. Start at 1 for each employee and order by pay_month. Include Paid and Pending records.*/

SELECT
    employee_id,
    payroll_id,
    payroll_month AS pay_month,

    ROW_NUMBER() OVER (
        PARTITION BY employee_id
        ORDER BY payroll_month
    ) AS sequence_number

FROM payroll
ORDER BY
    employee_id,
    payroll_month;

/*For each employee, display department, name, base salary, highest and lowest base salary in that department.
Use FIRST_VALUE and LAST_VALUE with descending salary order and a full-partition frame for LAST_VALUE. Include all employees.*/

SELECT
    d.department_name,
    e.first_name,
    e.last_name,
    e.base_salary,

    FIRST_VALUE(e.base_salary) OVER (
        PARTITION BY d.department_id
        ORDER BY e.base_salary DESC
    ) AS highest_salary,

    LAST_VALUE(e.base_salary) OVER (
        PARTITION BY d.department_id
        ORDER BY e.base_salary DESC
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND UNBOUNDED FOLLOWING
    ) AS lowest_salary

FROM employees e
INNER JOIN departments d
    ON e.department_id = d.department_id

ORDER BY
    d.department_name,
    e.base_salary DESC;
/*(a) Use a WHERE subquery to find employees earning more than the average base salary of all employees.
(b) Use a SELECT subquery to show every employee’s base salary and company average side by side.*/

SELECT
    employee_id,
    first_name,
    last_name,
    base_salary
FROM employees
WHERE base_salary >
(
    SELECT AVG(base_salary)
    FROM employees
);

/*Write three queries: (a) IN: employees with at least one Paid payroll record; 
(b) NOT IN: employees without any payroll record; (c) EXISTS: display “Pending payroll exists” only if a Pending payroll record exists.*/

SELECT
    employee_id,
    first_name,
    last_name
FROM employees
WHERE employee_id IN
(
    SELECT employee_id
    FROM payroll
    WHERE payroll_status = 'Paid'
);

SELECT
    employee_id,
    first_name,
    last_name
FROM employees
WHERE employee_id NOT IN
(
    SELECT employee_id
    FROM payroll
);

SELECT
    'Pending payroll exists' AS message
WHERE EXISTS
(
    SELECT 1
    FROM payroll
    WHERE payroll_status = 'Pending'
);
/*Choose a populated department. Compare every employee’s base salary with salaries in that department.
Write separate queries for greater than ANY and greater than ALL. Explain the difference.*/

SELECT
    employee_id,
    first_name,
    last_name,
    base_salary
FROM employees
WHERE base_salary > ANY
(
    SELECT base_salary
    FROM employees
    WHERE department_id = 10
);

select * from [dbo].[employees]

/*(a) Return COUNT(*), COUNT(email) and COUNT(DISTINCT department_id) from employees.
(b) Select three Paid payroll records; calculate gross and net pay for each manually and compare totals with your SQL.*/

SELECT
    COUNT(*) AS total_employees,
    COUNT(email) AS employees_with_email,
    COUNT(DISTINCT department_id) AS total_departments
FROM employees;

SELECT TOP 3
    payroll_id,
    employee_id,
    payroll_month,
    basic_pay,
    bonus,
    deductions,
    payroll_status
FROM payroll
WHERE payroll_status = 'Paid'
ORDER BY payroll_id;

/*Use CROSS JOIN to display every employee ID and department name combination,
regardless of the employee’s assigned department. Verify the row count.*/

SELECT
    e.employee_id,
    d.department_name
FROM employees e
CROSS JOIN departments d
ORDER BY
    e.employee_id,
    d.department_name;

SELECT COUNT(*) AS total_combinations
FROM employees e
CROSS JOIN departments d;

