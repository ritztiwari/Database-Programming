-- DML commands in SQL Server: Insert, Update, Delete

--creating a new database for practicing DML commands named demo. 
create database Demo;

--entering the demo database to use its tables.
USE Demo;

--creating a table names employee.
CREATE TABLE Employee(
	Id INT PRIMARY KEY,
	Name VARCHAR(50),
	Age INT,
	Department VARCHAR(50)
)
-- using go keyword to process it as a batch.
GO

-- Insert data into the Employee table
-- Insert multiple rows at once
INSERT INTO Employee (Id, Name, Age, Department) 
VALUES (1, 'Rishabh Tiwari', 21, 'IT'),
	   (2, 'Hardik Varshney', 23, 'Marketing'),
	   (3,'Uday Gupta',22,'HR');
GO

-- printing the table
SELECT * FROM Employee

-- Update data in the Employee table
UPDATE Employee SET Age = 23 WHERE Id = 1
UPDATE Employee SET Department = 'Human Resources' WHERE Age >= 22

SELECT * FROM Employee

-- Delete data from the Employee table
DELETE FROM Employee WHERE Id = 3
DELETE FROM Employee WHERE Department = 'Marketing'
SELECT * FROM Employee