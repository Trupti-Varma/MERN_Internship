--Q1. Create a database named mern_web_db and select it for further operations.
CREATE DATABASE mern_web_db;

-- Create the following two tables:
--Table 1: departments

CREATE TABLE departments(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) UNIQUE NOT NULL,
    location VARCHAR(50) NOT NULL
);

--Table 2: users

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE,
    city VARCHAR(50) NOT NULL,
    role ENUM('ADMIN', 'STAFF') DEFAULT 'STAFF',
    is_active BOOLEAN DEFAULT TRUE,
    department_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

--Q2. Insert the following records into both tables using multiple-row INSERT statements.
-- Departments Table

    INSERT INTO departments(department_name, location) values('IT', 'Pune'), 
    ('HR', 'Mumbai'),
    ('Finance', 'Nashik'),
    ('Marketing', 'Nagpur'), 
    ('Sales', 'Kolhapur');

--users Table    
INSERT INTO users
(first_name, last_name, email, phone, city, role)
VALUES
('Rahul', 'Patil', 'rahul@example.com', '9000000001', 'Pune', 'ADMIN'),
('Priya', 'Sharma', 'priya@example.com', '9000000002', 'Mumbai', 'STAFF'),
('Amit', 'Deshmukh', 'amit@example.com', '9000000003', 'Pune', 'STAFF'),
('Sneha', 'Joshi', 'sneha@example.com', '9000000004', 'Nashik', 'STAFF'),
('Rohan', 'Shine', 'rohan@example.com', '9000000005', 'Mumbai', 'STAFF'),
('Neha', 'Pawar', 'neha@example.com', '9000000006', 'Pune', 'STAFF'),
('Akash', 'Kadam', 'akash@example.com', '9000000007', 'Nagpur', 'ADMIN'),
('Pooja', 'Jadhav', 'pooja@example.com', '9000000008', 'Kolhapur', 'STAFF'),
('Aditya', 'More', 'aditya@example.com', '9000000009', 'Pune', 'STAFF'),
('Sakshi', 'Kulkarni', 'sakshi@example.com', '9000000010', 'Mumbai', 'ADMIN');

--Q4. Display only the first name, last name, email and phone number of all users.

SELECT first_name, last_name, email, phone FROM USERS; 

--Q5. Display all users belonging to Pune.
SELECT * FROM users WHERE city = 'Pune';

-- Q6. Display all active STAFF members belonging to Pune.
SELECT 8 FROM users WHERE is_actiVe = 'TRUE' AND city = 'Pune';

-- Q7. Display all users belonging to either Mumbai or Nashik
SELECT * FROM users WHERE city IN('Mumbai', 'Nashik');

--Q8. Display all users in ascending order of their first name
SELECT * FROM users ORDER BY first_name ASC;

-- Q9. Display the five most recently added users based on their ID
SELECT * FROM users ORDER BY created_at DESC LIMIT 5;

--Q10. Display the first name, last name and department name of all users along with their respective
-- departments
SELECT first_name, last_name, department_name FROM users INNER JOIN departments ON users.department_id = departments.department_id;

-- Q11. Display the first name, last name and email of all users working in the IT department
SELECT first_name, last_name, email FROM users INNER JOIN departments ON users.department_id = departments.department_id WHERE department_name = 'IT';

-- Q12. Display first name, last name and department location of all users working in departments located in Mumbai.
SELECT first_name, last_name, location
FROM users
INNER JOIN departments
ON users.department_id = departments.department_id
WHERE location = 'Mumbai';

-- Q13. Display first name, last name and department name of all users having the ADMIN role along with their respective departments.
SELECT first_name, last_name, department_name
FROM users
INNER JOIN departments
ON users.department_id = departments.department_id
WHERE role = 'ADMIN';

-- Q14. Display first name, last name, user city and department name of all users belonging to Pune.Q14. Display first name, last name, user city and department name of all users belonging to Pune.
SELECT first_name, last_name, city, department_name
FROM users
INNER JOIN departments
ON users.department_id = departments.department_id
WHERE city = 'Pune';

-- Q15. Display all users along with their department names, sorted alphabetically by department name
SELECT users.*, department_name
FROM users
LEFT JOIN departments
ON users.department_id = departments.department_id
ORDER BY department_name ASC;
