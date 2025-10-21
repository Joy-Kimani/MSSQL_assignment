MSSQL ASSIGNMENT
Scenario
The university needs a database to manage students, courses, lecturers, enrollments, and departments.
You are to create and manage a database called UniversityDB that handles all these operations.

TASK 1: Database Design
Design an ERD (Entity Relationship Diagram) showing:
    • Tables (entities)
    • Fields (attributes)
    • Primary and foreign key relationships
    • Cardinalities (one-to-many, many-to-many, etc.)
Include at least five main entities:
    1. Students
    2. Lecturers
    3. Courses
    4. Departments
    5. Enrollments
Each table must have a primary key, relevant data types, and constraints (NOT NULL, UNIQUE, CHECK, DEFAULT, etc.).

Table and Column Descriptions
🧍‍♂️Students Table
Column	Description
StudentID	Unique identifier for each student (Primary Key, Auto Increment)
AdmissionNumber	Unique student admission number
FirstName	Student’s first name
LastName	Student’s last name
Gender	Gender of the student (M/F)
DateOfBirth	Student’s date of birth
Email	Unique email address
DepartmentID	Links to Department table (Foreign Key)
AdmissionDate	Date student was admitted (default to current date)
Scholarship	TRUE/FALSE flag for scholarship eligibility
PhoneNumber	Student contact number (to be added later in Task 5)

Lecturers Table
Column	Description
LecturerID	Unique identifier for each lecturer (Primary Key)
FirstName	Lecturer’s first name
LastName	Lecturer’s last name
Email	Unique email for lecturer
DepartmentID	Links to Department table (Foreign Key)
HireDate	Date the lecturer was hired
Salary	Lecturer’s salary amount
Office	Lecturer’s office room or block

Courses Table
Column	Description
CourseID	Unique identifier for each course (Primary Key)
CourseCode	Unique course code (e.g., CSC101)
CourseName	Name/title of the course
CreditHours	Number of credit hours (1–6)
DepartmentID	Links to Department table (Foreign Key)
LecturerID	Lecturer assigned to teach the course (Foreign Key)
Semester	Semester in which the course is offered

 Departments Table
Column	Description
DepartmentID	Unique identifier (Primary Key)
DepartmentName	Name of the department
OfficeLocation	Location or building of the department
HeadOfDepartment	Name or ID of the head of department
CreatedAt	Date the department record was created (default to current date)

Enrollments Table
Column	Description
EnrollmentID	Unique identifier (Primary Key)
StudentID	Links to Student table (Foreign Key)
CourseID	Links to Course table (Foreign Key)
EnrollmentDate	Date of enrollment (default to current date)
Grade	Grade obtained by the student (A, B, C, D, E, F)
Semester	The semester in which enrollment took place

🧩 TASK 2: Create the Database and Tables
Based on your design:
    • Create a new database named UniversityDB.
    • Create all required tables with appropriate columns and constraints.
    • Apply relationships using foreign keys.
    • Use appropriate data types for text, numbers, and dates.
📝 Hint: Ensure referential integrity and cascading behavior where necessary.

🧩 TASK 3: Populate the Database
Insert meaningful data:
    • At least 5 departments
    • At least 6 lecturers (each assigned to one department)
    • At least 8 courses (each linked to a department and taught by a lecturer)
    • At least 10 students
    • At least 15 enrollment records
📝 Each student can be enrolled in multiple courses. Ensure no duplicates.

🧩 TASK 4: Data Retrieval (SELECT Queries)
Write SQL queries to answer the following questions:
    1. List all students, ordered by registration date (newest first).
    2. Retrieve all male students enrolled in any Computer Science course.
    3. Show the number of students in each department.
    4. Display each course and the name of the lecturer teaching it.
    5. List students who have not enrolled in any course.
    6. Retrieve all lecturers who teach more than 2 courses.
    7. Find the department offering the highest number of courses.
    8. Display all enrollments with student name, course title, lecturer name, and grade.
    9. Show students whose email domain is “@gmail.com”.
    10. Retrieve all students born after the year 2000.

🧩 TASK 5: Data Manipulation
Perform the following updates:
    1. Add a new column for PhoneNumber in the Students table.
    2. Change one student’s department.
    3. Update all students in “Information Technology” to have Scholarship = TRUE.
    4. Remove a lecturer who has no assigned courses.
    5. Update grades for all students who scored below 50 to “FAIL”.

🧩 TASK 6: Table Modification and Maintenance
    1. Rename the Courses table to Subjects.
    2. Drop a constraint from the Students table.
    3. Temporarily remove all enrollment data (without deleting the table).
    4. Permanently delete the Enrollments table and recreate it from scratch.
    5. Backup the UniversityDB database.

🧩 TASK 7: Reporting Queries
Write queries to generate management-style reports:
    1. Department performance report — show each department, total students, and average grade.
    2. Lecturer workload report — show each lecturer and number of courses they teach.
    3. Enrollment summary — show total enrollments per semester.
    4. Course popularity report — top 3 most-enrolled courses.
    5. Gender distribution of students in each department.

🧩 TASK 9: Documentation
Prepare a short report that includes:
    • ERD diagram
    • Table structures and relationships
    • SQL queries used