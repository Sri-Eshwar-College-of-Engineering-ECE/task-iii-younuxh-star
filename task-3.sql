CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transactions (
    transaction_id SERIAL PRIMARY KEY,
    account_id INT REFERENCES accounts(account_id),
    amount NUMERIC(10,2),
    transaction_type VARCHAR(20),
    transaction_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    balance NUMERIC(10,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO users (name,email)
VALUES
('Arun','arun@gmail.com'),
('Priya','priya@gmail.com'),
('Rahul','rahul@gmail.com');

INSERT INTO accounts (user_id,balance)
VALUES
(1,10000),
(2,8000),
(3,5000);
SELECT * FROM users;
SELECT * FROM accounts;

BEGIN;

UPDATE accounts
SET balance = balance - 500
WHERE account_id = 1;

UPDATE accounts
SET balance = balance + 500
WHERE account_id = 2;

INSERT INTO transactions(account_id,amount,transaction_type)
VALUES
(1,500,'DEBIT'),
(2,500,'CREDIT');

COMMIT;

CREATE INDEX idx_transaction_account
ON transactions(account_id);


EXPLAIN ANALYZE
SELECT * FROM transactions
WHERE account_id = 1;

SELECT u.name,
       a.account_id,
       t.amount,
       t.transaction_type
FROM users u
JOIN accounts a ON u.user_id = a.user_id
JOIN transactions t ON a.account_id = t.account_id;