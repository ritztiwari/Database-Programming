-- DDL Commands in SQL Server: CREATE, ALTER, DROP, TRUNCATE

-- using CREATE command to create a new database named Demo
CREATE DATABASE Demo

-- using ALTER command to change the name of the database from PracticeDB to PraciceDB1
ALTER DATABASE Demo MODIFY NAME = Demo1

-- using Demo1 database to create tables & store data in it.
USE Demo1

--using CREATE command to create a new table named Employee in PracticeDB1 database
CREATE TABLE Employee (
	ID int,
	LastName varchar(255),
	FirstName varchar(255),
	Age int
)

--inserting the data into the employee table.
INSERT INTO Employee (ID, LastName, FirstName, Age) 
VALUES (1, 'Rishabh', 'Tiwari', 30),
	   (2, 'Uday', 'Gupta', 25);
	
-- SELECT is a DQL command to retrieve data from the Employee table
SELECT * FROM Employee 

-- using ALTER to add a new column named Address to the Employee table
ALTER TABLE Employee ADD Address varchar(255)

-- using ALTER-DROP command to delete the Address column from the Employee table
ALTER TABLE Employee DROP COLUMN Address

-- using TRUNCATE command to delete all the records from the Employee table
TRUNCATE TABLE Employee

-- gives empty result set because all records have been deleted from the Employee table
SELECT * FROM Employee 

-- using DROP command for table
DROP TABLE Employee

-- using DROP command to delete the database PracticeDB1 by first switching to the master database and then dropping the PracticeDB1 database
use master
DROP DATABASE Demo1