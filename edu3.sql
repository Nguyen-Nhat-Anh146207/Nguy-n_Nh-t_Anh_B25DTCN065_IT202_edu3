DROP DATABASE IF EXISTS edu;
CREATE DATABASE edu_3;
USE edu_3;

CREATE TABLE teachers (
    teachers_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) CHECK (salary >= 0)
);

DROP TABLE courses;

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    credits INT CHECK (credits > 0),
    tuition_fee DECIMAL(10,2),
    FOREIGN KEY (teacher_id) REFERENCES teachers(teachers_id)
);

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(10)
);

CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    date DATE,
    score DECIMAL(4,2),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO teachers(full_name, salary) VALUES
('Nguyen Van A - IT', 1000),
('Tran Thi B - Math', 1200),
('Le Van C - IT', 1100);

INSERT INTO courses(course_name, teacher_id, credits, tuition_fee) VALUES
('Java Programming', 1, 3, 500),
('Database Systems', 1, 3, 600),
('Web Development', 3, 4, 700),
('Data Structures', 2, 3, 550),
('Machine Learning', 3, 4, 800),
('Soft Skills', NULL, 2, 300);

INSERT INTO students(full_name, date_of_birth, gender) VALUES
('Student 1', '2000-01-01', 'Male'),
('Student 2', '2001-02-02', 'Female'),
('Student 3', '2000-03-03', 'Male'),
('Student 4', '2001-04-04', 'Female'),
('Student 5', '2000-05-05', 'Male'),
('Student 6', '2001-06-06', 'Female'),
('Student 7', '2000-07-07', 'Male'),
('Student 8', '2001-08-08', 'Female'),
('Student 9', '2000-09-09', 'Male'),
('Student 10','2001-10-10', 'Female');

INSERT INTO enrollments(student_id, course_id, date, score) VALUES
(1,1,'2024-01-01',8.5),
(2,1,'2024-01-02',7.0),
(3,2,'2024-01-03',9.0),
(4,2,'2024-01-04',6.5),
(5,3,'2024-01-05',8.0),
(6,3,'2024-01-06',7.5),
(7,4,'2024-01-07',NULL), 
(8,4,'2024-01-08',NULL), 
(9,5,'2024-01-09',9.5),
(10,5,'2024-01-10',8.8),
(1,2,'2024-01-11',7.2),
(2,3,'2024-01-12',6.9),
(3,4,'2024-01-13',8.1),
(4,5,'2024-01-14',7.7),
(5,1,'2024-01-15',8.3);

UPDATE teachers
SET salary = salary * 1.10
WHERE full_name LIKE '%IT%';

SELECT c.course_name, t.full_name AS teacher_name
FROM courses c
LEFT JOIN teachers t 
ON c.teacher_id = t.teachers_id;

SELECT *
FROM students
WHERE YEAR(date_of_birth) = 2005;

SELECT s.full_name, s.student_id, e.score
FROM enrollments e
JOIN students s 
ON e.student_id = s.student_id
JOIN courses c 
ON e.course_id = c.course_id
WHERE c.course_name = 'Web Development'
ORDER BY e.score DESC;

SELECT s.full_name AS student_name, c.course_name, t.full_name AS teacher_name
FROM enrollments e
JOIN students s 
ON e.student_id = s.student_id
JOIN courses c 
ON e.course_id = c.course_id
LEFT JOIN teachers t 
ON c.teacher_id = t.teachers_id;

SELECT t.full_name AS teacher_name, COUNT(c.course_id) AS total_courses
FROM teachers t
LEFT JOIN courses c 
ON t.teachers_id = c.teacher_id
GROUP BY t.teachers_id, t.full_name;

SELECT c.course_name, COUNT(e.id) * c.tuition_fee AS total_revenue
FROM courses c
LEFT JOIN enrollments e 
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name, c.tuition_fee;

SELECT s.full_name, COUNT(e.course_id) AS total_courses
FROM enrollments e
JOIN students s 
ON e.student_id = s.student_id
GROUP BY s.student_id, s.full_name, YEAR(e.date)
HAVING COUNT(e.course_id) >= 3;

SELECT c.course_name, AVG(e.score) AS avg_score
FROM courses c
JOIN enrollments e 
ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_name
HAVING AVG(e.score) < 5.0;

SELECT *
FROM students
WHERE date_of_birth > (
    SELECT date_of_birth
    FROM students
    WHERE student_id = 1
);

SELECT s.full_name, s.student_id, e.score
FROM enrollments e
JOIN students s 
ON e.student_id = s.student_id
JOIN courses c 
ON e.course_id = c.course_id
WHERE c.course_name = 'Soft Skills'
AND e.score = (
    SELECT MAX(e2.score)
    FROM enrollments e2
    JOIN courses c2 
	ON e2.course_id = c2.course_id
    WHERE c2.course_name = 'Soft Skills'
);

SELECT s.student_id, s.full_name
FROM students s
LEFT JOIN enrollments e 
ON s.student_id = e.student_id
WHERE e.id IS NULL;

DELETE FROM enrollments
WHERE course_id = (
    SELECT course_id 
    FROM courses 
    WHERE course_name = 'Triết học'
);
DELETE FROM courses
WHERE course_name = 'Triết học';