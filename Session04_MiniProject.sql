CREATE DATABASE Session04;
USE Session04;

CREATE TABLE Student (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Teacher (
    teacher_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE Course (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_name VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    total_sessions INT NOT NULL CHECK (total_sessions > 0),
    teacher_id INT NOT NULL,
    FOREIGN KEY (teacher_id) REFERENCES Teacher(teacher_id)
);

CREATE TABLE Enrollment (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

CREATE TABLE Result (
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    mid_score DECIMAL(4,2) CHECK (mid_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

INSERT INTO Student (full_name, birth_date, email) VALUES
('Nguyễn Văn An', '2002-05-12', 'an@student.edu.vn'),
('Trần Thị Bình', '2001-08-20', 'binh@student.edu.vn'),
('Lê Văn Cường', '2003-01-15', 'cuong@student.edu.vn'),
('Phạm Thị Dung', '2002-11-30', 'dung@student.edu.vn'),
('Hoàng Văn Em', '2001-06-25', 'em@student.edu.vn');

INSERT INTO Teacher (full_name, email) VALUES
('Nguyễn Minh', 'minh@edu.vn'),
('Trần Hùng', 'hung@edu.vn'),
('Lê Hoa', 'hoa@edu.vn'),
('Phạm Long', 'long@edu.vn'),
('Hoàng Mai', 'mai@edu.vn');

INSERT INTO Course (course_name, description, total_sessions, teacher_id) VALUES
('Cơ sở dữ liệu', 'Nhập môn cơ sở dữ liệu', 10, 1),
('Lập trình Web', 'HTML, CSS, JavaScript', 12, 2),
('Lập trình Java', 'Lập trình hướng đối tượng', 15, 3),
('Công nghệ phần mềm', 'Quy trình phát triển phần mềm', 8, 4),
('Cấu trúc dữ liệu', 'Danh sách, ngăn xếp, hàng đợi', 14, 5);

INSERT INTO Enrollment VALUES
(1, 1, '2025-01-10'),
(1, 2, '2025-01-12'),
(2, 1, '2025-01-11'),
(3, 3, '2025-01-15'),
(4, 4, '2025-01-18');

INSERT INTO Result VALUES
(1, 1, 7.5, 8.0),
(1, 2, 8.0, 8.5),
(2, 1, 6.5, 7.0),
(3, 3, 7.0, 7.5),
(4, 4, 8.5, 9.0);

UPDATE Student
SET email = 'an_moi@student.edu.vn'
WHERE student_id = 1;

UPDATE Course
SET description = 'Nội dung cập nhật về cơ sở dữ liệu'
WHERE course_id = 1;

UPDATE Result
SET final_score = 9.0
WHERE student_id = 1 AND course_id = 1;

DELETE FROM Enrollment
WHERE student_id = 4 AND course_id = 4;

DELETE FROM Result
WHERE student_id = 4 AND course_id = 4;

SELECT * FROM Student;
SELECT * FROM Teacher;
SELECT * FROM Course;
SELECT 
    s.full_name AS 'Sinh viên',
    c.course_name AS 'Khóa học',
    e.enroll_date AS 'Ngày đăng ký'
FROM Enrollment e
JOIN Student s ON e.student_id = s.student_id
JOIN Course c ON e.course_id = c.course_id;

SELECT 
    s.full_name AS 'Sinh viên',
    c.course_name AS 'Khóa học',
    r.mid_score AS 'Điểm giữa kỳ',
    r.final_score AS 'Điểm cuối kỳ'
FROM Result r
JOIN Student s ON r.student_id = s.student_id
JOIN Course c ON r.course_id = c.course_id;
