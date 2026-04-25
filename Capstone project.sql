DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Employees(
  emp_id TEXT PRIMARY KEY,
  emp_name TEXT,
  dept_id TEXT,
  salary REAL,
  age INTEGER
);

CREATE TABLE Departments(
  dept_id TEXT PRIMARY KEY,
  dept_name TEXT,
  location TEXT
);

INSERT INTO Departments VALUES
("D01","HR","Lahore"),
("D02","IT","Karachi"),
("D03","Finance","Islamabad"),
("D04","Marketing","Rawalpindi");

INSERT INTO Employees VALUES
("E01","Ali Khan","D01",50000,25),
("E02","Sara Ahmed","D02",70000,30),
("E03","John Smith","D01",55000,28),
("E04","Emma Watson","D03",80000,35),
("E05","David Lee","D02",75000,32),
("E06","Ayesha Malik","D04",65000,29);

SELECT * FROM Employees;
SELECT * FROM Departments;

SELECT * FROM Employees WHERE salary > 60000;
SELECT * FROM Employees WHERE dept_id = "D02";

SELECT * FROM Employees ORDER BY salary DESC;
SELECT * FROM Employees ORDER BY age ASC;

SELECT Employees.emp_name, Departments.dept_name, Employees.salary
FROM Employees
JOIN Departments ON Employees.dept_id = Departments.dept_id;

SELECT Employees.emp_name, Departments.location
FROM Employees
JOIN Departments ON Employees.dept_id = Departments.dept_id
WHERE Departments.location = "Karachi";

SELECT AVG(salary) FROM Employees;
SELECT SUM(salary) FROM Employees;
SELECT MAX(salary) FROM Employees;

SELECT dept_id, AVG(salary)
FROM Employees
GROUP BY dept_id;

UPDATE Employees
SET salary = salary + 5000
WHERE dept_id = "D02";

DELETE FROM Employees
WHERE age > 34;

SELECT * FROM Employees;