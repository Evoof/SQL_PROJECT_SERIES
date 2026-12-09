DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;

-- Customers table
CREATE TABLE customers (
    customer_id    INT PRIMARY KEY,
    customer_name  VARCHAR(50),
    gender         VARCHAR(10),
    date_of_birth  DATE,
    city           VARCHAR(30),
    signup_date    DATE
);

-- Accounts table (each account belongs to a customer)
CREATE TABLE accounts (
    account_id    INT PRIMARY KEY,
    customer_id   INT REFERENCES customers(customer_id),
    account_type  VARCHAR(20),
    open_date     DATE,
    status        VARCHAR(20)
);

-- Transactions table (each transaction belongs to an account)
CREATE TABLE transactions (
    transaction_id    INT PRIMARY KEY,
    account_id        INT REFERENCES accounts(account_id),
    transaction_date  DATE,
    transaction_type  VARCHAR(30),
    amount            NUMERIC(12,2),
    channel           VARCHAR(20),
    status            VARCHAR(10)
);

--Loading the customers table
COPY customers
FROM '/private/tmp/customers.csv'
WITH (FORMAT csv, HEADER true);

--Loading the accounts table
COPY accounts
FROM '/private/tmp/accounts.csv'
WITH (FORMAT csv, HEADER true);

--Loading the transactions TABLE
COPY transactions
FROM '/private/tmp/transactions.csv'
WITH (FORMAT csv, HEADER true);

--DATA EXPLORATION

--Checking the row count for each TABLE
SELECT 'customers' AS table_name,
	COUNT(*) AS total_rows
FROM public.customers
UNION ALL
SELECT 'accounts',
	COUNT(*)
FROM public.accounts
UNION ALL
SELECT 'transactions',
	COUNT(*)
FROM public.transactions;

--Lets check the first and the last transaction done.
SELECT
	MAX(transaction_date) AS last_transaction,
	MIN(transaction_date) AS first_transaction
FROM public.transactions;

--Checking for NULL
SELECT *
FROM public.customers
WHERE
	customer_name IS NULL OR
	gender IS NULL OR
	date_of_birth IS NULL OR
	city IS NULL OR
	signup_date IS NULL;

SELECT *
FROM public.accounts
WHERE
	account_id IS NULL OR
	account_type IS NULL OR
	open_date IS NULL OR
	status IS NULL;

SELECT *
FROM public.transactions
WHERE
	account_id IS NULL OR
	transaction_date IS NULL OR
	transaction_type IS NULL OR
	amount IS NULL OR
	channel IS NULL OR
	status IS NULL;

DELETE FROM public.transactions
WHERE amount IS NULL;

UPDATE customers
SET city = COALESCE(city, 'Unknown')
WHERE city IS NULL;

--Business Questions

--Write a query to find the number of customers and the number of accounts in each city, most customers first.
SELECT c.city,
	COUNT(DISTINCT c.customer_id) AS total_customers,
	COUNT(DISTINCT a.account_id) AS total_accounts
FROM public.customers c
LEFT JOIN public.accounts a ON a.customer_id = c.customer_id
GROUP BY c.city
ORDER BY total_customers DESC;

--Write a query to find the number of successful transactions and their total value for each account type.
SELECT a.account_type,
	COUNT(a.account_id) AS total_count,
	ROUND(SUM(t.amount),2) AS total_value
FROM public.transactions t
JOIN public.accounts a ON a.account_id = t.account_id
WHERE t.status = 'Success'
GROUP BY a.account_type
ORDER BY total_value;

--Write a query to find the number of successful transactions and the total value for each month.
SELECT
	DATE_TRUNC('month', transaction_date)::DATE AS month,
	COUNT(*) AS total_trns_number,
	SUM(amount) AS total_value
FROM public.transactions
WHERE status = 'Success'
GROUP BY month;

--Write a query to find the failure rate (%) of transactions for each channel, highest failure rate first.
SELECT channel,
	COUNT(*) FILTER(WHERE status = 'Failed') * 100 / COUNT(*) AS failure_rate
FROM public.transactions
GROUP BY channel
ORDER BY failure_rate DESC;

--Write a query to find the top 5 customers based on the total value of successful deposits.
SELECT c.customer_id, c.customer_name,
	SUM(t.amount) AS total_deposits
FROM public.customers c
JOIN public.accounts a ON a.customer_id = c.customer_id
JOIN public.transactions t ON t.account_id = a.account_id
WHERE t.transaction_type = 'Deposit' AND t.status = 'Success'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_deposits DESC
LIMIT 5;

--Write a query to find the customers who have never made a transaction.
SELECT c.customer_id, c.customer_name
FROM public.customers c
LEFT JOIN public.accounts a ON a.customer_id = c.customer_id
LEFT JOIN public.transactions t ON t.account_id = a.account_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(t.transaction_id) = 0
ORDER BY c.customer_id;

--Write a query to find the number of accounts and the total value of successful transactions for each account status.
SELECT t.status,
	COUNT(DISTINCT a.account_id) AS number_of_account,
	SUM(t.amount) AS total_value
FROM public.accounts a
LEFT JOIN public.transactions t ON t.account_id = a.account_id
WHERE t.status = 'Success'
GROUP BY t.status
ORDER BY total_value;

--Write a query to group customers by age as at 2025-12-31 (Under 25, 25 to 34, 35 to 44, 45 and above) and find the average successful transaction amount for each age group.
SELECT 
	CASE
		WHEN EXTRACT(YEAR FROM AGE(DATE '2025-12-31', c.date_of_birth)) < 25 THEN 'under 25'
		WHEN EXTRACT(YEAR FROM AGE(DATE '2025-12-31', c.date_of_birth)) BETWEEN 25 AND 34 THEN '25 to 34'
		WHEN EXTRACT(YEAR FROM AGE(DATE '2025-12-31', c.date_of_birth)) BETWEEN 35 AND 44 THEN '35 to 44'
		ELSE '45 and above'
	END AS age_group,
	COUNT(*) AS total_transactions,
	ROUND(AVG(t.amount),2) AS average_trans_amount
FROM public.transactions t
JOIN public.accounts a ON a.account_id = t.account_id
JOIN public.customers c ON c.customer_id = a.customer_id
WHERE t.status = 'Success'
GROUP BY age_group
ORDER BY average_trans_amount DESC;

--Write a query to find the total value of successful transactions for each city, highest first.
SELECT c.city,
	SUM(t.amount) AS total_successful_value
FROM public.customers c
JOIN public.accounts a ON a.customer_id = c.customer_id
JOIN public.transactions t ON t.account_id = a.account_id
WHERE t.status = 'Success'
GROUP BY c.city
ORDER BY total_successful_value DESC;

--Write a query to find the customers who made more than 50 successful transactions, with their number of transactions and total value.
SELECT c.customer_id, c.customer_name,
	COUNT(*) AS total_transactions,
	SUM(t.amount) AS total_value
FROM public.customers c
JOIN public.accounts a ON a.customer_id = c.customer_id
JOIN public.transactions t ON a.account_id = t.account_id
WHERE t.status = 'Success'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(transaction_id) > 50
ORDER BY total_value DESC;









