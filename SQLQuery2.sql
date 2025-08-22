USE [Academy_2]
GO

CREATE TABLE Departments(
id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
financing MONEY NOT NULL
	CONSTRAINT DF_financing_default DEFAULT (0)
	CONSTRAINT CK_financing_nonNegative CHECK (financing >= 0),
	
[name] NVARCHAR(100) NOT NULL
	CONSTRAINT CK_name_isNotEmpty CHECK ([name] <> '')
);


CREATE TABLE Faculties(
id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
dean NVARCHAR(MAX) NOT NULL
	CONSTRAINT CK_dean_isNotEmpty CHECK (dean <> ''),
[name] NVARCHAR(100) NOT NULL
	CONSTRAINT CK_name_isNotEmpty CHECK ([name] <> '')
	CONSTRAINT UQ_name_unique UNIQUE
);

CREATE TABLE Groups(
id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
[name] NVARCHAR(10) NOT NULL
	CONSTRAINT CK_Groups_name_isNotEmpty CHECK ([name] <> '')
	CONSTRAINT UQ_Groups_name_unique UNIQUE,
rating INT NOT NULL
	CONSTRAINT CK_rating_range CHECK (rating >= 0 AND rating <= 5),
[year] INT NOT NULL
	CONSTRAINT CK_year_range CHECK ([year] >= 1 and [year] <= 5)
);


CREATE TABLE Teachers(
id INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
employmentDate DATE NOT NULL
	CONSTRAINT CK_employmentDate_date CHECK (employmentDate >= '1990-01-01'),
isAssistant BIT NOT NULL
	CONSTRAINT DF_isAssistant_default DEFAULT (0),
isProfessor BIT NOT NULL
	CONSTRAINT DF_isProfessor_default DEFAULT(0),
[name] NVARCHAR(MAX) NOT NULL
	CONSTRAINT CK_Teachers_name_isNotEmpty CHECK ([name] <> ''),
position NVARCHAR(MAX) NOT NULL
	CONSTRAINT CK_position_isNotEmpty CHECK (position <> ''),
premium MONEY NOT NULL
	CONSTRAINT DF_premium_default DEFAULT (0)
	CONSTRAINT CK_premium_nonNegative CHECK (premium >= 0),
salary MONEY NOT NULL
	CONSTRAINT CK_salary_positive CHECK (salary > 0),
surname NVARCHAR(MAX) NOT NULL
	CONSTRAINT CK_surname_notEmpty CHECK (surname <> '')
);
--1---2-------3------4----5-1--3-1-23-----6-----7---8----
SELECT surname, salary + premium AS totalPay
FROM Teachers
WHERE salary + premium > 9999
----31------12----9------2----2----3---3--5----1------1--