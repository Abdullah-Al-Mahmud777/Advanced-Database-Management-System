USE shuvo;

CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50)
);

CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    username VARCHAR(50),
    salary DECIMAL(10, 2),
    hire_date DATE,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    emp_id INT,
    project_name VARCHAR(50),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id)
);

DELETE FROM Projects;
DELETE FROM Employees;
DELETE FROM Departments;
GO
INSERT INTO Departments (dept_id, dept_name, location) VALUES 
(1, 'IT', 'Dhaka'), 
(2, 'HR', 'Sylhet'), 
(3, 'Sales', 'Chittagong');

INSERT INTO Employees (emp_id, username, salary, hire_date, dept_id) VALUES 
(101, 'ABBYY', 50000, '2020-01-15', 1), 
(102, 'KOBEY', 60000, '2021-05-20', 1), 
(103, 'admin', 45000, '2025-01-01', 2),
(104, 'userB', 70000, '2019-11-10', 1);


INSERT INTO Projects (project_id, emp_id, project_name) VALUES 
(1, 101, 'Cloud Sync'), 
(2, 102, 'Security Up');

SELECT * FROM Departments;

SELECT * FROM Employees;

SELECT * FROM Employees 
WHERE username LIKE '__B%Y' AND LEN(username) >= 5;

SELECT emp_id FROM Employees 
WHERE DATEDIFF(YEAR, hire_date, GETDATE()) > 3

INTERSECT


SELECT emp_id FROM Projects;

SELECT d.dept_name, COUNT(p.emp_id) AS total_project_employees
FROM Departments d
JOIN Employees e ON d.dept_id = e.dept_id
JOIN Projects p ON e.emp_id = p.emp_id
GROUP BY d.dept_name
HAVING COUNT(p.emp_id) >= 2;

UPDATE Employees 
SET dept_id = NULL 
WHERE dept_id IN (SELECT dept_id FROM Departments WHERE location = 'Dhaka');

DELETE FROM Departments 
WHERE location = 'Dhaka';


UPDATE Employees
SET salary = CASE 
    WHEN salary < (SELECT AVG(salary) FROM (SELECT salary FROM Employees) AS temp) 
    THEN salary * 1.15
    ELSE salary * 1.07
END;

SELECT e.username, d.dept_name, p.project_name
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id
JOIN Projects p ON e.emp_id = p.emp_id;

SELECT d.dept_name
FROM Departments d
LEFT JOIN Employees e ON d.dept_id = e.dept_id
WHERE e.emp_id IS NULL;

SELECT username, salary 
FROM Employees 
WHERE salary BETWEEN 50000 AND 70000
ORDER BY salary DESC;

SELECT dept_id, SUM(salary) AS total_spending
FROM Employees
GROUP BY dept_id
HAVING SUM(salary) > 100000;

SELECT username, salary 
FROM Employees 
WHERE salary > (
    SELECT AVG(salary)
    FROM Employees
    WHERE dept_id = 1
);

SELECT d.dept_name, MAX(e.salary) AS highest_salary
FROM Departments d
JOIN Employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

SELECT username 
FROM Employees 
WHERE emp_id NOT IN (SELECT emp_id FROM Projects);

SELECT d.dept_name, MAX(e.salary) AS Highest_Salary, MIN(e.salary) AS Lowest_Salary
FROM Departments d
JOIN Employees e ON d.dept_id = e.dept_id
GROUP BY d.dept_name;

SELECT username, hire_date 
FROM Employees 
WHERE MONTH(hire_date) = 1;

SELECT username, salary 
FROM Employees 
WHERE salary > (SELECT AVG(salary) FROM Employees);

SELECT p.project_name, d.location
FROM Projects p
JOIN Employees e ON p.emp_id = e.emp_id
JOIN Departments d ON e.dept_id = d.dept_id;

SELECT TOP 3 username, salary 
FROM Employees 
ORDER BY salary DESC;

SELECT username, salary,
    CASE 
        WHEN salary >= 60000 THEN 'Senior'
        ELSE 'Junior'
    END AS Status
FROM Employees;

SELECT MAX(salary) 
FROM Employees 
WHERE salary < (SELECT MAX(salary) FROM Employees);


SELECT username + ' was hired in ' + CAST(YEAR(hire_date) AS VARCHAR) AS Hire_Info
FROM Employees;


SELECT e1.username, e1.salary
FROM Employees e1, Employees e2
WHERE e2.emp_id = 101 AND e1.salary > e2.salary;




