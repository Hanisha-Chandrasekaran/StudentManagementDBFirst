/* =====================================================================
   DB FIRST: the database is the source of truth.
   Run this script in SSMS BEFORE scaffolding the models.
   ===================================================================== */
IF DB_ID('StudentManagementDBFirstDB') IS NULL
    CREATE DATABASE StudentManagementDBFirstDB;
GO

USE StudentManagementDBFirstDB;
GO

/* ---------- Accounts (registered Students and Teachers) ---------- */
IF OBJECT_ID('dbo.Accounts', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Accounts
    (
        AccountId    INT IDENTITY(1,1) NOT NULL,
        Name         NVARCHAR(100)     NOT NULL,
        DateOfBirth  DATETIME2         NOT NULL,
        Designation  NVARCHAR(20)      NOT NULL,
        Email        NVARCHAR(150)     NOT NULL,
        PasswordHash NVARCHAR(500)     NOT NULL,
        CONSTRAINT PK_Accounts PRIMARY KEY (AccountId),
        CONSTRAINT UQ_Accounts_Email UNIQUE (Email),
        CONSTRAINT CK_Accounts_Designation CHECK (Designation IN ('Student', 'Teacher'))
    );
END
GO

/* ---------- Students (records managed by Teachers) ---------- */
IF OBJECT_ID('dbo.Students', 'U') IS NULL
BEGIN
    CREATE TABLE dbo.Students
    (
        StudentId INT IDENTITY(1,1) NOT NULL,
        Name      NVARCHAR(100)     NOT NULL,
        Age       INT               NOT NULL,
        Email     NVARCHAR(150)     NOT NULL,
        Course    NVARCHAR(100)     NOT NULL,
        CONSTRAINT PK_Students PRIMARY KEY (StudentId),
        CONSTRAINT UQ_Students_Email UNIQUE (Email),
        CONSTRAINT CK_Students_Age CHECK (Age BETWEEN 1 AND 120)
    );
END
GO

/* ---------- Sample data ---------- */
IF NOT EXISTS (SELECT 1 FROM dbo.Students)
BEGIN
    INSERT INTO dbo.Students (Name, Age, Email, Course) VALUES
    ('Arun Kumar',   21, 'arun.kumar@example.com',   'Computer Science'),
    ('Priya Sharma', 22, 'priya.sharma@example.com', 'Mathematics'),
    ('Ravi Verma',   20, 'ravi.verma@example.com',   'Physics');
END
GO

SELECT * FROM dbo.Students;
GO
