CREATE DATABASE student_management;
USE student_management;
-- Table for storing student details
CREATE TABLE Students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    date_of_birth DATE
);

-- Table for storing course details
CREATE TABLE Courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100),
    department VARCHAR(50)
);

-- Table for storing enrollments
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id)
);
-- Insert students
INSERT INTO Students (first_name, last_name, email, date_of_birth) VALUES
('Ravi', 'Kumar', 'ravi.kumar@example.com', '2000-05-14'),
('Priya', 'Sharma', 'priya.sharma@example.com', '2001-07-22'),
('Ankit', 'Verma', 'ankit.verma@example.com', '1999-12-30');

-- Insert courses
INSERT INTO Courses (course_name, department) VALUES
('Data Science Basics', 'Computer Science'),
('SQL Fundamentals', 'Information Technology'),
('Web Development', 'Computer Science');

-- Insert enrollments
INSERT INTO Enrollments (student_id, course_id, enrollment_date) VALUES
(1, 1, '2025-01-10'),
(1, 2, '2025-02-05'),
(2, 2, '2025-02-15'),
(3, 3, '2025-03-01');
-- Get all students enrolled in SQL Fundamentals
SELECT s.first_name, s.last_name
FROM Students s
JOIN Enrollments e ON s.student_id = e.student_id
JOIN Courses c ON e.course_id = c.course_id
WHERE c.course_name = 'SQL Fundamentals';

-- Count number of students per course
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_name;

-- Update student email
UPDATE Students
SET email = 'ravi.new@example.com'
WHERE student_id = 1;

-- Delete an enrollment
DELETE FROM Enrollments
WHERE enrollment_id = 4;
