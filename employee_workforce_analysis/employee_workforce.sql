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
	

