CREATE DATABASE edu_management;
USE edu_management;

CREATE TABLE teachers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    salary DECIMAL(10,2)
);

CREATE TABLE students (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100),
    date_of_birth DATE
);

CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100),
    teacher_id INT
);

CREATE TABLE scores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    score DECIMAL(5,2)
);

INSERT INTO teachers (full_name, salary) 
VALUES
('Nguyen Van A',1500),
('Tran Thi B',1800),
('Le Van C',2000);

INSERT INTO students (full_name, date_of_birth) 
VALUES
('Pham Minh Hoang','2005-03-12'),
('Nguyen Thi Lan','2004-07-21'),
('Le Quoc Bao','2005-11-05'),
('Tran Gia Huy','2003-09-10');

INSERT INTO courses (course_name, teacher_id) 
VALUES
('Lập trình Web',1),
('Cơ sở dữ liệu',2),
('Python cơ bản',NULL);

INSERT INTO scores (student_id, course_id, score) 
VALUES
(1,1,8.5),
(2,1,7),
(3,1,9.2),
(1,2,6.8),
(2,2,8);

SELECT c.course_name, t.full_name
FROM courses c
LEFT JOIN teachers t ON c.teacher_id = t.id;

SELECT *
FROM students
WHERE YEAR(date_of_birth) = 2005;

SELECT s.full_name, s.id, sc.score
FROM scores sc
JOIN students s ON sc.student_id = s.id
JOIN courses c ON sc.course_id = c.id
WHERE c.course_name = 'Lập trình Web'
ORDER BY sc.score DESC;

SELECT s.full_name, c.course_name, t.full_name
FROM scores sc
JOIN students s ON sc.student_id = s.id
JOIN courses c ON sc.course_id = c.id
LEFT JOIN teachers t ON c.teacher_id = t.id;