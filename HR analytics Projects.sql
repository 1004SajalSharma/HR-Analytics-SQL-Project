CREATE DATABASE HR_Analytics;
-- HR Analytics projects
-- STEP 1: Employee Data
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    department VARCHAR(50),
    job_role VARCHAR(50),
    salary DECIMAL(10,2),
    hire_date DATE,
    education VARCHAR(50),
    experience_years INT,
    city VARCHAR(50),
    employment_status VARCHAR(20)
);

INSERT INTO employees VALUES
(101,'Rahul','Sharma','Male',25,'IT','Data Analyst',35000,'2022-01-15','Graduate',2,'Delhi','Active'),
(102,'Priya','Verma','Female',28,'HR','HR Executive',30000,'2021-03-10','Post Graduate',4,'Agra','Active'),
(103,'Amit','Kumar','Male',32,'Finance','Accountant',45000,'2019-06-20','Graduate',7,'Noida','Active'),
(104,'Neha','Singh','Female',26,'IT','Software Developer',40000,'2022-07-12','Graduate',3,'Agra','Active'),
(105,'Rohit','Gupta','Male',35,'Sales','Sales Manager',55000,'2018-02-18','Post Graduate',10,'Delhi','Active'),
(106,'Anjali','Yadav','Female',24,'Marketing','Marketing Executive',28000,'2023-01-05','Graduate',1,'Lucknow','Active'),
(107,'Vikas','Jain','Male',29,'IT','Data Analyst',42000,'2020-11-25','Post Graduate',5,'Noida','Active'),
(108,'Pooja','Mishra','Female',31,'HR','HR Manager',50000,'2018-09-14','Post Graduate',8,'Delhi','Active'),
(109,'Karan','Singh','Male',27,'Finance','Financial Analyst',38000,'2021-05-16','Graduate',3,'Agra','Resigned'),
(110,'Simran','Kaur','Female',30,'Sales','Sales Executive',32000,'2020-08-22','Graduate',5,'Lucknow','Active'),
(111,'Deepak','Sharma','Male',23,'IT','Junior Developer',25000,'2023-06-01','Graduate',1,'Agra','Active'),
(112,'Riya','Gupta','Female',27,'Marketing','Marketing Manager',48000,'2019-12-11','Post Graduate',6,'Noida','Active'),
(113,'Mohit','Verma','Male',33,'Finance','Accountant',46000,'2017-04-19','Graduate',9,'Delhi','Resigned'),
(114,'Sneha','Patel','Female',25,'HR','HR Executive',29000,'2022-10-10','Graduate',2,'Agra','Active'),
(115,'Arjun','Mehta','Male',38,'IT','IT Manager',75000,'2016-02-15','Post Graduate',12,'Noida','Active');

SELECT * FROM Employees;

-- Attendance Table
CREATE TABLE attendance (
    attendance_id INT PRIMARY KEY,
    employee_id INT,
    attendance_date DATE,
    check_in TIME,
    check_out TIME,
    status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);


INSERT INTO attendance VALUES
(1,101,'2026-01-01','09:00','18:00','Present'),
(2,102,'2026-01-01','09:15','18:00','Present'),
(3,103,'2026-01-01',NULL,NULL,'Absent'),
(4,104,'2026-01-01','09:30','18:15','Present'),
(5,105,'2026-01-01','09:00','18:00','Present'),
(6,106,'2026-01-01',NULL,NULL,'Leave'),
(7,107,'2026-01-01','09:10','18:00','Present'),
(8,108,'2026-01-01','09:00','18:00','Present'),
(9,109,'2026-01-01','09:20','18:00','Present'),
(10,110,'2026-01-01',NULL,NULL,'Absent'),
(11,111,'2026-01-01','09:00','18:00','Present'),
(12,112,'2026-01-01','09:05','18:00','Present'),
(13,113,'2026-01-01',NULL,NULL,'Leave'),
(14,114,'2026-01-01','09:00','18:00','Present'),
(15,115,'2026-01-01','09:00','18:00','Present'),
(16,101,'2026-01-02','09:05','18:00','Present'),
(17,102,'2026-01-02',NULL,NULL,'Absent'),
(18,103,'2026-01-02','09:00','18:00','Present'),
(19,104,'2026-01-02','09:00','18:00','Present'),
(20,105,'2026-01-02','09:00','18:00','Present');

SELECT * FROM Attendance;

update attendance
set check_in = '09:20:00'
where attendance_id = 3;

-- Step 3: Leave Table
CREATE TABLE leaves (
    leave_id INT PRIMARY KEY,
    employee_id INT,
    leave_type VARCHAR(30),
    start_date DATE,
    end_date DATE,
    total_days INT,
    leave_status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO leaves VALUES
(1,101,'Sick Leave','2026-01-05','2026-01-06',2,'Approved'),
(2,102,'Casual Leave','2026-01-10','2026-01-10',1,'Approved'),
(3,103,'Annual Leave','2026-01-12','2026-01-15',4,'Approved'),
(4,104,'Sick Leave','2026-01-18','2026-01-18',1,'Rejected'),
(5,105,'Casual Leave','2026-02-01','2026-02-02',2,'Approved'),
(6,106,'Annual Leave','2026-02-05','2026-02-07',3,'Pending'),
(7,107,'Sick Leave','2026-02-10','2026-02-11',2,'Approved'),
(8,108,'Casual Leave','2026-02-15','2026-02-15',1,'Approved'),
(9,109,'Annual Leave','2026-02-20','2026-02-22',3,'Approved'),
(10,110,'Sick Leave','2026-03-01','2026-03-02',2,'Approved'),
(11,111,'Casual Leave','2026-03-05','2026-03-05',1,'Pending'),
(12,112,'Annual Leave','2026-03-10','2026-03-12',3,'Approved'),
(13,113,'Sick Leave','2026-03-15','2026-03-15',1,'Approved'),
(14,114,'Casual Leave','2026-03-20','2026-03-21',2,'Rejected'),
(15,115,'Annual Leave','2026-03-25','2026-03-28',4,'Approved');

SELECT * FROM leaves;

-- Step 4: Performance Table
CREATE TABLE performance (
    performance_id INT PRIMARY KEY,
    employee_id INT,
    review_year INT,
    performance_score DECIMAL(3,1),
    rating VARCHAR(20),
    projects_completed INT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO performance VALUES
(1,101,2025,4.5,'Excellent',5),
(2,102,2025,3.8,'Good',3),
(3,103,2025,4.2,'Excellent',4),
(4,104,2025,3.5,'Good',4),
(5,105,2025,4.8,'Excellent',8),
(6,106,2025,3.2,'Average',2),
(7,107,2025,4.6,'Excellent',6),
(8,108,2025,4.1,'Excellent',5),
(9,109,2025,2.8,'Average',2),
(10,110,2025,3.7,'Good',4),
(11,111,2025,3.4,'Good',3),
(12,112,2025,4.7,'Excellent',7),
(13,113,2025,2.5,'Poor',1),
(14,114,2025,3.9,'Good',4),
(15,115,2025,4.9,'Excellent',9);

SELECT * FROM Performance;

-- Step 5: Training Table
CREATE TABLE training (
    training_id INT PRIMARY KEY,
    employee_id INT,
    training_name VARCHAR(100),
    training_date DATE,
    training_duration INT,
    training_status VARCHAR(20),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

INSERT INTO training VALUES
(1,101,'SQL Training','2026-01-10',5,'Completed'),
(2,102,'HR Management','2026-01-12',3,'Completed'),
(3,103,'Financial Analysis','2026-01-15',4,'Completed'),
(4,104,'Python Training','2026-01-18',6,'Completed'),
(5,105,'Leadership Skills','2026-01-20',3,'Completed'),
(6,106,'Digital Marketing','2026-01-22',4,'Pending'),
(7,107,'Power BI Training','2026-01-25',5,'Completed'),
(8,108,'HR Analytics','2026-01-28',4,'Completed'),
(9,109,'Excel Advanced','2026-02-01',3,'Pending'),
(10,110,'Sales Training','2026-02-05',5,'Completed'),
(11,111,'Python Training','2026-02-08',6,'Pending'),
(12,112,'Marketing Analytics','2026-02-10',4,'Completed'),
(13,113,'Financial Analysis','2026-02-12',3,'Completed'),
(14,114,'Communication Skills','2026-02-15',2,'Completed'),
(15,115,'Leadership Skills','2026-02-18',5,'Completed');

SELECT * FROM Training;

-- HR Analytics SQL Analysis
-- EMPLOYEE ANALYSIS
SELECT * FROM employees;
-- 1. How many total employees are working in the company?
SELECT Count(*) as Total_employees
from employees;
-- 2. Find the department-wise employee count.
SELECT  department,Count(*) as Dep_wise_emp
from employees
group by department
order by Dep_wise_emp DESC;

-- 3. Find the gender-wise employee distribution.
SELECT gender,Count(*) as gender_wise
from employees
Group by gender
order by gender_wise desc;
-- 4. Calculate the average age of employees.
SELECT avg(age) as average_age
From employees;
SELECT ROUND(AVG(age), 2) AS average_age
FROM employees;
-- 5. Find the highest and lowest employee salaries.
SELECT 
MAX(salary) as HIGH_salary,
MIN(salary) as LOWEST_salary
from employees;
-- 6. Find the city-wise employee count.
SELECT City, count(*) as City_wise
from employees
group by City;
-- 7. Find the number of active and resigned employees.
SELECT employment, count(*) as Total_emp
from employees
group by status;


-- 8. Calculate the department-wise average salary.
SELECT department,count(salary) as dep_salary from employees
group by department
order by dep_salary DESC; 

-- Attendance Analysis

select * from attendance;
select * from employees;
-- 1. Calculate the total number of Present, Absent, and Leave records.
SELECT status, count(*) from attendance
group by status;
-- 2. Calculate the employee-wise attendance percentage.
SELECT
    employee_id,
    ROUND(
        (SUM(CASE WHEN status = 'Present' THEN 1 ELSE 0 END) * 100.0) 
        / COUNT(*), 2
    ) AS attendance_percentage
FROM attendance
GROUP BY employee_id;
-- 3. Find the employees with the highest number of absences.
select employee_id, count(*) as total_absent from attendance
where status = 'absent'
group  by employee_id
order by total_absent DESC;
-- 4. Calculate the department-wise attendance percentage.
SELECT e.department,
ROUND(SUM(CASE WHEN Status = 'Present' THEN 1 ELSE 0 END) * 100.0 / Count(*),2) as attendance_per
FROM attendance a
inner join 
employees e
on a.employee_id = e.employee_id
group by department
order by attendance_per DESC;
-- 5. Find the employees who check in late.
SELECT employee_id,
attendance_date,check_in from attendance
where check_in > '09:30:00'
order by check_in DESC;

-- Leave analysis
SELECT * FROM Leaves;
-- Total leaves taken by each employee.
SELECT Employee_id,Sum(total_days) as total_leave
from leaves
where leave_status = 'Approved'
group by employee_id
order by total_leave DESC;

-- Approved, Rejected aur Pending leaves count karo.
Select leave_status,count(total_days) as total_leaves
from leaves
group by leave_status;

-- Kis employee ne sabse zyada leaves li hain?
select employee_id, sum(total_days) as max_leaves
from leaves
where leave_status = 'Approved'
group by employee_id
order by max_leaves DESC
limit 1;
-- Department-wise total leaves nikalo.
Select e.department,sum(total_days) as dep_leaves
from leaves l
inner join
employees e
on l.Employee_id = e.Employee_id 
where leave_status = 'Approved'
group by e.department
order by dep_leaves DESC;
-- Leave type-wise analysis karo.
Select leave_type,count(*) as leave_request,sum(total_days) as total_days
from leaves
where leave_status = 'Approved'
group by leave_type
order by total_days;

-- Performance Analysis
Select * from Performance;
--1Calculate the average performance score of employees.
SELECT avg(performance_score) as avg_per
from performance;
-- 2. Find the highest-performing employees.
Select employee_id,max(performance_score) as high_per
from performance
group by employee_id
order by high_per desc
limit 1;
-- 3. Calculate the department-wise average performance score.
Select e.department,sum(performance_score) as per_score
from performance p
inner join 
employees e
on p.employee_id = e.employee_id
group by e.department 
order by per_score DESC;


-- 4. Count the number of employees in each performance category: Excellent, Good, Average, and Poor.
Select count(employee_id)as emp_count,rating from performance
group by rating
order by emp_count DESC;
-- 5. Compare employee performance scores with their salaries.
Select p.employee_id,p.performance_score,e.salary
from performance p
inner join 
employees e
on p.employee_id = e.employee_id
order by performance_score DESC;

-- Traning Analysis
 Select * from Training;
-- Calculate the total number of training programs.
Select count(Training_name) from Training;
-- Count the completed and pending training programs.
Select Training_status,count(Training_name) as Status from training
group by training_status
order by status DESC;
-- Find the number of completed training programs for each employee.
Select Employee_id,Count(Training_status) as status from Training
where Training_status = 'Completed'
group by Employee_id
order by status DESC;
-- Calculate department-wise training participation.
SELECT e.department,count(*) as dep_cal
from training t
inner join 
employees e
on t.employee_id = e.employee_id
group by e.department
order by dep_cal DESC;
-- Calculate the average training duration.
Select count(training_duration) as tra_dur from training;



-- Advanced JOIN analysis
-- Find the total number of employees and the average salary for each department.
select department, count(employee_id) as emp_count,Round(avg(salary),2) as emp_salary
from employees
group by department
order by emp_count,emp_salary DESC;
-- Display each employee's name, department, salary, and performance score.
Select e.Employee_id,e.First_name,e.department,e.salary,p.performance_score
from employees e
inner join 
performance p
on e.employee_id = p.employee_id;
-- Find employees whose salaries are higher than their department's average salary.
Select first_name,department,salary from employees 
where salary > (select avg(salary)
from employees
where department = department);
-- Find employees who have not completed any training programs yet.
Select Employee_id,Training_status
from Training
where training_status = 'pending';
-- Find employees whose attendance percentage is below 80%.
Select e.employee_id,e.first_name,a.
-- Display each employee's name, total number of approved leaves, and total leave days.
SELECT
    e.first_name,
    COUNT(l.leave_id) AS approved_leaves,
    COALESCE(SUM(l.total_days), 0) AS total_days

FROM employees e

LEFT JOIN leaves l
ON e.employee_id = l.employee_id
AND l.leave_status = 'Approved'

GROUP BY
    e.employee_id,
    e.first_name

ORDER BY total_days DESC;

select * from leaves;
select DISTINCT leave_status from leaves;
-- Compare the average performance score and average salary department-wise.
Select e.department,
       round(avg(p.performance_score),2) as per_score ,         
       round(avg(e.salary),2) as avg_salary
from employees e
inner join 
performance p
on e.employee_id = p.employee_id
group by e.department
order by per_score,
         avg_salary
DESC;

-- SUBQUERY & CTE
-- Company ki second-highest salary find karo.
SELECT max(Salary) as second_high_salary
from employees
where salary < (
        select max(salary) from employees
);
-- Har department mein highest salary lene wale employees find karo.
Select first_name,department,salary
from employees 
where(department,salary) IN (
 select department,MAX(salary) from employees
 group by department
 );


-- Company ke average performance score se zyada score wale employees find karo.
Select * from performance;
Select e.first_name,
e.department, p.performance_score
from employees e
join performance p
on e.employee_id = p.employee_id
where p.performance_score > (
       select avg(performance_score) from performance
);
-- Average salary se zyada salary lene wale employees ki list nikalo.
select first_name,department,salary from employees
where salary > (select avg(salary) as  avg_salary
from employees);
-- Aise employees find karo jinki salary company ki average salary se zyada hai, lekin performance score 3.5 se kam hai.
select e.first_name,e.department,e.salary,p.performance_score
from employees e
inner join
performance p
on e.employee_id = p.employee_id
where e.salary > (select Avg(salary) from employees)
and p.performance_score < 3.5;
-- Har department mein employees ki salary ko department average salary ke saath compare karo.
WITH dept_avg AS (
select
department,round(avg(salary),2) as avg_salary
from employees
group by department
)
select e.employee_id,e.first_name,e.department,e.salary,d.avg_salary,
 case
 When salary > d.avg_salary then 'Above Average'
 when salary < d.avg_salary then 'Below Average'
 else 'Equal Average'
 END AS salary_comparison
 from employees e
 join dept_avg d
 on e.department = d.department;

WITH dept_avg AS (
    SELECT
        department,
        round(AVG(salary),2) AS avg_salary
    FROM employees
    GROUP BY department
)

SELECT
    e.employee_id,
    e.first_name,
    e.department,
    e.salary,
    d.avg_salary,
    CASE
        WHEN e.salary > d.avg_salary THEN 'Above Average'
        WHEN e.salary < d.avg_salary THEN 'Below Average'
        ELSE 'Equal Average'
    END AS salary_comparison
FROM employees e
JOIN dept_avg d
ON e.department = d.department; 
select * from training;
-- Aise employees find karo jinhone company join karne ke baad koi training complete nahi ki.
SELECT e.employee_id,e.first_name,e.department,e.hire_date
from employees e
where not exists(
select  from training t
where t.employee_id = e.employee_id
and t.training_status = 'Completed'
and t.training_date >= e.hire_date
);

-- WINDOW FUNCTIONS
-- Department-wise salary ranking nikalo using RANK().
SELECT Department,salary,
RANK() over(Partition by department ORDER BY salary DESC) as dep_salary
from employees;
-- Company ke top 5 highest-paid employees find karo using DENSE_RANK().
WITH salary_rank as(
SELECT first_name,salary,
DENSE_RANK() over( ORDER BY salary DESC) as salary_rank
from employees
)
select* from salary_rank
where salary_rank <5;
-- Har department mein second-highest salary wale employee ko find karo.
with salary_rank as(
select first_name,department,salary,
DENSE_RANK() over(Partition by Department ORDER by salary DESC) as Salary_rank
from employees)
select * from salary_rank
where salary_rank = 2;

-- Employees ko salary ke basis par rank karo using ROW_NUMBER().
Select salary ,
ROW_number() over(order by salary DESC) as row_num
from employees;
-- Department-wise cumulative salary calculate karo.c
select  department,salary,
sum(salary) over(partition by department order by salary desc) as cumulative_salary
from employees;
-- Har department mein previous employee ki salary compare karo using LAG().
select department,salary,
LAG(salary) Over(partition by department order by salary) as previous_salary
from employees;
-- Highest performance score wale top 3 employees in each department find karo.
With performance_rank as (
   select e.employee_id,e.first_name,e.department,p.performance_score,
   DENSE_Rank() over(partition by e.department order by p.performance_score desc) as  performance_score
   from employees e
   join 
   performance p
   on e.employee_id = p.employee_id
   )

select * from performance_rank
limit 3;
   
	   