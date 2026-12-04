# Project 05: Bank Transactions Analysis

**Level:** Intermediate
**Database:** `p5_bank_db`
**Solution release date:** [add date]

## Overview
You have just joined a digital bank as a data analyst. The product team wants to understand how customers use their accounts: which channels fail the most, who the top customers are, how transaction volume changes through the year, and which customers are inactive. Unlike the earlier projects, this one has **three related tables**, so you will need to join them. You will set up the database, clean the data, explore it, and answer 10 business questions using SQL. It is ideal for anyone who is comfortable with SQL basics and ready for the next step.

## Skills Covered
`JOIN` · `LEFT JOIN` · `UNION ALL` · `GROUP BY` · `HAVING` · subqueries · CTEs (`WITH`) · window functions (`RANK`, `LAG`) · `CASE WHEN` · `DATE_TRUNC` · `AGE` · `COALESCE` · `UPDATE` · `DELETE`

## Dataset
Three CSV files, all in this folder:
- [`customers.csv`](./customers.csv): 300 customers
- [`accounts.csv`](./accounts.csv): 426 accounts
- [`transactions.csv`](./transactions.csv): 6,000 transactions during 2025

All amounts are in Naira (₦).

**How the tables connect**

```
customers (customer_id)  →  accounts (customer_id)  →  transactions (account_id)
```

One customer can have one or more accounts, and one account can have many transactions.

### customers
| Column | Description |
|--------|-------------|
| customer_id | Unique ID for each customer |
| customer_name | Full name |
| gender | Male or Female |
| date_of_birth | Date of birth |
| city | City where the customer lives |
| signup_date | Date the customer joined the bank |

### accounts
| Column | Description |
|--------|-------------|
| account_id | Unique ID for each account |
| customer_id | The customer who owns the account |
| account_type | Savings, Current or Salary |
| open_date | Date the account was opened |
| status | Active, Dormant or Closed |

### transactions
| Column | Description |
|--------|-------------|
| transaction_id | Unique ID for each transaction |
| account_id | The account the transaction belongs to |
| transaction_date | Date of the transaction |
| transaction_type | Deposit, Withdrawal, Transfer, Bill Payment or POS Purchase |
| amount | Transaction amount in Naira |
| channel | Mobile App, USSD, Web, POS, ATM or Branch |
| status | Success or Failed |

## Objectives
1. **Set up the database:** Create `p5_bank_db` and the three tables. Link them using primary and foreign keys, then import the CSVs in the right order (customers, accounts, transactions).
2. **Data exploration:** Find the number of rows in each table and the date range of the transactions.
3. **Data cleaning:** Find missing values in all three tables. Label customers with a missing city as `Unknown`, and delete transactions with a missing amount.
4. **Business analysis:** Use joins, subqueries, CTEs and window functions to answer the business questions below.

## Business Questions
1. Write a query to find the number of customers and the number of accounts in each city, most customers first.
2. Write a query to find the number of successful transactions and their total value for each account type.
3. Write a query to find the number of successful transactions and the total value for each month.
4. Write a query to find the failure rate (%) of transactions for each channel, highest failure rate first.
5. Write a query to find the top 5 customers based on the total value of successful deposits.
6. Write a query to find the customers who have never made a transaction.
7. Write a query to find, for each transaction type, how many successful transactions are above the overall average successful transaction amount.
8. Write a query to group customers by age as at `2025-12-31` (Under 25, 25 to 34, 35 to 44, 45 and above) and find the average successful transaction amount for each age group.
9. Write a query to find the top spender in each city. Spending means successful withdrawals, transfers, bill payments and POS purchases.
10. Write a query to find the total successful deposit value for each month and the percentage change compared with the previous month.

## How to Participate
1. Download the three datasets
2. Create the database and the three tables in PostgreSQL, then import the CSVs
3. Clean the data and write your queries for the business questions
4. Share your solution link or screenshots with me

## Solution
Coming soon.
