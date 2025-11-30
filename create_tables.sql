-- Create database (optional)
CREATE DATABASE IF NOT EXISTS employee_hr;
USE employee_hr;

-- 1. Departments Table
CREATE TABLE departments (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  manager_id INT NULL
);

-- 2. Roles Table
CREATE TABLE roles (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(100) NOT NULL,
  level VARCHAR(50)
);

-- 3. Employees Table
CREATE TABLE employees (
  id INT AUTO_INCREMENT PRIMARY KEY,
  emp_code VARCHAR(20) UNIQUE NOT NULL,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  email VARCHAR(100),
  phone VARCHAR(20),
  hire_date DATE,
  department_id INT,
  role_id INT,
  location VARCHAR(100),
  status VARCHAR(20) DEFAULT 'Active',
  FOREIGN KEY (department_id) REFERENCES departments(id),
  FOREIGN KEY (role_id) REFERENCES roles(id)
);

-- 4. Salaries Table
CREATE TABLE salaries (
  id INT AUTO_INCREMENT PRIMARY KEY,
  employee_id INT NOT NULL,
  effective_from DATE NOT NULL,
  basic DECIMAL(10,2),
  hra DECIMAL(10,2),
  allowances DECIMAL(10,2),
  deductions DECIMAL(10,2),
  FOREIGN KEY (employee_id) REFERENCES employees(id)
);

-- 5. Attendance Table
CREATE TABLE attendance (
  id INT AUTO_INCREMENT PRIMARY KEY,
  employee_id INT NOT NULL,
  att_date DATE NOT NULL,
  status ENUM('Present', 'Absent', 'Remote', 'Leave') DEFAULT 'Present',
  hours_worked DECIMAL(4,2),
  FOREIGN KEY (employee_id) REFERENCES employees(id)
);

-- 6. Performance Table
CREATE TABLE performance (
  id INT AUTO_INCREMENT PRIMARY KEY,
  employee_id INT NOT NULL,
  year INT NOT NULL,
  quarter VARCHAR(2) NOT NULL,
  rating DECIMAL(3,2) NOT NULL,
  remarks VARCHAR(255),
  FOREIGN KEY (employee_id) REFERENCES employees(id)
);
