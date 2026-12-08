CREATE DATABASE company_db;
USE company_db;
CREATE TABLE employee (
       employee_id INT PRIMARY KEY,
       first_name VARCHAR(50),
       last_name VARCHAR(50),
       age INT,
       gender VARCHAR(10),
       email VARCHAR(30),
       phone_number BIGINT,
       department VARCHAR(20),
       job_role VARCHAR(20),
       salary INT,
       bonus INT,
       city VARCHAR(20),
       joining_date DATE,
       employment_status VARCHAR(20),
       manager_id VARCHAR(10)
);
ALTER table employee
ADD experience INT;
ALTER table employee
ADD address VARCHAR(50);
ALTER table employee
MODIFY salary DECIMAL(10,2);
ALTER table employee
RENAME COLUMN phone_number TO contact_number;
ALTER table employee
DROP COLUMN address;
ALTER table employee RENAME employee_details;
INSERT INTO employee_details (
    employee_id, first_name, last_name, age, gender,
    email, contact_number, department, job_role,
    salary, bonus, city, joining_date,
    employment_status, manager_id, experience
)
VALUES
(101, 'Arun', 'Kumar', 25, 'Male', 'arun@gmail.com', 9876543210, 'IT', 'Developer', 45000, 5000, 'Chennai', '2022-01-15', 'Active', 'M101', 3),
(102, 'Priya', 'Sharma', 28, 'Female', 'priya@gmail.com', 9876543211, 'HR', 'Manager', 60000, 8000, 'Bangalore', '2021-03-20', 'Active', 'M102', 5),
(103, 'Rahul', 'Verma', 30, 'Male', 'rahul@gmail.com', 9876543212, 'Finance', 'Accountant', 50000, NULL, 'Mumbai', '2020-06-10', 'Active', 'M103', 6),
(104, 'Divya', 'Rajan', 24, 'Female', 'divya@gmail.com', 9876543213, 'IT', 'Tester', 35000, 3000, 'Chennai', '2023-02-12', 'Active', 'M101', 2),
(105, 'Karthik', 'Suresh', 32, 'Male', 'karthik@gmail.com', 9876543214, 'Sales', 'Executive', 40000, 6000, 'Coimbatore', '2019-08-25', 'Active', 'M104', 7),
(106, 'Sneha', 'Reddy', 27, 'Female', 'sneha@gmail.com', 9876543215, 'Marketing', 'Designer', 42000, NULL, 'Hyderabad', '2022-05-18', 'Active', 'M105', 4),
(107, 'Vijay', 'Kumar', 35, 'Male', 'vijay@gmail.com', 9876543216, 'IT', 'Team Lead', 85000, 10000, 'Chennai', '2018-04-11', 'Active', 'M101', 10),
(108, 'Meena', 'Devi', 26, 'Female', 'meena@gmail.com', 9876543217, 'Finance', 'Auditor', 48000, NULL, 'Delhi', '2021-09-05', 'Active', 'M103', 5),
(109, 'Sanjay', 'Rao', 29, 'Male', 'sanjay@gmail.com', 9876543218, 'Operations', 'Manager', 75000, 9000, 'Pune', '2020-11-22', 'Active', 'M106', 8),
(110, 'Anitha', 'Paul', 23, 'Female', NULL, 9876543219, 'IT', 'Developer', 38000, 3500, 'Bangalore', '2023-07-14', 'Active', 'M107', 1),
(111, 'Ramesh', 'Babu', 40, 'Male', 'ramesh@gmail.com', 9876543220, 'HR', 'Executive', 55000, 7000, 'Chennai', '2017-01-09', 'Active', 'M102', 12),
(112, 'Pooja', 'Nair', 31, 'Female', 'pooja@gmail.com', 9876543221, 'Marketing', 'Manager', 72000, NULL, 'Kochi', '2019-12-16', 'Active', 'M105', 6),
(113, 'Manoj', 'Das', 28, 'Male', 'manoj@gmail.com', 9876543222, 'Sales', 'Executive', 39000, 4000, 'Kolkata', '2022-10-01', 'Inactive', 'M104', 3),
(114, 'Keerthi', 'Mohan', 26, 'Female', 'keerthi@gmail.com', 9876543223, 'IT', 'Developer', 46000, 5000, 'Chennai', '2021-06-21', 'Active', 'M107', 4),
(115, 'Ajay', 'Singh', 33, 'Male', 'ajay@gmail.com', 9876543224, 'Finance', 'Analyst', 65000, 7500, 'Mumbai', '2018-08-30', 'Active', 'M103', 9),
(116, 'Lakshmi', 'Devi', 29, 'Female', 'lakshmi@gmail.com', 9876543225, 'Operations', 'Coordinator', 43000, NULL, 'Madurai', '2020-03-17', 'Active', 'M106', 5),
(117, 'Gokul', 'Raj', 24, 'Male', 'gokul@gmail.com', 9876543226, 'IT', 'Tester', 32000, 2500, 'Coimbatore', '2024-01-08', 'Active', 'M107', 1),
(118, 'Swathi', 'Rao', 27, 'Female', 'swathi@gmail.com', 9876543227, 'HR', 'Recruiter', 41000, 3500, 'Hyderabad', '2022-12-05', 'Inactive', 'M102', 3),
(119, 'Deepak', 'Menon', 36, 'Male', 'deepak@gmail.com', 9876543228, 'Sales', 'Manager', 80000, 12000, 'Bangalore', '2016-07-19', 'Active', 'M104', 11),
(120, 'Nithya', 'Kumar', 25, 'Female', 'nithya@gmail.com', 9876543229, 'Marketing', 'Writer', 36000, NULL, 'Chennai', '2023-05-23', 'Active', 'M105', 2),
(121, 'Suresh', 'Pillai', 38, 'Male', 'suresh@gmail.com', 9876543230, 'IT', 'Manager', 95000, 15000, 'Pune', '2015-02-14', 'Active', 'M101', 15),
(122, 'Harini', 'Shankar', 22, 'Female', 'harini@gmail.com', 9876543231, 'Finance', 'Intern', 18000, 1000, 'Chennai', '2024-06-01', 'Active', NULL, 0),
(123, 'Bala', 'Krishnan', 34, 'Male', 'bala@gmail.com', 9876543232, 'Operations', 'Supervisor', 58000, NULL, 'Madurai', '2019-04-27', 'Active', 'M106', 7),
(124, 'Aishwarya', 'Raj', 28, 'Female', 'aishwarya@gmail.com', 9876543233, 'IT', 'Developer', NULL, 5000, 'Bangalore', '2020-09-13', 'Active', 'M107', 4),
(125, 'Naveen', 'Kumar', 31, 'Male', 'naveen@gmail.com', NULL, 'Sales', 'Analyst', 47000, 4500, NULL, '2021-11-08', 'Inactive', 'M104', 5);
INSERT INTO employee_details(
           employee_id, first_name, last_name, age, gender,
           email, contact_number, department, job_role, salary, 
           bonus, city, joining_date, employment_status,
           manager_id, experience
)
VALUE 
(126, 'Rithika', 'Mohan', 29, 'Female', 'rithika@gmail.com', 9876543240, 'Cybersecurity', 'Security Analyst', 62000, NULL, 'Trichy', '2022-09-15', 'Active', 'M108', 4);
SET sql_safe_updates = 0;
UPDATE employee_details
SET salary = 60000 
WHERE employee_id = 126;
UPDATE employee_details
SET city = "Manipal" 
WHERE department = "Operations";
UPDATE employee_details 
SET bonus = bonus + 2000
WHERE department = "IT";
UPDATE employee_details
SET employment_status = "Inactive"
WHERE employee_id = 103 ;
DELETE FROM employee_details 
WHERE employee_id = 111;
SELECT * FROM employee_details;
SELECT first_name, last_name, department, salary FROM employee_details;
SELECT * FROM employee_details
WHERE salary > 50000;
SELECT * FROM employee_details 
WHERE salary <= 40000;
SELECT * FROM employee_details
WHERE department = "IT";
SELECT * FROM employee_details
WHERE city = "Chennai";
SELECT * FROM employee_details
WHERE age BETWEEN 22 AND 30;
SELECT * FROM employee_details
WHERE salary BETWEEN 30000 AND 60000;
SELECT * FROM employee_details
WHERE department IN ("IT","HR","Finance");
SELECT * FROM employee_details
WHERE employment_status = "Inactive";
SELECT * FROM employee_details
WHERE department = "IT" AND salary > 50000;
SELECT * FROM employee_details
WHERE city = "Chennai" OR city = "Bangalore";
SELECT * FROM employee_details
WHERE gender = "Female" AND salary > 40000;
SELECT * FROM employee_details
WHERE NOT city = "Chennai";
SELECT * FROM employee_details
WHERE age > 25 AND salary < 60000;
SELECT * FROM employee_details
WHERE first_name LIKE "A%";
SELECT * FROM employee_details
WHERE last_name LIKE "%a";
SELECT * FROM employee_details
WHERE email LIKE "%gmail%";
SELECT * FROM employee_details 
WHERE job_role LIKE "%Manager%";
SELECT * FROM employee_details 
WHERE bonus IS NULL;
SELECT * FROM employee_details 
WHERE bonus IS NOT NULL;
SELECT * FROM employee_details 
WHERE manager_id IS NOT NULL;
SELECT * FROM employee_details ORDER BY salary;
SELECT * FROM employee_details ORDER BY salary DESC;
SELECT * FROM employee_details ORDER BY first_name;
SELECT * FROM employee_details ORDER BY salary DESC LIMIT 5;
SELECT * FROM employee_details ORDER BY salary LIMIT 5;
SELECT * FROM employee_details LIMIT 10;
SELECT * FROM employee_details LIMIT 5 OFFSET 10;
SELECT department,COUNT(*) AS number_of_employees FROM employee_details 
GROUP BY department;
SELECT department,AVG(salary) AS average_salary FROM employee_details 
GROUP BY department;
SELECT department,MAX(salary) AS maximum_salary FROM employee_details 
GROUP BY department;
SELECT department,MIN(salary) AS minimum_salary FROM employee_details 
GROUP BY department;
SELECT department,SUM(salary) AS total_salary FROM employee_details 
GROUP BY department;
SELECT * FROM employee_details 
WHERE city = "Chennai" 
ORDER BY salary DESC LIMIT 3;
SELECT * FROM employee_details 
WHERE employment_status = "Active" AND salary BETWEEN 40000 AND 70000;
SELECT * FROM employee_details 
WHERE gender = "Female" AND department = "IT" OR department = "HR" 
ORDER BY salary DESC;
SELECT * FROM employee_details 
WHERE bonus IS NULL AND salary > 50000;
SELECT city,COUNT(*) AS employee_count FROM employee_details 
GROUP BY city 
ORDER BY employee_count DESC;
SELECT gender,AVG(salary) AS average_salary FROM employee_details 
GROUP BY gender;
SELECT * FROM employee_details 
WHERE employment_status != "Inactive" 
ORDER BY salary DESC LIMIT 5;
SELECT department,COUNT(*) FROM employee_details 
GROUP BY department 
HAVING COUNT(*)>3;