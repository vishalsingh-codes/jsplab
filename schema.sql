-- =====================================================
-- Database Setup for Student Management System (JSP)
-- Topic 8: JSP with Database (JDBC + MySQL)
-- =====================================================

CREATE DATABASE IF NOT EXISTS college;
USE college;

CREATE TABLE IF NOT EXISTS students (
    id     INT PRIMARY KEY AUTO_INCREMENT,
    name   VARCHAR(50) NOT NULL,
    course VARCHAR(50) NOT NULL,
    marks  DOUBLE NOT NULL
);

-- Seed data
INSERT INTO students (name, course, marks) VALUES
('Asha Sharma', 'BTech CSE', 85.5),
('Ravi Kumar',  'BTech ECE', 72.0),
('Neha Verma',  'BTech IT',  91.0);
