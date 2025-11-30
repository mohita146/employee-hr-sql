USE employee_hr;

-- Insert into departments
INSERT INTO departments (name) VALUES
('Engineering'),
('Sales'),
('Human Resources'),
('Finance');

-- Insert into roles
INSERT INTO roles (title, level) VALUES
('Software Engineer','Junior'),
('Software Engineer','Mid'),
('Data Analyst','Mid'),
('Sales Executive','Junior'),
('HR Executive','Junior'),
('Finance Analyst','Mid');

-- Insert into employees
INSERT INTO employees (emp_code, first_name, last_name, email, phone, hire_date, department_id, role_id, location)
VALUES
('EMP001','Asha','Verma','asha.verma@example.com','+91-9000000001','2022-07-10',1,1,'Jaipur'),
('EMP002','Rohit','Sharma','rohit.sharma@example.com','+91-9000000002','2021-03-15',1,2,'Bengaluru'),
('EMP003','Sana','Khan','sana.khan@example.com','+91-9000000003','2023-01-05',1,3,'Jaipur'),
('EMP004','Vikram','Gupta','vikram.gupta@example.com','+91-9000000004','2020-10-20',2,4,'Delhi'),
('EMP005','Priya','Mehta','priya.mehta@example.com','+91-9000000005','2021-12-01',2,4,'Mumbai'),
('EMP006','Karan','Patel','karan.patel@example.com','+91-9000000006','2024-02-14',3,5,'Jaipur'),
('EMP007','Meera','Joshi','meera.joshi@example.com','+91-9000000007','2019-08-30',3,5,'Bengaluru'),
('EMP008','Aditya','Rao','aditya.rao@example.com','+91-9000000008','2022-05-18',4,6,'Delhi'),
('EMP009','Nisha','Bhatia','nisha.bhatia@example.com','+91-9000000009','2020-11-11',4,6,'Mumbai'),
('EMP010','Siddharth','Agarwal','siddharth.agarwal@example.com','+91-9000000010','2023-06-25',1,1,'Jaipur'),
('EMP011','Ananya','Singh','ananya.singh@example.com','+91-9000000011','2021-09-09',2,4,'Bengaluru'),
('EMP012','Rahul','Kumar','rahul.kumar@example.com','+91-9000000012','2022-01-30',1,2,'Delhi');

-- Insert into salaries
INSERT INTO salaries (employee_id, effective_from, basic, hra, allowances, deductions)
VALUES
(1,'2024-04-01',30000,6000,4000,500),
(2,'2024-04-01',45000,9000,5000,1000),
(3,'2024-04-01',35000,7000,3500,300),
(4,'2024-04-01',25000,5000,2000,200),
(5,'2024-04-01',26000,5200,2200,150),
(6,'2024-04-01',22000,4400,1800,100),
(7,'2024-04-01',24000,4800,2000,200),
(8,'2024-04-01',40000,8000,4500,800),
(9,'2024-04-01',38000,7600,4200,600),
(10,'2024-04-01',32000,6400,3000,400),
(11,'2024-04-01',27000,5400,2100,200),
(12,'2024-04-01',46000,9200,5200,1100);

-- Insert initial attendance
INSERT INTO attendance (employee_id, att_date, status, hours_worked) VALUES
(1,'2024-11-01','Present',8),
(1,'2024-11-02','Remote',7.5),
(1,'2024-11-03','Present',8),
(2,'2024-11-01','Present',9),
(2,'2024-11-02','Present',9),
(3,'2024-11-01','Absent',0),
(4,'2024-11-01','Present',8),
(5,'2024-11-01','Remote',7),
(6,'2024-11-01','Present',8),
(7,'2024-11-01','Leave',0),
(8,'2024-11-01','Present',8),
(9,'2024-11-01','Present',8),
(10,'2024-11-01','Present',8),
(11,'2024-11-01','Remote',6),
(12,'2024-11-01','Present',8);

-- Additional attendance (for Query 12 & 15 results)
INSERT INTO attendance (employee_id, att_date, status, hours_worked) VALUES
(1,'2024-11-04','Absent',0),
(1,'2024-11-05','Absent',0),
(1,'2024-11-06','Present',8),

(3,'2024-11-02','Absent',0),
(3,'2024-11-03','Absent',0),
(3,'2024-11-04','Present',8),
(3,'2024-11-05','Present',8),

(5,'2024-11-02','Absent',0),
(5,'2024-11-03','Absent',0),
(5,'2024-11-04','Absent',0),

(7,'2024-11-02','Present',7.5),
(7,'2024-11-03','Absent',0),
(7,'2024-11-04','Present',8),
(7,'2024-11-05','Leave',0),

(10,'2024-11-02','Present',8),
(10,'2024-11-03','Absent',0),
(10,'2024-11-04','Present',8),

(11,'2024-11-02','Absent',0),
(11,'2024-11-03','Absent',0),
(11,'2024-11-04','Present',6);

-- Insert performance records
INSERT INTO performance (employee_id, year, quarter, rating, remarks) VALUES
(1,2024,'Q1',4.2,'Exceeded expectations'),
(1,2024,'Q2',4.4,'Very good'),
(2,2024,'Q1',3.9,'Meets expectations'),
(3,2024,'Q1',4.0,'Good potential'),
(4,2024,'Q1',3.5,'Needs improvement'),
(5,2024,'Q1',3.8,'Satisfactory'),
(8,2024,'Q1',4.1,'Strong performer'),
(9,2024,'Q1',3.9,'Consistent'),
(12,2024,'Q1',4.5,'Top performer'),
(10,2024,'Q1',3.7,'Average');
