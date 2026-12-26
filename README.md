<div align="center">

# 🎓 University Course Management System

### 📊 SQL Final Project

![MySQL](https://img.shields.io/badge/MySQL-8.0-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![SQL](https://img.shields.io/badge/Queries-16-success?style=for-the-badge)
![Tables](https://img.shields.io/badge/Tables-5-orange?style=for-the-badge)

*A database to manage students, courses, instructors, departments and enrollments.*

</div>

---

## 📑 Table of Contents
- [🎯 Objective](#-objective)
- [🗂️ Database Tables](#️-database-tables)
- [🔗 ER Diagram](#-er-diagram)
- [📝 Queries](#-queries)
- [📈 Sample Outputs](#-sample-outputs)
- [🧠 Concepts Covered](#-concepts-covered)
- [🚀 How to Run](#-how-to-run)
- [📁 Project Files](#-project-files)
- [💡 Assumptions](#-assumptions)

---

## 🎯 Objective
To design a relational database for a university and apply SQL concepts, from basic **CRUD** operations to **subqueries**, **window functions** and **CASE** expressions.

---

## 🗂️ Database Tables

| Icon | Table | Columns | Rows |
|:---:|---|---|:---:|
| 🏛️ | **Departments** | DepartmentID, DepartmentName | 3 |
| 👨‍🎓 | **Students** | StudentID, FirstName, LastName, Email, BirthDate, EnrollmentDate | 13 |
| 👩‍🏫 | **Instructors** | InstructorID, FirstName, LastName, Email, DepartmentID, Salary | 4 |
| 📚 | **Courses** | CourseID, CourseName, DepartmentID, Credits | 6 |
| 📝 | **Enrollments** | EnrollmentID, StudentID, CourseID, EnrollmentDate | 20 |

---

## 🔗 ER Diagram

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : offers
    DEPARTMENTS ||--o{ INSTRUCTORS : employs
    STUDENTS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : has

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentName
    }
    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email
        date BirthDate
        date EnrollmentDate
    }
    INSTRUCTORS {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email
        int DepartmentID FK
        decimal Salary
    }
    COURSES {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }
    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

---

## 📝 Queries

| # | Task | Concept |
|:---:|---|---|
| 1 | CRUD operations on all tables | `INSERT` `SELECT` `UPDATE` `DELETE` |
| 2 | Students enrolled after 2022 | `WHERE` |
| 3 | Mathematics courses (max 5) | `JOIN` `LIMIT` |
| 4 | Courses with more than 5 students | `GROUP BY` `HAVING` |
| 5 | Students in both SQL and Data Structures | `HAVING COUNT(DISTINCT)` |
| 6 | Students in either course | `IN` `DISTINCT` |
| 7 | Average course credits | `AVG` |
| 8 | Highest salary in Computer Science | `MAX` |
| 9 | Students in each department | `COUNT` `LEFT JOIN` |
| 10 | Students with their courses | `INNER JOIN` |
| 11 | All students, with courses if any | `LEFT JOIN` |
| 12 | Students in courses with more than 10 students | Subquery |
| 13 | Year of enrollment | `YEAR()` |
| 14 | Instructor full name | `CONCAT()` |
| 15 | Running total of enrollments | `SUM() OVER()` |
| 16 | Senior / Junior label | `CASE` |

---

## 📈 Sample Outputs

**👥 Query 4: Courses with more than 5 students**

| CourseID | CourseName | TotalStudents |
|:---:|---|:---:|
| 101 | Introduction to SQL | 12 |
| 102 | Data Structures | 6 |

**⭐ Query 7 and 8**

| Average Credits | Max Salary (Computer Science) |
|:---:|:---:|
| 3.50 | 92000.00 |

**🔢 Query 15: Running total**

| CourseID | TotalStudents | RunningTotal |
|:---:|:---:|:---:|
| 101 | 12 | 12 |
| 102 | 6 | 18 |
| 103 | 1 | 19 |
| 104 | 0 | 19 |
| 105 | 1 | 20 |
| 106 | 0 | 20 |

---

## 🧠 Concepts Covered
✅ CRUD  ✅ Filtering and Sorting  ✅ Aggregate Functions  ✅ GROUP BY / HAVING
✅ Joins  ✅ Subqueries  ✅ String and Date Functions  ✅ Window Functions  ✅ CASE

---

## 🚀 How to Run
1. 📥 Download or clone this repository.
2. 🖥️ Open `university_course_management.sql` in **MySQL Workbench**.
3. ⚡ Click **Execute** to run the whole script.
4. 👀 Check each query's output in the result tabs.

> ⚠️ **Note:** the script drops any existing database named `university_db`.

---

## 📁 Project Files
```
university-course-management/
├── 📄 university_course_management.sql
└── 📘 README.md
```

---

## 💡 Assumptions
- 💰 A `Salary` column was added to Instructors for query 8.
- ➕ Extra sample rows were added to test the queries, including one student with no course for the `LEFT JOIN`.
- 📅 "After 2022" means from 1 January 2023.
- 🎖️ "Senior" means enrolled more than 4 years before the current date.
- 🔒 A student can enroll in the same course only once.
- ✏️ "EnrolmentID" is treated as `EnrollmentID`.

---

<div align="center">

### 🙏 Thank You

</div>
