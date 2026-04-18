CREATE DATABASE ELEARNING_ONLINE;

USE ELEARNING_ONLINE;

CREATE TABLE STUDENTS(
	 student_id INT AUTO_INCREMENT PRIMARY KEY,
     fullName VARCHAR(50) NOT NULL,
     dob DATE NOT NULL,
     email VARCHAR(20) UNIQUE
);

CREATE TABLE TEACHERS (
	teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    teacher_name VARCHAR(50) NOT NULL,
    EMAIL VARCHAR(20) UNIQUE
);

CREATE TABLE COURSES (
	course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    `description` VARCHAR(15),
    teacher_id INT,
    `session` SMALLINT DEFAULT 1,
    FOREIGN KEY(teacher_id) REFERENCES TEACHERS(teacher_id)
);

CREATE TABLE ENROLLMENT (
	enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enroll_date DATE DEFAULT(CURRENT_DATE),
    
    UNIQUE(student_id, course_id),
    
    FOREIGN KEY(student_id) REFERENCES STUDENTS(student_id),
    FOREIGN KEY(course_id) REFERENCES COURSES(course_id)
);

CREATE TABLE SCORE (
	score_id INT AUTO_INCREMENT PRIMARY KEY,
    enrollment_id INT,
    mid_score DECIMAL(4,2) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),

    FOREIGN KEY (enrollment_id) REFERENCES ENROLLMENT(enrollment_id)
);

INSERT INTO STUDENTS (fullName, dob, email) VALUES
('Nguyen Van A', '2003-05-10', 'a@gmail.com'),
('Tran Thi B', '2002-07-15', 'b@gmail.com'),
('Le Van C', '2003-01-20', 'c@gmail.com'),
('Pham Thi D', '2002-11-30', 'd@gmail.com'),
('Hoang Van E', '2003-03-25', 'e@gmail.com');

INSERT INTO TEACHERS (teacher_name, email) VALUES
('Thay Nam', 'nam@gmail.com'),
('Co Hoa', 'hoa@gmail.com'),
('Thay Long', 'long@gmail.com'),
('Co Mai', 'mai@gmail.com'),
('Thay Hung', 'hung@gmail.com');

INSERT INTO COURSES (course_name, description, teacher_id, session) VALUES
('SQL Basic', 'Hoc SQL', 1, 20),
('Java Core', 'Lap trinh Java', 2, 25),
('Web Dev', 'HTML CSS JS', 3, 30),
('Python', 'Python co ban', 4, 15),
('Data Analysis', 'Phan tich du lieu', 5, 20);

INSERT INTO ENROLLMENT (student_id, course_id, enroll_date) VALUES
(1, 1, '2025-01-01'),
(1, 2, '2025-01-02'),
(2, 1, '2025-01-03'),
(3, 3, '2025-01-04'),
(4, 4, '2025-01-05');

INSERT INTO SCORE (enrollment_id, mid_score, final_score) VALUES
(1, 8.5, 9.0),
(2, 7.0, 8.0),
(3, 6.5, 7.5),
(4, 9.0, 9.5),
(5, 5.5, 6.0);

UPDATE STUDENTS
SET email = 'newemail@gmail.com'
WHERE student_id = 1;

UPDATE COURSES
SET description = 'SQL nang cao'
WHERE course_id = 1;


UPDATE SCORE
SET final_score = 9.5
WHERE enrollment_id = 1;

DELETE FROM ENROLLMENT
WHERE enrollment_id = 5;

DELETE FROM SCORE
WHERE enrollment_id = 5;

SELECT * FROM STUDENTS;

SELECT * FROM TEACHERS;

SELECT * FROM COURSES;

SELECT * FROM ENROLLMENT;

SELECT * FROM SCORE;