CREATE DATABASE Dz2604
USE Dz2604

CREATE TABLE Patients (
    PatientID INT PRIMARY KEY IDENTITY(1, 1),
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Age INT,
    Department VARCHAR(50),
    AdmissionDate DATE,
    DischargeDate DATE,
    Disease VARCHAR(100),
    Doctor VARCHAR(50),
    MobileOperator VARCHAR(50)
);

INSERT INTO [Patients] VALUES
('Ivan', 'Petrenko', 34, 'Cardiology', '2026-03-01', NULL, 'Hypertension', 'Kovalenko', 'Kyivstar'),
('Olena', 'Romanenko', 28, 'Surgery', '2026-02-10', '2026-03-05', 'Appendicitis', 'Bondar', 'Vodafone'),
('Maksym', 'Pavlenko', 19, 'Therapy', '2026-01-15', NULL, 'Flu', 'Ivanenko', 'Lifecell'),
('Anna', 'Rudenko', 45, 'Neurology', '2025-11-20', '2025-12-15', 'Migraine', 'Sydorenko', 'Kyivstar'),
('Serhii', 'Polishchuk', 52, 'Cardiology', '2026-04-01', NULL, 'Ischemia', 'Kovalenko', 'Vodafone'),
('Mariia', 'Rybak', 31, 'Surgery', '2025-10-05', '2025-11-10', 'Fracture', 'Bondar', 'Lifecell'),
('Oleh', 'Parkhomenko', 40, 'Therapy', '2026-03-15', NULL, 'Bronchitis', 'Ivanenko', 'Kyivstar'),
('Iryna', 'Romaniuk', 22, 'Neurology', '2025-12-01', '2026-01-10', 'Insomnia', 'Sydorenko', 'Vodafone'),
('Dmytro', 'Petrov', 60, 'Cardiology', '2025-09-15', '2025-10-20', 'Heart Attack', 'Kovalenko', 'Kyivstar'),
('Kateryna', 'Pylypenko', 27, 'Therapy', '2026-04-05', NULL, 'Tonsillitis', 'Ivanenko', 'Lifecell');

SELECT * FROM Patients;

SELECT * FROM Patients
WHERE Department = 'Cardiology';

SELECT DISTINCT Department
FROM Patients;

SELECT * FROM Patients
WHERE DischargeDate IS NULL AND DATEDIFF(DAY, AdmissionDate, GETDATE()) > 30
ORDER BY AdmissionDate ASC;

SELECT * FROM Patients
WHERE MONTH(DischargeDate) = MONTH(GETDATE()) - 1 AND YEAR(DischargeDate) = YEAR(GETDATE());

SELECT * FROM Patients
WHERE Department = 'Surgery' AND AdmissionDate BETWEEN '2025-10-01' AND '2025-12-31';

SELECT TOP 1 * FROM Patients
ORDER BY Age ASC;

SELECT * FROM Patients
WHERE Department IN ('Cardiology', 'Surgery', 'Therapy');

SELECT * FROM Patients
WHERE LastName LIKE 'R%';

SELECT * FROM Patients
WHERE Doctor = 'Kovalenko'
AND Disease = 'Ischemia';

SELECT * FROM Patients
WHERE MobileOperator = 'Kyivstar';

UPDATE Patients
SET Department = 'CardioCenter'
WHERE Department = 'Cardiology';

DELETE FROM Patients
WHERE DischargeDate IS NOT NULL AND DATEDIFF(MONTH, DischargeDate, GETDATE()) > 6;



CREATE TABLE [Faculties] 
(
[Id] INT PRIMARY KEY IDENTITY(1, 1),
[Dean] NVARCHAR(60) NOT NULL,
[Name] NVARCHAR(60) NOT NULL
)

CREATE TABLE [Departments] 
(
[Id] INT PRIMARY KEY IDENTITY(1, 1),
[Financing] DECIMAL(10,2) NULL,
[Name] NVARCHAR(60) NOT NULL
)

CREATE TABLE [Groups] 
(
[Id] INT PRIMARY KEY IDENTITY(1, 1),
[Name] NVARCHAR(60) NOT NULL,
[Rating] INT,
[Year] INT
)

CREATE TABLE [Teachers] (
[Id] INT PRIMARY KEY IDENTITY(1, 1),
[EmploymentDate] DATE,
[IsAssistant] BIT,
[IsProfessor] BIT,
[Name] NVARCHAR(60) NOT NULL,
[Position] NVARCHAR(60),
[Premium] DECIMAL(10,2),
[Salary] DECIMAL(10,2),
[Surname] NVARCHAR(60) NOT NULL,
)

INSERT INTO Faculties VALUES
('Ivanenko', 'Computer Science'),
('Petrenko', 'Economics'),
('Kovalenko', 'Mathematics');

INSERT INTO Departments (Financing, Name) VALUES
(10000, 'Software Development'),
(30000, 'Cybersecurity'),
(15000, 'Mathematics Department'),
(9000, 'Physics Department')

INSERT INTO Groups VALUES
('C-101', 5, 1),
('C-501', 3, 5),
('C-502', 4, 5),
('C-201', 2, 2)

INSERT INTO Teachers VALUES
('1998-05-10', 1, 0, 'Ivan', 'Assistant', 200, 500, 'Petrenko'),
('2005-09-01', 0, 1, 'Oleh', 'Professor', 400, 1200, 'Kovalenko'),
('1995-03-15', 1, 0, 'Anna', 'Assistant', 150, 540, 'Ivanenko'),
('1999-11-20', 1, 0, 'Serhii', 'Assistant', 180, 530, 'Bondarenko'),
('1997-02-12', 0, 1, 'Mykola', 'Professor', 500, 1500, 'Shevchenko')


SELECT * FROM [Faculties]
SELECT * FROM [Departments]
SELECT * FROM [Teachers]
SELECT * FROM [Groups]

SELECT Name, Financing, Id FROM Departments

SELECT Name AS 'Group name', Rating AS 'Group rating' FROM Groups

SELECT Surname, (Premium * 100 / Salary) AS PremiumPercent, ((Salary + Premium) * 100 / Salary) AS TotalPercent
FROM Teachers

SELECT 'The dean of faculty ' + Name + ' is ' + Dean + '.' AS FacultyInfo
FROM Faculties;

SELECT Surname FROM Teachers WHERE IsProfessor = 1 AND Salary > 1050

SELECT Name FROM Departments WHERE Financing < 11000 OR Financing > 25000

SELECT Name FROM Faculties WHERE Name != 'Computer Science'

SELECT Surname, Position FROM Teachers WHERE IsProfessor = 0

SELECT Surname, Position, Salary, Premium FROM Teachers WHERE IsAssistant = 1 AND Premium BETWEEN 160 AND 550

SELECT Surname, Salary FROM Teachers WHERE IsAssistant = 1

SELECT Surname, Position FROM Teachers WHERE EmploymentDate < '2000-01-01'

SELECT Name AS 'Name of Department' FROM Departments WHERE Name < 'Software Development'

SELECT Surname FROM Teachers WHERE IsAssistant = 1 AND (Salary + Premium) <= 1200

SELECT Name FROM Groups WHERE Year = 5 AND Rating BETWEEN 2 AND 4

SELECT Surname FROM Teachers WHERE IsAssistant = 1 AND (Salary < 550 OR Premium < 200)

DROP TABLE [Faculties]
DROP TABLE [Departments]
DROP TABLE [Teachers]
DROP TABLE [Groups]