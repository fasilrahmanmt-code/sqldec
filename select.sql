CREATE DATABASE company_db;
USE company_db;

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    salary DECIMAL(10,2),
    city VARCHAR(50)
);

INSERT INTO employees (emp_id, emp_name, age, department, salary, city)
VALUES
(1, 'Rahul', 25, 'IT', 30000, 'Kochi'),
(2, 'Arun', 28, 'HR', 35000, 'Calicut'),
(3, 'Fasil', 22, 'IT', 25000, 'Malappuram'),
(4, 'Nikhil', 26, 'Sales', 28000, 'Thrissur'),
(5, 'Akhil', 24, 'IT', 32000, 'Kozhikode'),
(6, 'Adil', 29, 'Finance', 40000, 'Kannur'),
(7, 'Vishnu', 27, 'HR', 37000, 'Palakkad'),
(8, 'Shamil', 23, 'Sales', 26000, 'Kochi'),
(9, 'Rashid', 30, 'Finance', 45000, 'Calicut'),
(10, 'Amal', 25, 'IT', 33000, 'Malappuram');

select * from employees;