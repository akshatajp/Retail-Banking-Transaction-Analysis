
#RETAIL BANKING TRANSACTION ANALYSIS
#MYSQL PROJECT
#PART 1
#DATABASE+TABLES+CSV IMPORT+BASIC ANALYSIS
#STEP 1:DATABASE CREATION


CREATE DATABASE  retail_banking_db;
use retail_banking_db;

#STEP 2: CREATE BRANCHES TABLE


CREATE TABLE IF NOT EXISTS branches (
    branch_id VARCHAR(10) PRIMARY KEY,
    branch_name VARCHAR(100) NOT NULL,
    city VARCHAR(50),
    state VARCHAR(30),
    region VARCHAR(30),
    opening_date DATE,
    employee_count INT
);

#STEP 3: CREATE CUSTOMERS TABLE


CREATE TABLE IF NOT EXISTS customers (
    customer_id VARCHAR(20) PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(20),
    city VARCHAR(50),
    state VARCHAR(30),
    customer_since DATE,
    kyc_status VARCHAR(20),
    segment VARCHAR(30),
    annual_income DECIMAL(12,2),
    credit_score INT,
    is_active VARCHAR(3)
);

#STEP 4:CREATE ACCOUNTS TABLE


CREATE TABLE IF NOT EXISTS accounts (
    account_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    branch_id VARCHAR(10) NOT NULL,
    account_type VARCHAR(30),
    open_date DATE,
    close_date DATE,
    current_balance DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    overdraft_limit DECIMAL(12,2),
    status VARCHAR(20),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);

#STEP 5:CREATE LOANS TABLE

CREATE TABLE IF NOT EXISTS loans (
    loan_id VARCHAR(20) PRIMARY KEY,
    customer_id VARCHAR(20) NOT NULL,
    branch_id VARCHAR(10) NOT NULL,
    loan_type VARCHAR(30),
    principal_amount DECIMAL(15,2),
    interest_rate DECIMAL(5,2),
    tenure_months INT,
    disbursement_date DATE,
    maturity_date DATE,
    emi_amount DECIMAL(12,2),
    outstanding_balance DECIMAL(15,2),
    loan_status VARCHAR(30),
    purpose VARCHAR(50),

    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    FOREIGN KEY (branch_id)
        REFERENCES branches(branch_id)
);

#STEP 6:CREATE CARDS TABLE


CREATE TABLE IF NOT EXISTS cards (
    card_id VARCHAR(20) PRIMARY KEY,
    account_id VARCHAR(20) NOT NULL,
    card_type VARCHAR(20),
    issue_date DATE,
    expiry_date DATE,
    credit_limit DECIMAL(12,2),
    outstanding_balance DECIMAL(12,2),
    reward_points INT,
    is_active VARCHAR(3),
    network VARCHAR(20),

    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);

#STEP 7:CREATE TRANSACTIONS TABLE


CREATE TABLE IF NOT EXISTS transactions (
    transaction_id VARCHAR(20) PRIMARY KEY,
    account_id VARCHAR(20) NOT NULL,
    transaction_date DATE,
    transaction_time TIME,
    transaction_type VARCHAR(30),
    amount DECIMAL(15,2),
    channel VARCHAR(30),
    description VARCHAR(50),
    balance_after DECIMAL(15,2),
    status VARCHAR(20),

    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);

#STEP 8: CREATE LOAN_PAYMENTS TABLE
CREATE TABLE IF NOT EXISTS loan_payments (
    payment_id VARCHAR(20) PRIMARY KEY,
    loan_id VARCHAR(20) NOT NULL,
    payment_date DATE,
    scheduled_amount DECIMAL(12,2),
    paid_amount DECIMAL(12,2),
    principal_paid DECIMAL(12,2),
    interest_paid DECIMAL(12,2),
    penalty DECIMAL(12,2),
    days_late INT,
    payment_method VARCHAR(30),
    status VARCHAR(20),

    FOREIGN KEY (loan_id)
        REFERENCES loans(loan_id)
);

#STEP 9:VERIFY TABLE CREATION


SHOW TABLES;

DESCRIBE branches;
DESCRIBE customers;
DESCRIBE accounts;
DESCRIBE loans;
DESCRIBE cards;
DESCRIBE transactions;
DESCRIBE loan_payments;

#STEP 10:ENABLE LOCAL INFILE

SET GLOBAL local_infile = 1;

#STEP 11: IMPORT CSV FILES
#1.IMPORT BRANCHES

LOAD DATA LOCAL INFILE
'C:/Users/hp/Documents/Retail_Banking_Transaction_Analysis/Datasets/branches.csv'
INTO TABLE branches
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(branch_id, branch_name, city, state, region, opening_date, employee_count);

# 2. IMPORT CUSTOMERS

LOAD DATA LOCAL INFILE
'C:/Users/hp/Documents/Retail_Banking_Transaction_Analysis/Datasets/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(customer_id, first_name, last_name, date_of_birth, gender,
city, state, customer_since, kyc_status, segment,
annual_income, credit_score, is_active);

#3.IMPORT ACCOUNTS

LOAD DATA LOCAL INFILE
'C:/Users/hp/Documents/Retail_Banking_Transaction_Analysis/Datasets/accounts.csv'
INTO TABLE accounts
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(account_id, customer_id, branch_id, account_type,
open_date, @close_date, current_balance, interest_rate,
overdraft_limit, status)
SET close_date = NULLIF(@close_date, '');

#4.IMPORT LOANS

LOAD DATA LOCAL INFILE
'C:/Users/hp/Documents/Retail_Banking_Transaction_Analysis/Datasets/loans.csv'
INTO TABLE loans
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(loan_id, customer_id, branch_id, loan_type,
principal_amount, interest_rate, tenure_months,
disbursement_date, maturity_date, emi_amount,
outstanding_balance, loan_status, purpose);

#5.IMPORT CARDS

LOAD DATA LOCAL INFILE
'C:/Users/hp/Documents/Retail_Banking_Transaction_Analysis/Datasets/cards.csv'
INTO TABLE cards
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(card_id, account_id, card_type, issue_date, expiry_date,
credit_limit, outstanding_balance, reward_points,
is_active, network);

#6.IMPORT TRANSACTIONS

LOAD DATA LOCAL INFILE
'C:/Users/hp/Documents/Retail_Banking_Transaction_Analysis/Datasets/transactions.csv'
INTO TABLE transactions
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(transaction_id, account_id, transaction_date,
transaction_time, transaction_type, amount,
channel, description, balance_after, status);

#7.IMPORT LOAN PAYMENTS

LOAD DATA LOCAL INFILE
'C:/Users/hp/Documents/Retail_Banking_Transaction_Analysis/Datasets/loan_payments.csv'
INTO TABLE loan_payments
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(payment_id, loan_id, payment_date, scheduled_amount,
paid_amount, principal_paid, interest_paid, penalty,
days_late, payment_method, status);

# STEP 12: VERIFY IMPORTED ROW COUNTS


SELECT COUNT(*) AS total_branches FROM branches;
SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(*) AS total_accounts FROM accounts;
SELECT COUNT(*) AS total_loans FROM loans;
SELECT COUNT(*) AS total_cards FROM cards;
SELECT COUNT(*) AS total_transactions FROM transactions;
SELECT COUNT(*) AS total_loan_payments FROM loan_payments;

#STEP 13:VIEW SAMPLE RECORDS

SELECT * FROM branches LIMIT 10;
SELECT * FROM customers LIMIT 10;
SELECT * FROM accounts LIMIT 10;
SELECT * FROM loans LIMIT 10;
SELECT * FROM cards LIMIT 10;
SELECT * FROM transactions LIMIT 10;
SELECT * FROM loan_payments LIMIT 10;

#STEP 14:VERIFY TABLE RELATIONSHIPS
# ACCOUNTS + CUSTOMERS + BRANCHES

SELECT
    a.account_id,
    c.customer_id,
    c.first_name,
    c.last_name,
    b.branch_name,
    a.account_type
FROM accounts a
JOIN customers c
    ON a.customer_id = c.customer_id
JOIN branches b
    ON a.branch_id = b.branch_id
LIMIT 20;

# LOANS+CUSTOMERS+BRANCHES

SELECT
    l.loan_id,
    c.customer_id,
    c.first_name,
    l.loan_type,
    b.branch_name
FROM loans l
JOIN customers c
    ON l.customer_id = c.customer_id
JOIN branches b
    ON l.branch_id = b.branch_id
LIMIT 20;

#LOAN PAYMENTS+LOANS

SELECT
    lp.payment_id,
    lp.loan_id,
    l.loan_type,
    lp.paid_amount
FROM loan_payments lp
JOIN loans l
    ON lp.loan_id = l.loan_id
LIMIT 20;

#CARDS+ACCOUNTS+CUSTOMERS

SELECT
    cd.card_id,
    cd.card_type,
    a.account_id,
    c.customer_id,
    c.first_name
FROM cards cd
JOIN accounts a
    ON cd.account_id = a.account_id
JOIN customers c
    ON a.customer_id = c.customer_id
LIMIT 20;

  #SPRINT 3:BASIC SQL ANALYSIS

#Q1.TOTAL NUMBER OF CUSTOMERS

SELECT COUNT(*) AS total_customers
FROM customers;

#Q2.TOTAL NUMBER OF ACCOUNTS

SELECT COUNT(*) AS total_accounts
FROM accounts;

#Q3.DIFFERENT ACCOUNT TYPES

SELECT DISTINCT account_type
FROM accounts;

#Q4.NUMBER OF ACTIVE CUSTOMERS

SELECT COUNT(*) AS active_customers
FROM customers
WHERE LOWER(is_active) = 'yes';


#Q5.DIFFERENT TRANSACTION TYPES

SELECT DISTINCT transaction_type
FROM transactions;

#Q6.TOTAL AMOUNT OF COMPLETED TRANSACTIONS

SELECT SUM(amount) AS total_completed_amount
FROM transactions
WHERE LOWER(status) = 'completed';

#Q7.DIFFERENT LOAN TYPES

SELECT DISTINCT loan_type
FROM loans;
#Q8.TOTAL NUMBER OF LOANS

SELECT COUNT(*) AS total_loans
FROM loans;

#Q9.DIFFERENT CARD TYPES

SELECT DISTINCT card_type
FROM cards;

#Q10.TOTAL OUTSTANDING LOAN BALANCE

SELECT SUM(outstanding_balance)
AS total_outstanding_loan_balance
FROM loans;

#SPRINT 4.1:CUSTOMER PROFILE AND SEGMENTATION
#Q1.CUSTOMER DISTRIBUTION BY SEGMENT

SELECT
    segment,
    COUNT(*) AS total_customers
FROM customers
GROUP BY segment
ORDER BY total_customers DESC;


#Q2.CUSTOMER DISTRIBUTION BY GENDER

SELECT
    gender,
    COUNT(*) AS total_customers
FROM customers
GROUP BY gender;


#Q3.CUSTOMER DISTRIBUTION BY CITY

SELECT
    city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

#Q4.CUSTOMER DISTRIBUTION BY STATE

SELECT
    state,
    COUNT(*) AS total_customers
FROM customers
GROUP BY state
ORDER BY total_customers DESC;

#Q5.AVERAGE INCOME BY SEGMENT

SELECT
    segment,
    ROUND(AVG(annual_income),2) AS average_income
FROM customers
GROUP BY segment;


# Q6.AVERAGE CREDIT SCORE BY SEGMENT

SELECT
    segment,
    ROUND(AVG(credit_score),2) AS average_credit_score
FROM customers
GROUP BY segment;


#Q7.KYC STATUS DISTRIBUTION

SELECT
    kyc_status,
    COUNT(*) AS total_customers
FROM customers
GROUP BY kyc_status;

#Q8.ACTIVE AND INACTIVE CUSTOMERS

SELECT
    is_active,
    COUNT(*) AS total_customers
FROM customers
GROUP BY is_active;

# Q9.TOP 10 CUSTOMERS BY ANNUAL INCOME

SELECT
    customer_id,
    first_name,
    last_name,
    annual_income
FROM customers
ORDER BY annual_income DESC
LIMIT 10;

#Q10.AVERAGE CUSTOMER AGE

SET @reference_date = (
    SELECT MAX(transaction_date)
    FROM transactions
);

SELECT
    ROUND(
        AVG(TIMESTAMPDIFF(YEAR, date_of_birth, @reference_date)),
        2
    ) AS average_customer_age
FROM customers;

#Q11.CUSTOMER TENURE IN YEARS

SELECT
    customer_id,
    first_name,
    last_name,
    TIMESTAMPDIFF(YEAR, customer_since, @reference_date)
        AS tenure_years
FROM customers
ORDER BY tenure_years DESC;

#Q12.CUSTOMERS HAVING MORE THAN ONE ACCOUNT

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(a.account_id) AS total_accounts
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING COUNT(a.account_id) > 1
ORDER BY total_accounts DESC;

#SPRINT 4.2:ACCOUNT USAGE AND BRANCH ACTIVITY

#Q1.NUMBER OF ACCOUNTS BY TYPE

SELECT
    account_type,
    COUNT(*) AS total_accounts
FROM accounts
GROUP BY account_type;


#Q2.TOTAL BALANCE BY ACCOUNT TYPE

SELECT
    account_type,
    SUM(current_balance) AS total_balance
FROM accounts
GROUP BY account_type
ORDER BY total_balance DESC;

#Q3.AVERAGE BALANCE BY ACCOUNT TYPE

SELECT
    account_type,
    ROUND(AVG(current_balance),2) AS average_balance
FROM accounts
GROUP BY account_type;

#Q4.ACCOUNT DISTRIBUTION BY BRANCH

SELECT
    b.branch_name,
    COUNT(a.account_id) AS total_accounts
FROM branches b
LEFT JOIN accounts a
    ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_accounts DESC;

#Q5.TOTAL ACCOUNT BALANCE BY BRANCH

SELECT
    b.branch_name,
    SUM(a.current_balance) AS total_balance
FROM branches b
JOIN accounts a
    ON b.branch_id = a.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_balance DESC;

#Q6.ACTIVE AND CLOSED ACCOUNTS

SELECT
    status,
    COUNT(*) AS total_accounts
FROM accounts
GROUP BY status;

#Q7.AVERAGE INTEREST RATE BY ACCOUNT TYPE

SELECT
    account_type,
    ROUND(AVG(interest_rate),2) AS average_interest_rate
FROM accounts
GROUP BY account_type;

#Q8.TOP 10 CUSTOMERS BY TOTAL ACCOUNT BALANCE

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(a.current_balance) AS total_balance
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name
ORDER BY total_balance DESC
LIMIT 10;
#Q9.AVERAGE NUMBER OF ACCOUNTS PER CUSTOMER

SELECT
    ROUND(
        COUNT(*) / NULLIF(COUNT(DISTINCT customer_id),0),
        2
    ) AS average_accounts_per_customer
FROM accounts;

#Q10.BRANCH-WISE ACCOUNT TYPE DISTRIBUTION

SELECT
    b.branch_name,
    a.account_type,
    COUNT(*) AS total_accounts
FROM accounts a
JOIN branches b
    ON a.branch_id = b.branch_id
GROUP BY b.branch_name, a.account_type
ORDER BY b.branch_name;

#Q11.CUSTOMERS WITH ACTIVE ACCOUNTS

SELECT
    COUNT(DISTINCT customer_id) AS customers_with_active_accounts
FROM accounts
WHERE LOWER(status) = 'active';

#Q12.CLOSED ACCOUNTS BY BRANCH

SELECT
    b.branch_name,
    COUNT(a.account_id) AS closed_accounts
FROM branches b
JOIN accounts a
    ON b.branch_id = a.branch_id
WHERE LOWER(a.status) = 'closed'
GROUP BY b.branch_name
ORDER BY closed_accounts DESC;

# PART 2
#TRANSACTION + LOAN + ADVANCED ANALYSIS


USE retail_banking_db;

#SPRINT 4.3:TRANSACTION PATTERN ANALYSIS
#Q1.NUMBER OF TRANSACTIONS BY TYPE

SELECT
    transaction_type,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY transaction_type
ORDER BY total_transactions DESC;

#Q2.TOTAL TRANSACTION AMOUNT BY TYPE

SELECT
    transaction_type,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY transaction_type
ORDER BY total_amount DESC;

#Q3.TRANSACTIONS BY CHANNEL

SELECT
    channel,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY channel
ORDER BY total_transactions DESC;

#Q4.TRANSACTION AMOUNT BY CHANNEL

SELECT
    channel,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY channel
ORDER BY total_amount DESC;

#Q5.AVERAGE TRANSACTION AMOUNT BY TYPE

SELECT
    transaction_type,
    ROUND(AVG(amount),2) AS average_amount
FROM transactions
GROUP BY transaction_type;

#Q6.TOP 10 HIGHEST TRANSACTIONS

SELECT *
FROM transactions
ORDER BY amount DESC
LIMIT 10;

#Q7.TOP 10 LOWEST TRANSACTIONS

SELECT *
FROM transactions
ORDER BY amount ASC
LIMIT 10;

#Q8.TRANSACTION STATUS DISTRIBUTION

SELECT
    status,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY status;

# Q9.MONTHLY TRANSACTION TREND

SELECT
    YEAR(transaction_date) AS transaction_year,
    MONTH(transaction_date) AS transaction_month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY
    YEAR(transaction_date),
    MONTH(transaction_date)
ORDER BY
    transaction_year,
    transaction_month;


#Q10.DAILY TRANSACTION VOLUME

SELECT
    transaction_date,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY transaction_date
ORDER BY transaction_date;

#Q11.MOST COMMON TRANSACTION DESCRIPTIONS

SELECT
    description,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY description
ORDER BY total_transactions DESC
LIMIT 10;

#Q12.TRANSACTION ACTIVITY BY ACCOUNT

SELECT
    account_id,
    COUNT(*) AS total_transactions,
    SUM(amount) AS total_amount
FROM transactions
GROUP BY account_id
ORDER BY total_transactions DESC
LIMIT 10;
# Q13.TRANSACTION ACTIVITY BY CUSTOMER SEGMENT

SELECT
    c.segment,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_amount
FROM transactions t
JOIN accounts a
    ON t.account_id = a.account_id
JOIN customers c
    ON a.customer_id = c.customer_id
GROUP BY c.segment
ORDER BY total_transactions DESC;

#Q14.AVERAGE TRANSACTION AMOUNT BY CHANNEL

SELECT
    channel,
    ROUND(AVG(amount),2) AS average_amount
FROM transactions
GROUP BY channel;

#Q15.LATEST TRANSACTION DATE

SELECT
    MAX(transaction_date) AS latest_transaction_date
FROM transactions;

#Q16.COMPLETED TRANSACTION AMOUNT BY MONTH

SELECT
    DATE_FORMAT(transaction_date,'%Y-%m') AS transaction_month,
    COUNT(*) AS total_transactions,
    SUM(amount) AS completed_amount
FROM transactions
WHERE LOWER(status) = 'completed'
GROUP BY DATE_FORMAT(transaction_date,'%Y-%m')
ORDER BY transaction_month;

#Q17.TRANSACTIONS BY CUSTOMER CITY

SELECT
    c.city,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_amount
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY c.city
ORDER BY total_transactions DESC;

#Q18.TRANSACTION STATUS BY CHANNEL

SELECT
    channel,
    status,
    COUNT(*) AS total_transactions
FROM transactions
GROUP BY channel, status
ORDER BY channel, total_transactions DESC;

#SPRINT 4.4:LOAN PERFORMANCE AND REPAYMENT BEHAVIOUR
#Q1.NUMBER OF LOANS BY TYPE

SELECT
    loan_type,
    COUNT(*) AS total_loans
FROM loans
GROUP BY loan_type;

#Q2.TOTAL PRINCIPAL AMOUNT BY LOAN TYPE

SELECT
    loan_type,
    SUM(principal_amount) AS total_principal
FROM loans
GROUP BY loan_type;

#Q3.OUTSTANDING BALANCE BY LOAN TYPE

SELECT
    loan_type,
    SUM(outstanding_balance) AS total_outstanding
FROM loans
GROUP BY loan_type;

#Q4.LOAN STATUS DISTRIBUTION

SELECT
    loan_status,
    COUNT(*) AS total_loans
FROM loans
GROUP BY loan_status;


#Q5.LOANS BY PURPOSE

SELECT
    purpose,
    COUNT(*) AS total_loans,
    SUM(principal_amount) AS total_amount
FROM loans
GROUP BY purpose
ORDER BY total_loans DESC;

#Q6.AVERAGE INTEREST RATE BY LOAN TYPE

SELECT
    loan_type,
    ROUND(AVG(interest_rate),2) AS average_interest_rate
FROM loans
GROUP BY loan_type;

#Q7.TOP 10 LOANS BY OUTSTANDING BALANCE

SELECT
    loan_id,
    customer_id,
    loan_type,
    principal_amount,
    outstanding_balance
FROM loans
ORDER BY outstanding_balance DESC
LIMIT 10;

# Q8.NUMBER OF LATE PAYMENTS

SELECT
    COUNT(*) AS late_payments
FROM loan_payments
WHERE days_late > 0;

# Q9. TOTAL PENALTIES

SELECT
    SUM(penalty) AS total_penalties
FROM loan_payments;

#Q10.AVERAGE DAYS LATE BY PAYMENT METHOD

SELECT
    payment_method,
    ROUND(AVG(days_late),2) AS average_days_late
FROM loan_payments
GROUP BY payment_method;

#Q11.PAYMENT STATUS DISTRIBUTION

SELECT
    status,
    COUNT(*) AS total_payments
FROM loan_payments
GROUP BY status;

#Q12.SCHEDULED AMOUNT VS PAID AMOUNT

SELECT
    SUM(scheduled_amount) AS total_scheduled,
    SUM(paid_amount) AS total_paid,
    SUM(scheduled_amount) - SUM(paid_amount)
        AS payment_difference
FROM loan_payments;

# Q13.REPAYMENT BEHAVIOUR BY LOAN TYPE

SELECT
    l.loan_type,
    COUNT(lp.payment_id) AS total_payments,
    SUM(lp.paid_amount) AS total_paid,
    SUM(lp.penalty) AS total_penalties,
    ROUND(AVG(lp.days_late),2) AS average_days_late
FROM loans l
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
GROUP BY l.loan_type;

# Q14.LOAN PERFORMANCE BY BRANCH

SELECT
    b.branch_name,
    COUNT(l.loan_id) AS total_loans,
    SUM(l.principal_amount) AS total_principal,
    SUM(l.outstanding_balance) AS total_outstanding
FROM branches b
JOIN loans l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_outstanding DESC;

#Q15.CUSTOMERS WITH LATE LOAN PAYMENTS

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    l.loan_id,
    l.loan_type,
    COUNT(lp.payment_id) AS late_payment_count,
    SUM(lp.penalty) AS total_penalty
FROM customers c
JOIN loans l
    ON c.customer_id = l.customer_id
JOIN loan_payments lp
    ON l.loan_id = lp.loan_id
WHERE lp.days_late > 0
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    l.loan_id,
    l.loan_type
ORDER BY late_payment_count DESC;

#SPRINT 5:ADVANCED BUSINESS ANALYSIS

# Q1.TOP 10 CUSTOMERS BY TOTAL TRANSACTION VALUE

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(t.amount) AS total_transaction_value
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
JOIN transactions t
    ON a.account_id = t.account_id
WHERE LOWER(t.status) = 'completed'
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_transaction_value DESC
LIMIT 10;

#Q2.CUSTOMERS WITH NO TRANSACTIONS

SELECT
    c.customer_id,
    c.first_name,
    c.last_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM accounts a
    JOIN transactions t
        ON a.account_id = t.account_id
    WHERE a.customer_id = c.customer_id
);

#Q3.FAILED TRANSACTIONS BY MONTH

SELECT
    DATE_FORMAT(transaction_date,'%Y-%m') AS transaction_month,
    COUNT(*) AS failed_transactions,
    SUM(amount) AS failed_transaction_amount
FROM transactions
WHERE LOWER(status) = 'failed'
GROUP BY DATE_FORMAT(transaction_date,'%Y-%m')
ORDER BY transaction_month;

#Q4.TRANSACTION SUCCESS RATE

SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN LOWER(status) = 'completed' THEN 1
                ELSE 0
            END
        ) / NULLIF(COUNT(*),0),
        2
    ) AS transaction_success_rate
FROM transactions;

#Q5.CUSTOMER ACCOUNT AND LOAN SUMMARY

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT a.account_id) AS total_accounts,
    COUNT(DISTINCT l.loan_id) AS total_loans,
    COALESCE(SUM(DISTINCT l.outstanding_balance),0)
        AS total_outstanding_loan_balance
FROM customers c
LEFT JOIN accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name;


#Q6.BRANCH-WISE CUSTOMER AND LOAN ANALYSIS

SELECT
    b.branch_name,
    COUNT(DISTINCT a.customer_id) AS total_customers,
    COUNT(DISTINCT l.loan_id) AS total_loans,
    SUM(l.principal_amount) AS total_loan_amount
FROM branches b
LEFT JOIN accounts a
    ON b.branch_id = a.branch_id
LEFT JOIN loans l
    ON b.branch_id = l.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY total_loan_amount DESC;

# Q7.CUSTOMERS WITH HIGH CREDIT SCORES

SELECT
    customer_id,
    first_name,
    last_name,
    credit_score,
    annual_income,
    segment
FROM customers
WHERE credit_score >= 750
ORDER BY credit_score DESC;

#Q8.CUSTOMERS WITH INCOMPLETE KYC

SELECT
    customer_id,
    first_name,
    last_name,
    kyc_status
FROM customers
WHERE LOWER(kyc_status) <> 'verified'
   OR kyc_status IS NULL;

#Q9.CARD UTILIZATION RATE

SELECT
    card_id,
    card_type,
    credit_limit,
    outstanding_balance,
    ROUND(
        outstanding_balance * 100.0 /
        NULLIF(credit_limit,0),
        2
    ) AS utilization_percentage
FROM cards
ORDER BY utilization_percentage DESC;

# Q10.AVERAGE CARD UTILIZATION BY CARD TYPE

SELECT
    card_type,
    ROUND(
        AVG(
            outstanding_balance * 100.0 /
            NULLIF(credit_limit,0)
        ),
        2
    ) AS average_utilization_percentage
FROM cards
GROUP BY card_type;


#Q11.LOAN REPAYMENT RATE

SELECT
    ROUND(
        SUM(paid_amount) * 100.0 /
        NULLIF(SUM(scheduled_amount),0),
        2
    ) AS repayment_percentage
FROM loan_payments;


#Q12.TOP 10 CUSTOMERS BY OUTSTANDING LOAN BALANCE

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(l.outstanding_balance) AS total_outstanding
FROM customers c
JOIN loans l
    ON c.customer_id = l.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_outstanding DESC
LIMIT 10;

#SPRINT 6:WINDOW FUNCTIONS
#Q1. RANK CUSTOMERS BY ANNUAL INCOME

SELECT
    customer_id,
    first_name,
    last_name,
    annual_income,
    RANK() OVER (
        ORDER BY annual_income DESC
    ) AS income_rank
FROM customers;

#Q2. RANK BRANCHES BY TOTAL ACCOUNT BALANCE

SELECT
    branch_name,
    total_balance,
    RANK() OVER (
        ORDER BY total_balance DESC
    ) AS branch_rank
FROM (
    SELECT
        b.branch_name,
        SUM(a.current_balance) AS total_balance
    FROM branches b
    JOIN accounts a
        ON b.branch_id = a.branch_id
    GROUP BY b.branch_id, b.branch_name
) AS branch_summary;

# Q3.RUNNING TOTAL OF MONTHLY TRANSACTIONS

SELECT
    transaction_month,
    monthly_amount,
    SUM(monthly_amount) OVER (
        ORDER BY transaction_month
    ) AS running_total
FROM (
    SELECT
        DATE_FORMAT(transaction_date,'%Y-%m')
            AS transaction_month,
        SUM(amount) AS monthly_amount
    FROM transactions
    WHERE LOWER(status) = 'completed'
    GROUP BY DATE_FORMAT(transaction_date,'%Y-%m')
) AS monthly_summary
ORDER BY transaction_month;

# Q4.RANK LOANS BY OUTSTANDING BALANCE

SELECT
    loan_id,
    customer_id,
    loan_type,
    outstanding_balance,
    DENSE_RANK() OVER (
        ORDER BY outstanding_balance DESC
    ) AS loan_rank
FROM loans;

#Q5.CUSTOMER TRANSACTION RANK WITHIN EACH SEGMENT

SELECT
    segment,
    customer_id,
    total_transaction_amount,
    RANK() OVER (
        PARTITION BY segment
        ORDER BY total_transaction_amount DESC
    ) AS segment_rank
FROM (
    SELECT
        c.segment,
        c.customer_id,
        SUM(t.amount) AS total_transaction_amount
    FROM customers c
    JOIN accounts a
        ON c.customer_id = a.customer_id
    JOIN transactions t
        ON a.account_id = t.account_id
    WHERE LOWER(t.status) = 'completed'
    GROUP BY c.segment, c.customer_id
) AS customer_summary;

#SPRINT 7:FINAL KPI SUMMARY

SELECT
    (SELECT COUNT(*) FROM customers)
        AS total_customers,

    (SELECT COUNT(*) FROM accounts)
        AS total_accounts,

    (SELECT COUNT(*) FROM transactions)
        AS total_transactions,

    (SELECT COUNT(*) FROM loans)
        AS total_loans,

    (SELECT COUNT(*) FROM branches)
        AS total_branches,

    (SELECT COALESCE(SUM(amount),0)
     FROM transactions
     WHERE LOWER(status) = 'completed')
        AS completed_transaction_amount,

    (SELECT COALESCE(SUM(outstanding_balance),0)
     FROM loans)
        AS total_outstanding_loan_balance,

    (SELECT COUNT(*)
     FROM transactions
     WHERE LOWER(status) = 'failed')
        AS failed_transactions,

    (SELECT COUNT(*)
     FROM loan_payments
     WHERE days_late > 0)
        AS late_loan_payments;



