-- 1 MARKS
-- 16) c) DELETE
-- 17) c) DROP
-- 18) d) non- null values
-- 19) c) unique
-- 20) b) commit
-- 21) 
-- 22) c) MATCH
-- 23) c) Current date & time 
-- 24) d) UNION()   
-- 25) c) FOREIGN KEY 
-- 26) a) INNER JOIN 
-- 27) d) CONCAT() 
-- 28) c) Correlated Subquery 
-- 29) 
-- 30) b) Only when called manually 

-- 2 MARKS
-- 6 Differentiate between DDL and DML commands with examples.
--  DDL (Data Definition Language):*Used to define or change the structure of the database (tables, schema).
-- Example: `CREATE TABLE Students (ID INT, Name VARCHAR(50));`
-- DML (Data Manipulation Language):** Used to insert, update, delete, or retrieve data from tables.
-- Example: `INSERT INTO Students VALUES (1, 'Rahul');`

-- 7	Write a query to fetch the second highest salary from an employee table. 
-- SELECT MAX(salary) AS Second_Highest_Salary
-- FROM employee
-- WHERE salary < (SELECT MAX(salary) FROM employee);

-- 8	Explain the difference between INNER JOIN and LEFT JOIN with an example. 
-- INNER JOIN: Returns only the rows that have matching values in both tables.
-- LEFT JOIN: Returns all rows from the left table, and matching rows from the right table. If no match, NULL is shown.

-- 9	What is a Trigger in MySQL? Give a use case. 
-- A trigger is a stored program that automatically executes (fires) in response to certain events (INSERT, UPDATE, DELETE) on a table.

-- 10 	Why is Normalization important? Explain with an example. 
-- Normalization: It is the process of organizing data to remove redundancy and ensure consistency.
-- Example: Instead of storing courses in one table with repeated values, split into Students and Courses tables to avoid duplication.


-- 10 marks
-- a)
create database company;
use company;
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50) NOT NULL
);

-- b)
INSERT INTO Departments (dept_id, dept_name)
VALUES (1, 'Sales'),
       (2, 'IT'),
       (3, 'HR'),
       (4, 'Finance');

-- c)
create table Employee (
  emp_id int primary key,
  emp_name varchar (50),
  dep_id int,
  salary int,
  hiring_date int
  );
  
  insert into Employee (emp_id,emp_name,dep_id,salary,hiring_date)
  values (101,'john',1,50000 ,2018-05-12 ),
  (102,'amit',2,65000 ,2017-03-20 ),
  (103, 'sara',2,72000,2019-08-15  ),
  (104,'lina',3,48000, 2020-01-10 ),
  (105,'raj',4,55000 ,2016-09-25 ),
  (106,'emma',1,60000 ,2015-11-02 );
  
SELECT e.emp_name, d.dept_name
FROM Employee e
JOIN Departments d
ON e.dep_id = d.dept_id;

-- d)Write a query to find the highest salary using an aggregate func on. 
SELECT MAX(salary) AS Highest_Salary
FROM Employee;

-- e)Write a subquery to fetch the employees who earn more than the average salary. 
SELECT emp_name, salary
FROM Employee
WHERE salary > (SELECT AVG(salary) FROM Employee);

-- f)Create a view named emp_salary_view to display emp_name, dept_name, salary.
 CREATE VIEW emp_salary_view AS
SELECT e.emp_name, d.dept_name, e.salary
FROM Employee e
JOIN Departments d
ON e.dep_id = d.dept_id;

-- g)Write a stored procedure named GetDeptEmployees that accepts a dept_id and returns all employee names in that department. 
DELIMITER \\

CREATE PROCEDURE GetDeptEmployees(IN p_dept_id INT)
BEGIN
    SELECT emp_name
    FROM Employee
    WHERE dep_id = p_dept_id;
END //

DELIMITER ;

-- h)Write a user-defined func on YearWorked(hire_date) that calculates the number of years an employee has worked in the company. 
CREATE FUNCTION YearWorked(hiring_date DATE)
RETURNS INT
RETURN TIMESTAMPDIFF(YEAR, hiring_date, CURDATE());

-- i)Create a trigger that automa cally inserts a record into a endance table with status = 'Present' whenever a new employee is added. 
create table attendence (
 a_id int,
 emp_id int primary key,
 a_date int,
 a_status varchar
 );
insert into attendence(a_id,emp_id,a_date,a_status)
values(1,101 ,	2025-09-01, 'Present'),
 (2,	102 ,	2025-09-01, 'Absent' ),
 (3	,103 	,2025-09-01,' Present' ),
 (4	,104 ,	2025-09-01, 'Present' ),
 (5	,105 ,	2025-09-01, 'Present' ),
 (6,	106 	,2025-09-01 ,'Present' );

CREATE TRIGGER after_employee_insert
AFTER INSERT ON Employee
FOR EACH ROW
INSERT INTO attendance(emp_id, status)
VALUES (NEW.emp_id, 'Present');

-- j)Write a query using string func on to display employee names in uppercase. 
SELECT upper(emp_name) AS Employee_Name_Upper
FROM Employee;

