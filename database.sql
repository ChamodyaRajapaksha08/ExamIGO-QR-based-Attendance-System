-- ExamIGO Database Schema
-- Create database
CREATE DATABASE IF NOT EXISTS examigo;
USE examigo;

-- Users table
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Modules table
CREATE TABLE modules (
    module_id INT PRIMARY KEY AUTO_INCREMENT,
    module_code VARCHAR(20) UNIQUE NOT NULL,
    module_name VARCHAR(200) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Classes/Sessions table
CREATE TABLE classes (
    class_id INT PRIMARY KEY AUTO_INCREMENT,
    module_id INT NOT NULL,
    class_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (module_id) REFERENCES modules(module_id) ON DELETE CASCADE
);

-- Attendance table
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY AUTO_INCREMENT,
    class_id INT NOT NULL,
    user_id INT NOT NULL,
    marked_time TIME NOT NULL,
    status ENUM('Present', 'Absent', 'Late') DEFAULT 'Present',
    marked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (class_id) REFERENCES classes(class_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    UNIQUE KEY unique_attendance (class_id, user_id)
);

-- Insert sample modules
INSERT INTO modules (module_code, module_name, description) VALUES
('FSE101', 'Fundamentals of software Engineering', 'Introduction to software engineering principles and practices'),
('OOP102', 'Object Oriented Programming', 'Object-oriented programming concepts and design'),
('WEB103', 'Web Tecnologies', 'Modern web development technologies and frameworks'),
('OOAD104', 'Object Oriented Analysis & Design', 'Analysis and design using object-oriented methodologies'),
('DIGI105', 'Diogital Electronics', 'Digital electronics and logic circuits'),
('SEC106', 'IT Security & Digital Forensics', 'Information security and digital forensics'),
('NET107', 'Computer Network', 'Computer networking concepts and protocols'),
('AES108', 'Aesthetic Studies', 'Aesthetic principles and creative studies'),
('MATH109', 'Mathematics for Engineering', 'Mathematical foundations for engineering'),
('ENG110', 'English Language', 'English language and communication skills');

-- Insert sample classes for multiple modules
INSERT INTO classes (module_id, class_date, start_time, end_time) VALUES
-- Fundamentals of Software Engineering classes
(1, '2025-10-01', '10:15:00', '12:15:00'),
(1, '2025-10-05', '13:15:00', '15:15:00'),
(1, '2025-10-08', '10:15:00', '12:15:00'),
(1, '2025-10-12', '13:15:00', '15:15:00'),
(1, '2025-10-15', '10:15:00', '12:15:00'),
(1, '2025-10-19', '13:15:00', '15:15:00'),
(1, '2025-10-22', '10:15:00', '12:15:00'),
-- Object Oriented Programming classes
(2, '2025-10-02', '10:15:00', '12:15:00'),
(2, '2025-10-06', '13:15:00', '15:15:00'),
(2, '2025-10-09', '10:15:00', '12:15:00'),
(2, '2025-10-13', '13:15:00', '15:15:00'),
(2, '2025-10-16', '10:15:00', '12:15:00'),
(2, '2025-10-21', '13:15:00', '15:15:00'),
-- Web Technologies classes
(3, '2025-10-03', '10:15:00', '12:15:00'),
(3, '2025-10-07', '13:15:00', '15:15:00'),
(3, '2025-10-10', '10:15:00', '12:15:00'),
(3, '2025-10-14', '13:15:00', '15:15:00'),
(3, '2025-10-17', '10:15:00', '12:15:00'),
(3, '2025-10-20', '10:15:00', '12:15:00'),
-- Digital Electronics classes
(5, '2025-10-04', '10:15:00', '12:15:00'),
(5, '2025-10-11', '13:15:00', '15:15:00'),
(5, '2025-10-18', '10:15:00', '12:15:00'),
(5, '2025-10-19', '13:15:00', '15:15:00');

-- Insert sample user
INSERT INTO users (username, email, password_hash, full_name) VALUES
('student001', 'student@examigo.com', 'hashed_password_here', 'John Doe');

-- Insert sample attendance records for multiple modules
INSERT INTO attendance (class_id, user_id, marked_time, status) VALUES
-- Fundamentals of Software Engineering attendance
(1, 1, '10:28:00', 'Present'),
(2, 1, '13:28:00', 'Present'),
(3, 1, '10:32:00', 'Present'),
(4, 1, '13:25:00', 'Present'),
(5, 1, '10:29:00', 'Present'),
(6, 1, '13:31:00', 'Present'),
(7, 1, '10:27:00', 'Present'),
-- Object Oriented Programming attendance
(8, 1, '10:22:00', 'Present'),
(9, 1, '13:18:00', 'Present'),
(10, 1, '10:30:00', 'Present'),
(11, 1, '13:27:00', 'Present'),
(12, 1, '10:26:00', 'Present'),
(13, 1, '13:20:00', 'Present'),
-- Web Technologies attendance
(14, 1, '10:35:00', 'Present'),
(15, 1, '13:22:00', 'Present'),
(16, 1, '10:28:00', 'Present'),
(17, 1, '13:30:00', 'Present'),
(18, 1, '10:33:00', 'Present'),
(19, 1, '10:25:00', 'Present'),
-- Digital Electronics attendance
(20, 1, '10:24:00', 'Present'),
(21, 1, '13:19:00', 'Present'),
(22, 1, '10:31:00', 'Present'),
(23, 1, '13:18:00', 'Present');

-- Query to view attendance for a specific module
SELECT 
    CONCAT(c.class_date, ' ', c.start_time, '-', c.end_time) AS class_schedule,
    a.marked_time,
    CASE 
        WHEN a.status = 'Present' THEN 'Attendance Marked'
        WHEN a.status = 'Absent' THEN 'Attendance Not Marked'
        WHEN a.status = 'Late' THEN 'Attendance Marked (Late)'
    END AS attendance_status
FROM attendance a
JOIN classes c ON a.class_id = c.class_id
JOIN modules m ON c.module_id = m.module_id
WHERE m.module_name = 'Fundamentals of software Engineering'
    AND a.user_id = 1
ORDER BY c.class_date, c.start_time;

-- Query to get attendance summary for all modules
SELECT 
    m.module_name,
    COUNT(c.class_id) AS total_classes,
    COUNT(a.attendance_id) AS attended_classes,
    ROUND((COUNT(a.attendance_id) / COUNT(c.class_id)) * 100, 1) AS attendance_percentage
FROM modules m
LEFT JOIN classes c ON m.module_id = c.module_id
LEFT JOIN attendance a ON c.class_id = a.class_id AND a.user_id = 1
GROUP BY m.module_id, m.module_name
HAVING COUNT(c.class_id) > 0
ORDER BY m.module_name;
