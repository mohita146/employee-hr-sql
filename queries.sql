USE employee_hr;

-- ===============================
-- HR ANALYTICS PROJECT QUERIES
-- ===============================

-- ===============================
--  QUERY 1: Department-wise Salary Expense
-- ===============================
SELECT d.name AS department,
       SUM(s.basic + s.hra + s.allowances - s.deductions) AS total_net_salary
FROM departments d
JOIN employees e ON e.department_id = d.id
JOIN salaries s ON s.employee_id = e.id
GROUP BY d.name
ORDER BY total_net_salary DESC;

-- ===============================
-- QUERY 2: Average Salary by Role
-- ===============================
SELECT r.title, r.level,
       AVG(s.basic + s.hra + s.allowances - s.deductions) AS avg_net_salary
FROM roles r
JOIN employees e ON e.role_id = r.id
JOIN salaries s ON s.employee_id = e.id
GROUP BY r.title, r.level
ORDER BY avg_net_salary DESC;

-- ===============================
-- QUERY 3: Top 5 Highest Paid Employees
-- ===============================
SELECT e.emp_code, CONCAT(e.first_name, ' ', e.last_name) AS name,
       (s.basic + s.hra + s.allowances - s.deductions) AS net_salary
FROM employees e
JOIN salaries s ON s.employee_id = e.id
ORDER BY net_salary DESC
LIMIT 5;

-- ===============================
-- QUERY 4: Employees With Rating >= 4
-- ===============================
SELECT e.emp_code, CONCAT(e.first_name, ' ', e.last_name) AS name,
       AVG(p.rating) AS avg_rating
FROM performance p
JOIN employees e ON p.employee_id = e.id
GROUP BY e.id
HAVING AVG(p.rating) >= 4.0
ORDER BY avg_rating DESC;

-- ===============================
-- QUERY 5: Attendance Summary for November
-- ===============================
SELECT e.emp_code, CONCAT(e.first_name,' ',e.last_name) AS name,
       SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS present_days,
       SUM(CASE WHEN a.status = 'Remote' THEN 1 ELSE 0 END) AS remote_days,
       SUM(CASE WHEN a.status = 'Absent' THEN 1 ELSE 0 END) AS absent_days
FROM attendance a
JOIN employees e ON a.employee_id = e.id
WHERE DATE_FORMAT(a.att_date, '%Y-%m') = '2024-11'
GROUP BY e.id
ORDER BY present_days DESC;

-- ===============================
-- QUERY 6: Dept Headcount + Avg Tenure
-- ===============================
SELECT d.name AS department,
       COUNT(e.id) AS headcount,
       ROUND(AVG(TIMESTAMPDIFF(MONTH, e.hire_date, CURDATE())) / 12, 2) AS avg_tenure_years
FROM departments d
LEFT JOIN employees e ON e.department_id = d.id
GROUP BY d.name
ORDER BY headcount DESC;

-- ===============================
-- QUERY 7: Employees Hired in Last 12 Months (may return 0 rows)
-- ===============================
SELECT emp_code, first_name, last_name, hire_date
FROM employees
WHERE hire_date >= DATE_SUB(CURDATE(), INTERVAL 12 MONTH)
ORDER BY hire_date DESC;

-- ===============================
-- QUERY 8: Highest Paid Employee by Department
-- ===============================
SELECT dept, emp_code, name, net_salary FROM (
  SELECT d.name AS dept,
         e.emp_code,
         CONCAT(e.first_name,' ',e.last_name) AS name,
         (s.basic + s.hra + s.allowances - s.deductions) AS net_salary,
         ROW_NUMBER() OVER (PARTITION BY d.id ORDER BY (s.basic + s.hra + s.allowances - s.deductions) DESC) rn
  FROM departments d
  JOIN employees e ON e.department_id = d.id
  JOIN salaries s ON s.employee_id = e.id
) t
WHERE rn = 1;

-- ===============================
-- QUERY 9: Employees Paid Above Department Avg
-- ===============================
SELECT e.emp_code, CONCAT(e.first_name,' ',e.last_name) AS name, 
       d.name AS dept, 
       (s.basic + s.hra + s.allowances - s.deductions) AS net_salary
FROM employees e
JOIN salaries s ON s.employee_id = e.id
JOIN departments d ON d.id = e.department_id
WHERE (s.basic + s.hra + s.allowances - s.deductions) > (
    SELECT AVG(s2.basic + s2.hra + s2.allowances - s2.deductions)
    FROM salaries s2
    JOIN employees e2 ON e2.id = s2.employee_id
    WHERE e2.department_id = e.department_id
);

-- ===============================
-- QUERY 10: Quarter-to-Quarter Performance Change
-- ===============================
SELECT p.employee_id, 
       CONCAT(e.first_name,' ',e.last_name) AS name,
       p.year, p.quarter, p.rating,
       LAG(p.rating) OVER (PARTITION BY p.employee_id ORDER BY p.year, p.quarter) AS prev_rating,
       (p.rating - LAG(p.rating) OVER (PARTITION BY p.employee_id ORDER BY p.year, p.quarter)) AS rating_change
FROM performance p
JOIN employees e ON p.employee_id = e.id
ORDER BY p.employee_id, p.year, p.quarter;

-- ===============================
-- QUERY 11: Employees Eligible for Increment
-- ===============================
SELECT e.emp_code, CONCAT(e.first_name,' ',e.last_name) AS name,
       AVG(p.rating) AS avg_rating
FROM performance p
JOIN employees e ON p.employee_id = e.id
GROUP BY e.id
HAVING AVG(p.rating) >= 4.0
ORDER BY avg_rating DESC;

-- ===============================
-- QUERY 12: Absent > 2 Times in Nov 2024
-- ===============================
SELECT e.emp_code, CONCAT(e.first_name,' ',e.last_name) AS name,
       SUM(CASE WHEN a.status='Absent' THEN 1 ELSE 0 END) AS absences
FROM attendance a
JOIN employees e ON a.employee_id = e.id
WHERE DATE_FORMAT(a.att_date, '%Y-%m') = '2024-11'
GROUP BY e.id
HAVING absences > 2;

-- ===============================
-- QUERY 13: Monthly Salary Bill Trend
-- ===============================
SELECT DATE_FORMAT(s.effective_from, '%Y-%m') AS month,
       SUM(s.basic + s.hra + s.allowances - s.deductions) AS total_net
FROM salaries s
GROUP BY month
ORDER BY month;

-- ===============================
-- QUERY 14: Top 3 Departments by Avg Performance
-- ===============================
SELECT d.name AS department,
       AVG(p.rating) AS avg_rating
FROM performance p
JOIN employees e ON p.employee_id = e.id
JOIN departments d ON e.department_id = d.id
GROUP BY d.id
ORDER BY avg_rating DESC
LIMIT 3;

-- ===============================
-- QUERY 15: Employees With Present & Absent in Nov
-- ===============================
SELECT e.emp_code, CONCAT(e.first_name,' ',e.last_name) AS name,
       DATE_FORMAT(a.att_date, '%Y-%m') AS month,
       SUM(CASE WHEN a.status='Present' THEN 1 ELSE 0 END) AS present_days,
       SUM(CASE WHEN a.status='Absent' THEN 1 ELSE 0 END) AS absent_days
FROM attendance a
JOIN employees e ON a.employee_id = e.id
WHERE DATE_FORMAT(a.att_date, '%Y-%m') = '2024-11'
GROUP BY e.id, month
HAVING present_days > 0 AND absent_days > 0;

-- ===============================
-- QUERY 16: Salary Distribution by Department
-- ===============================
SELECT d.name AS department,
       MIN(s.basic + s.hra + s.allowances - s.deductions) AS min_salary,
       AVG(s.basic + s.hra + s.allowances - s.deductions) AS avg_salary,
       MAX(s.basic + s.hra + s.allowances - s.deductions) AS max_salary
FROM departments d
JOIN employees e ON e.department_id = d.id
JOIN salaries s ON s.employee_id = e.id
GROUP BY d.id;

-- ===============================
-- QUERY 17: Employees With Highest Avg Hours Worked
-- ===============================
SELECT e.emp_code, CONCAT(e.first_name,' ',e.last_name) AS name,
       AVG(a.hours_worked) AS avg_hours
FROM attendance a
JOIN employees e ON a.employee_id = e.id
WHERE a.hours_worked IS NOT NULL
GROUP BY e.id
ORDER BY avg_hours DESC
LIMIT 10;

-- ===============================
-- QUERY 18: Employee Count by Location
-- ===============================
SELECT location, COUNT(*) AS emp_count
FROM employees
GROUP BY location
ORDER BY emp_count DESC;

-- ===============================
-- QUERY 19: Top Performers Who Are Underpaid
-- ===============================
SELECT t.emp_code, t.name, t.avg_rating, t.net_salary, t.department
FROM (
  SELECT e.emp_code,
         CONCAT(e.first_name,' ',e.last_name) AS name,
         AVG(p.rating) AS avg_rating,
         (s.basic + s.hra + s.allowances - s.deductions) AS net_salary,
         d.name AS department,
         AVG(s.basic + s.hra + s.allowances - s.deductions) 
           OVER (PARTITION BY d.id) AS dept_avg_salary
  FROM employees e
  JOIN performance p ON p.employee_id = e.id
  JOIN salaries s ON s.employee_id = e.id
  JOIN departments d ON e.department_id = d.id
  GROUP BY e.id
) AS t
WHERE t.avg_rating >= 4.0 AND t.net_salary < t.dept_avg_salary
ORDER BY t.avg_rating DESC;

-- ===============================
-- QUERY 20: Overall Company HR Summary
-- ===============================
SELECT 
  (SELECT COUNT(*) FROM employees) AS total_employees,
  (SELECT COUNT(*) FROM departments) AS total_departments,
  (SELECT AVG(rating) FROM performance) AS avg_company_rating,
  (SELECT SUM(basic + hra + allowances - deductions) FROM salaries) AS total_salary_expense;
