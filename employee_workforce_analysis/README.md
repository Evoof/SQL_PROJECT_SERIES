# Project 04: Employee Workforce Analysis

**Level:** Beginner
**Database:** `p4_hr_db`
**Solution release date:** [add date]

## Overview
You have just joined a growing company as a junior HR data analyst. Management wants to understand the workforce: who the highest earners are, how salaries compare across departments and genders, how hiring has changed over the years, and which departments perform best. In this project you will set up a PostgreSQL database, clean the data, explore it, and answer 10 business questions using SQL. It is ideal for anyone starting their SQL journey.

## Skills Covered
`WHERE` · `ORDER BY` · `LIMIT` · `COUNT` · `SUM` · `AVG` · `ROUND` · `GROUP BY` · `HAVING` · `EXTRACT` · `CASE WHEN` · `DELETE`

## Dataset
File: [`employee_workforce.csv`](./employee_workforce.csv)
400 employees across 7 departments. All salaries are monthly and in Naira (₦).

| Column | Description |
|--------|-------------|
| employee_id | Unique ID for each employee |
| employee_name | Full name of the employee |
| gender | Male or Female |
| age | Age of the employee |
| department | Department the employee works in |
| job_level | Junior, Mid-level, Senior or Manager |
| hire_date | Date the employee was hired |
| monthly_salary | Monthly salary in Naira |
| performance_rating | Performance rating from 1 to 5 |
| employment_type | Full-time, Part-time or Contract |
| city | City where the employee is based |
| leave_days_taken | Number of leave days taken this year |

## Objectives
1. **Set up the database:** Create `p4_hr_db`, create a table called `employees`, and import the CSV.
2. **Data exploration:** Find the total employees, the departments, the job levels, and the earliest and latest hire date.
3. **Data cleaning:** Find and delete any records with missing values.
4. **Business analysis:** Use SQL to answer the business questions below.

## Business Questions
1. Write a query to retrieve all Managers hired before `2020-01-01`, longest-serving first.
2. Write a query to find the 10 highest-paid employees (show name, department, job level and salary).
3. Write a query to find the number of employees and the total monthly salary bill for each department, highest salary bill first.
4. Write a query to find the number of employees hired in each year.
5. Write a query to find the average monthly salary of each gender within each job level.
6. Write a query to group employees into salary bands and count the employees in each (Low: below 300,000, Medium: 300,000 to 700,000, High: above 700,000).
7. Write a query to find the departments whose average performance rating is above 3.5.
8. Write a query to find the average number of leave days taken in each department, highest first.
9. Write a query to find the number of top performers (rating of 5) in each department.
10. Write a query to find the number of employees and the average monthly salary for each employment type.

## How to Participate
1. Download the dataset
2. Create the database and the table in PostgreSQL, then import the CSV
3. Clean the data and write your queries for the business questions
4. Share your solution link or screenshots with me

## Answers
```sql

--Confirming if table exists
DROP TABLE IF exists employees;

--Creating the TABLE
CREATE TABLE employees(
employee_id	INT PRIMARY KEY,
employee_name VARCHAR(50) NOT NULL,
gender VARCHAR(10),
age INT,
department VARCHAR(30),
job_level VARCHAR(30),
hire_date DATE,
monthly_salary NUMERIC(12,2),
performance_rating INT,
employment_type VARCHAR(20),
city VARCHAR(30),
leave_days_taken INT
);

--Loading the data into the table
COPY employees
FROM '/private/tmp/employee_workforce.csv'
WITH (FORMAT csv, HEADER true);

--Checking the DATA
SELECT *
FROM employees;

-- Count of DATA
SELECT
	COUNT(*)
FROM employees;

--Cleaning the DATA
SELECT *
FROM employees
WHERE
	employee_name IS NULL OR
	gender IS NULL OR
	age IS NULL OR
	department IS NULL OR
	job_level IS NULL OR
	hire_date IS NULL OR
	monthly_salary IS NULL OR
	performance_rating IS NULL OR
	employment_type IS NULL OR
	city IS NULL OR
	leave_days_taken IS NULL;

--Deleting the null values
DELETE
FROM employees
WHERE
	employee_name IS NULL OR
	gender IS NULL OR
	age IS NULL OR
	department IS NULL OR
	job_level IS NULL OR
	hire_date IS NULL OR
	monthly_salary IS NULL OR
	performance_rating IS NULL OR
	employment_type IS NULL OR
	city IS NULL OR
	leave_days_taken IS NULL;

-- Lets explore the DATA

-- Total number of employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- Unique departments
SELECT DISTINCT department
FROM employees;

-- Unique job levels
SELECT DISTINCT job_level
FROM employees;

-- Earliest and latest hire date
SELECT
    MIN(hire_date) AS earliest_hire,
    MAX(hire_date) AS latest_hire
FROM employees;

--Business Questions

--Write a query to retrieve all Managers hired before 2020-01-01, longest-serving first.
SELECT *
FROM employees
WHERE job_level = 'Manager' AND
	hire_date < '2020-01-01'
ORDER BY hire_date ASC;

--Write a query to find the 10 highest-paid employees (show name, department, job level and salary).
SELECT employee_name,department,job_level,monthly_salary
FROM employees
ORDER BY monthly_salary DESC
LIMIT 10;

--Write a query to find the number of employees and the total monthly salary bill for each department, highest salary bill first.
SELECT department,
	COUNT(*) AS total_emp_count,
	SUM(monthly_salary) AS total_mnth_salary_bill
FROM employees
GROUP BY department
ORDER BY total_mnth_salary_bill DESC;

--Write a query to find the number of employees hired in each year.
SELECT
	EXTRACT(YEAR FROM hire_date) AS hire_year,
	COUNT(*) AS number_of_employees
FROM employees
GROUP BY hire_year;

--Write a query to find the average monthly salary of each gender within each job level.
SELECT gender, job_level,
	ROUND(AVG(monthly_salary),2) AS avg_monthly_salary
FROM employees
GROUP BY job_level, gender;

--Write a query to group employees into salary bands and count the employees in each (Low: below 300,000, Medium: 300,000 to 700,000, High: above 700,000).
SELECT
	CASE
		WHEN monthly_salary < 300000 THEN 'Low'
		WHEN monthly_salary BETWEEN 300000 AND 700000 THEN 'Medium'
		ELSE 'High'
		END AS Salary_bands,
	COUNT(*) AS total_employees
FROM employees
GROUP BY Salary_bands
ORDER BY total_employees DESC;

--Write a query to find the departments whose average performance rating is above 3.5.
SELECT department,
	ROUND(AVG(performance_rating),2) AS avg_rating
FROM employees
GROUP BY department
HAVING AVG(performance_rating) > 3.5
ORDER BY avg_rating DESC;

--Write a query to find the average number of leave days taken in each department, highest first.
SELECT department,
	ROUND(AVG(leave_days_taken),2) AS avg_leave
FROM employees
GROUP BY department
ORDER BY avg_leave DESC;

--Write a query to find the number of top performers (rating of 5) in each department.
SELECT department,
	COUNT(*) AS no_performance
FROM employees
WHERE performance_rating = 5
GROUP BY department
ORDER BY no_performance DESC;

--Write a query to find the number of employees and the average monthly salary for each employment type.
SELECT employment_type,
	COUNT(*) AS total_employees,
	ROUND(AVG(monthly_salary),2) AS avg_monthly_salary
FROM employees
GROUP BY employment_type
ORDER BY avg_monthly_salary DESC;
	
```

## Findings

- **Top Earners**: The 10 highest-paid employees are all Managers, mostly in Engineering and Finance. The highest monthly salary is ₦1,485,000. 14 Managers have been with the company since before 2020.
- **Salary Distribution**: Most employees (250) fall in the Medium salary band, 75 are in the High band and 65 in the Low band.
- **Gender Pay**: Average salaries for men and women are close within every job level, with no big gap at any level.
- **Hiring Trend**: Hiring grew steadily from 5 hires in 2015 to a peak of 65 in 2022, then dropped to 39 in 2024.
- **Performance**: Only Finance (3.75), Customer Support (3.61) and Marketing (3.57) had an average rating above 3.5. Operations has the most top performers (13).
- **Leave Days**: Human Resources took the most leave on average (12.8 days) and Finance the least (9.5 days).
- **Employment Type**: Full-time staff earn the most on average (₦531,821), ahead of Part-time (₦405,800) and Contract (₦370,873).

## Reports

- **Payroll Summary**: Engineering has the highest monthly salary bill (₦47.7M) and Customer Support the lowest (₦10.8M).
- **Hiring Analysis**: Number of employees hired each year from 2015 to 2024.
- **Performance Insights**: Average ratings, top performers and leave days for each department.

## Conclusion

This project covered database setup, data cleaning, exploration and business analysis on employee workforce data. The findings show that Engineering carries the biggest salary bill, pay is fairly equal across genders, and hiring has slowed since 2022. HR can use these insights to plan budgets, hiring and staff retention.
