create database studentdb1;
USE studentdb1;

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    EnrollmentDate DATE
);

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY IDENTITY(1,1),
    DepartmentName VARCHAR(100) NOT NULL,
    Location VARCHAR(100),
    EstablishedDate DATE
);

INSERT INTO Departments (DepartmentName, Location, EstablishedDate)
VALUES 
('Computer Science', 'Building A', '2010-01-01'),
('Electrical Engineering', 'Building B', '2012-05-20'),
('Business Administration', 'Building C', '2015-03-15'),
('Mechanical Engineering', 'Building A', '2011-09-10'),
('Mathematics', 'Building D', '2018-02-01');

SELECT * FROM Departments;

INSERT INTO Students (StudentID, FirstName, LastName, EnrollmentDate)
VALUES 
(1, 'Abdullah', 'Mahmud', '2024-01-10'),
(2, 'Sajid', 'Ahmed', '2024-01-12'),
(3, 'Nila', 'Sultana', '2024-02-05'),
(4, 'Kamal', 'Hassan', '2024-02-15'),
(5, 'Fatima', 'Zohra', '2024-03-01');


-- View the results
SELECT * FROM Students;


