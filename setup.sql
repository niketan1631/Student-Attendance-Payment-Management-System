-- ============================================================
-- INSTITUTE PRO — Database Setup Script
-- Run this in MySQL before starting the application
-- ============================================================

CREATE DATABASE IF NOT EXISTS institute_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE institute_db;

-- The Hibernate hbm2ddl.auto=update will create all tables automatically.
-- Just seed the admin user below after first startup, or run this script.

-- ============================================================
-- SEED: Default Admin User
-- Username: admin   Password: admin123
-- ============================================================
INSERT IGNORE INTO users (username, password, role, student_ref_id)
VALUES ('admin', 'admin123', 'ADMIN', NULL);

-- ============================================================
-- SAMPLE DATA (Optional — remove if not needed)
-- ============================================================

-- Sample Teachers
INSERT IGNORE INTO teachers (id, name, specialization, email, phone) VALUES
(1, 'Dr. Priya Sharma',   'Mathematics',      'priya.sharma@institute.com',   '9876543210'),
(2, 'Prof. Rahul Mehta',  'Computer Science',  'rahul.mehta@institute.com',    '9876543211'),
(3, 'Ms. Anjali Verma',   'English',           'anjali.verma@institute.com',   '9876543212'),
(4, 'Mr. Suresh Kumar',   'Physics',           'suresh.kumar@institute.com',   '9876543213');

-- Sample Subjects
INSERT IGNORE INTO subjects (id, name, code, teacher_id) VALUES
(1, 'Mathematics',         'MATH101', 1),
(2, 'Data Structures',     'CS201',   2),
(3, 'English Communication','ENG101',  3),
(4, 'Physics',             'PHY101',  4),
(5, 'Database Management', 'CS301',   2),
(6, 'Operating Systems',   'CS401',   2);

-- Sample Student
INSERT IGNORE INTO students (id, student_id, name, email, phone, course, gender, admission_date, total_fees, password, address)
VALUES (1, 'STU001', 'Arjun Patel', 'arjun@example.com', '9999988888',
        'B.Sc Computer Science', 'Male', '2024-06-01', 75000.00, NULL, 'Pune, Maharashtra');

-- Student login
INSERT IGNORE INTO users (username, password, role, student_ref_id)
VALUES ('arjun@example.com', 'pass123', 'STUDENT', 1);

SELECT 'Database setup complete!' AS Status;
