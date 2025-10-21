CREATE DATABASE UniversityDB;

USE UniversityDB;

-- departments table
CREATE TABLE Departments (
    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE,
    OfficeLocation VARCHAR(100),
    HeadOfDepartment VARCHAR(100),
    CreatedAt DATE DEFAULT GETDATE()
);

-- lecturers table
CREATE TABLE Lecturers (
    LecturerID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    DepartmentID INT FOREIGN KEY REFERENCES Departments(DepartmentID) ON DELETE SET NULL ON UPDATE CASCADE,
    HireDate DATE NOT NULL,
    Salary DECIMAL(10,2) CHECK (Salary >= 0),
    Office NVARCHAR(50)
);

-- courses table
CREATE TABLE Courses (
    CourseID INT IDENTITY(1,1) PRIMARY KEY,
    CourseCode VARCHAR(20) UNIQUE NOT NULL,
    CourseName VARCHAR(100) NOT NULL,
    CreditHours INT CHECK (CreditHours BETWEEN 1 AND 6),
    DepartmentID INT FOREIGN KEY REFERENCES Departments(DepartmentID),
    LecturerID INT FOREIGN KEY REFERENCES Lecturers(LecturerID),
    Semester NVARCHAR(20)
);

-- students table
CREATE TABLE Students (
    StudentID INT IDENTITY(1,1) PRIMARY KEY,
    AdmissionNumber VARCHAR(20) UNIQUE NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Gender CHAR(1) CHECK (Gender IN ('M','F')),
    DateOfBirth DATE,
    Email VARCHAR(100) UNIQUE NOT NULL,
    DepartmentID INT FOREIGN KEY REFERENCES Departments(DepartmentID),
    AdmissionDate DATE DEFAULT GETDATE(),
    Scholarship BIT DEFAULT 0
);

-- enrollments table
CREATE TABLE Enrollments (
    EnrollmentID INT IDENTITY(1,1) PRIMARY KEY,
    StudentID INT FOREIGN KEY REFERENCES Students(StudentID) ON DELETE CASCADE,
    CourseID INT FOREIGN KEY REFERENCES Courses(CourseID) ON DELETE CASCADE,
    EnrollmentDate DATE DEFAULT GETDATE(),
    Grade CHAR(1) CHECK (Grade IN ('A','B','C','D','E','F')),
    Semester VARCHAR(20)
);

INSERT INTO Departments (DepartmentName, OfficeLocation, HeadOfDepartment) VALUES
('Computer Science', 'Block A', 'Dr. Githinji'),
('Information Technology', 'Block B', 'Dr. Boaz'),
('Business Administration', 'Block C', 'Dr. Wanyama'),
('Mathematics', 'Block D', 'Dr. Opulu'),
('Physics', 'Block E', 'Dr. Anyasi');

SELECT * FROM Students;
GO