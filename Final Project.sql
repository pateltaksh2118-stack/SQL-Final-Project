DROP DATABASE IF EXISTS university_db;
CREATE DATABASE university_db;
USE university_db;

CREATE TABLE Departments (
    DepartmentID   INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Students (
    StudentID      INT PRIMARY KEY,
    FirstName      VARCHAR(50)  NOT NULL,
    LastName       VARCHAR(50)  NOT NULL,
    Email          VARCHAR(100) NOT NULL UNIQUE,
    BirthDate      DATE,
    EnrollmentDate DATE NOT NULL
);

CREATE TABLE Instructors (
    InstructorID INT PRIMARY KEY,
    FirstName    VARCHAR(50)  NOT NULL,
    LastName     VARCHAR(50)  NOT NULL,
    Email        VARCHAR(100) NOT NULL UNIQUE,
    DepartmentID INT,
    Salary       DECIMAL(10,2),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Courses (
    CourseID     INT PRIMARY KEY,
    CourseName   VARCHAR(100) NOT NULL,
    DepartmentID INT,
    Credits      INT NOT NULL,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Enrollments (
    EnrollmentID   INT PRIMARY KEY,
    StudentID      INT NOT NULL,
    CourseID       INT NOT NULL,
    EnrollmentDate DATE NOT NULL,
    UNIQUE (StudentID, CourseID),
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID) ON DELETE CASCADE,
    FOREIGN KEY (CourseID)  REFERENCES Courses(CourseID)   ON DELETE CASCADE
);

INSERT INTO Departments VALUES
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Physics');

INSERT INTO Students VALUES
(1,  'John',  'Doe',    'john.doe@email.com',    '2000-01-15', '2022-08-01'),
(2,  'Jane',  'Smith',  'jane.smith@email.com',  '1999-05-25', '2021-08-01'),
(3,  'Amit',  'Patel',  'amit.patel@email.com',  '2003-03-10', '2023-08-01'),
(4,  'Priya', 'Shah',   'priya.shah@email.com',  '2004-07-19', '2023-08-01'),
(5,  'Rahul', 'Mehta',  'rahul.mehta@email.com', '2002-11-02', '2020-08-01'),
(6,  'Sneha', 'Joshi',  'sneha.joshi@email.com', '2003-09-14', '2024-08-01'),
(7,  'Karan', 'Desai',  'karan.desai@email.com', '2004-01-30', '2024-08-01'),
(8,  'Neha',  'Trivedi','neha.t@email.com',      '2002-04-22', '2022-08-01'),
(9,  'Vivek', 'Rana',   'vivek.rana@email.com',  '2005-06-08', '2025-08-01'),
(10, 'Pooja', 'Bhatt',  'pooja.bhatt@email.com', '2005-12-12', '2025-08-01'),
(11, 'Harsh', 'Modi',   'harsh.modi@email.com',  '2001-02-17', '2021-08-01'),
(12, 'Riya',  'Kapoor', 'riya.kapoor@email.com', '2006-08-05', '2026-08-01'),
(13, 'Dev',   'Parmar', 'dev.parmar@email.com',  '2006-10-21', '2026-08-01'); -- no course yet (for LEFT JOIN)

INSERT INTO Instructors VALUES
(1, 'Alice',  'Johnson', 'alice.johnson@univ.com', 1, 85000),
(2, 'Bob',    'Lee',     'bob.lee@univ.com',       2, 78000),
(3, 'Carol',  'White',   'carol.white@univ.com',   1, 92000),
(4, 'David',  'Brown',   'david.brown@univ.com',   3, 74000);

INSERT INTO Courses VALUES
(101, 'Introduction to SQL', 1, 3),
(102, 'Data Structures',     2, 4),
(103, 'Linear Algebra',      2, 3),
(104, 'Operating Systems',   1, 4),
(105, 'Calculus',            2, 4),
(106, 'Quantum Physics',     3, 3);

INSERT INTO Enrollments VALUES
(1, 1, 101, '2022-08-01'),
(2, 2, 102, '2021-08-01'),
(3, 3, 101, '2023-08-01'),
(4, 4, 101, '2023-08-01'),
(5, 5, 101, '2020-08-01'),
(6, 6, 101, '2024-08-01'),
(7, 7, 101, '2024-08-01'),
(8, 8, 101, '2022-08-01'),
(9, 9, 101, '2025-08-01'),
(10, 10, 101, '2025-08-01'),
(11, 11, 101, '2021-08-01'),
(12, 12, 101, '2026-08-01'),
(13, 2, 101, '2021-08-02'),
(14, 1, 102, '2022-08-02'),
(15, 3, 102, '2023-08-02'),
(16, 4, 102, '2023-08-02'),
(17, 5, 102, '2020-08-02'),
(18, 6, 102, '2024-08-02'),
(19, 7, 103, '2024-08-02'),
(20, 8, 105, '2022-08-02');

-- Q1. CRUD OPERATIONS ON ALL TABLES

INSERT INTO Departments VALUES (99, 'Chemistry');
INSERT INTO Students VALUES (99, 'Test', 'Student', 'test@email.com', '2004-01-01', '2025-08-01');
INSERT INTO Instructors VALUES (99, 'Test', 'Teacher', 'teacher@univ.com', 99, 60000);
INSERT INTO Courses VALUES (999, 'Organic Chemistry', 99, 3);
INSERT INTO Enrollments VALUES (999, 99, 999, '2025-08-01');

SELECT * FROM Departments;
SELECT * FROM Students;
SELECT * FROM Instructors;
SELECT * FROM Courses;
SELECT * FROM Enrollments;

UPDATE Departments SET DepartmentName = 'Applied Chemistry' WHERE DepartmentID = 99;
UPDATE Students    SET Email = 'updated@email.com'          WHERE StudentID = 99;
UPDATE Instructors SET Salary = 65000                       WHERE InstructorID = 99;
UPDATE Courses     SET Credits = 4                          WHERE CourseID = 999;
UPDATE Enrollments SET EnrollmentDate = '2025-08-05'        WHERE EnrollmentID = 999;

DELETE FROM Enrollments WHERE EnrollmentID = 999;
DELETE FROM Courses     WHERE CourseID = 999;
DELETE FROM Instructors WHERE InstructorID = 99;
DELETE FROM Students    WHERE StudentID = 99;
DELETE FROM Departments WHERE DepartmentID = 99;

-- Q2. Students who enrolled after 2022
SELECT * FROM Students
WHERE EnrollmentDate > '2022-12-31';

-- Q3. Courses of the Mathematics department (limit 5)
SELECT c.CourseID, c.CourseName, c.Credits
FROM Courses c
JOIN Departments d ON c.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Mathematics'
ORDER BY c.CourseID
LIMIT 5;

-- Q4. Number of students per course (only courses with more than 5)
SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS TotalStudents
FROM Courses c
JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY c.CourseID, c.CourseName
HAVING COUNT(e.StudentID) > 5;

-- Q5. Students enrolled in BOTH Introduction to SQL and Data Structures
SELECT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
GROUP BY s.StudentID, s.FirstName, s.LastName
HAVING COUNT(DISTINCT c.CourseName) = 2;

-- Q6. Students enrolled in EITHER of the two courses
SELECT DISTINCT s.StudentID, s.FirstName, s.LastName
FROM Students s
JOIN Enrollments e ON s.StudentID = e.StudentID
JOIN Courses c     ON e.CourseID = c.CourseID
WHERE c.CourseName IN ('Introduction to SQL', 'Data Structures')
ORDER BY s.StudentID;

-- Q7. Average credits of all courses
SELECT ROUND(AVG(Credits), 2) AS AverageCredits FROM Courses;

-- Q8. Maximum instructor salary in Computer Science
SELECT MAX(i.Salary) AS MaxSalary
FROM Instructors i
JOIN Departments d ON i.DepartmentID = d.DepartmentID
WHERE d.DepartmentName = 'Computer Science';

-- Q9. Number of students enrolled in each department
SELECT d.DepartmentName, COUNT(DISTINCT e.StudentID) AS TotalStudents
FROM Departments d
LEFT JOIN Courses c     ON d.DepartmentID = c.DepartmentID
LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
GROUP BY d.DepartmentID, d.DepartmentName;

-- Q10. INNER JOIN: students and their courses
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
INNER JOIN Enrollments e ON s.StudentID = e.StudentID
INNER JOIN Courses c     ON e.CourseID = c.CourseID
ORDER BY s.StudentID;

-- Q11. LEFT JOIN: all students and their courses, if any
SELECT s.StudentID, s.FirstName, s.LastName, c.CourseName
FROM Students s
LEFT JOIN Enrollments e ON s.StudentID = e.StudentID
LEFT JOIN Courses c     ON e.CourseID = c.CourseID
ORDER BY s.StudentID;

-- Q12. Subquery: students in courses having more than 10 students
SELECT StudentID, FirstName, LastName
FROM Students
WHERE StudentID IN (
    SELECT StudentID FROM Enrollments
    WHERE CourseID IN (
        SELECT CourseID FROM Enrollments
        GROUP BY CourseID
        HAVING COUNT(StudentID) > 10
    )
);

-- Q13. Extract the year from students' EnrollmentDate
SELECT StudentID, FirstName, YEAR(EnrollmentDate) AS EnrollmentYear
FROM Students;

-- Q14. Concatenate instructor first and last name
SELECT InstructorID, CONCAT(FirstName, ' ', LastName) AS FullName
FROM Instructors;

-- Q15. Running total of students enrolled in courses (window function)
SELECT CourseID, CourseName, TotalStudents,
       SUM(TotalStudents) OVER (ORDER BY CourseID) AS RunningTotal
FROM (
    SELECT c.CourseID, c.CourseName, COUNT(e.StudentID) AS TotalStudents
    FROM Courses c
    LEFT JOIN Enrollments e ON c.CourseID = e.CourseID
    GROUP BY c.CourseID, c.CourseName
) AS CourseCounts
ORDER BY CourseID;

-- Q16. Label students Senior / Junior (CASE)
SELECT StudentID, FirstName, LastName, EnrollmentDate,
       CASE
           WHEN EnrollmentDate < DATE_SUB(CURDATE(), INTERVAL 4 YEAR) THEN 'Senior'
           ELSE 'Junior'
       END AS StudentLevel
FROM Students;