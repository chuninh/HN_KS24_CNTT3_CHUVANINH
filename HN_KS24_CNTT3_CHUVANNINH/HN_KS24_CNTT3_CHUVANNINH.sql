CREATE DATABASE course_registration_db;
USE course_registration_db;


CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    credits INT NOT NULL 
);

CREATE TABLE Enrollment (
    student_id INT,
    course_id INT,
    grade DECIMAL(4,2) DEFAULT 0,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student VALUES
(1, 'CHU VAN NINH', 'a@gmail.com', '0911111111'),
(2, 'NGUYEN THI BINH', 'b@gmail.com', '0922222222'),
(3, 'DOAN VAN TU', 'c@gmail.com', '0933333333'),
(4, 'CHU VAN VIET', 'd@gmail.com', '0944444444'),
(5, 'NGUYEN TAI MINH NGOC', 'e@gmail.com', '0955555555');

INSERT INTO Course VALUES
(101, 'Database Basics', 3),
(2, 'JAVASCRIP', 4),
(3, 'Java ', 3),
(4, 'LAP TRINH C', 4),
(5, 'LAP TRINH C++', 3);

INSERT INTO Enrollment VALUES
(1, 101, 8.0),
(2, 3, 7.5),
(3, 2, 9.0),
(4, 4, 6.5),
(5, 5, 8.5);

UPDATE Enrollment SET grade = 9.0 WHERE student_id = 2 AND course_id = 3;
SELECT full_name, email, phone FROM Student;
