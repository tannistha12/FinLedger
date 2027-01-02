-- users table
CREATE TABLE users (
	user_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	name VARCHAR(100) NOT NULL 
);

SELECT * FROM users;


-- accounts table
CREATE TABLE accounts(
	acct_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	user_id BIGINT NOT NULL REFERENCES users(user_id),
	bank VARCHAR(50) NOT NULL,
	balance DECIMAL(15,2) NOT NULL CHECK(balance>=0)
);

SELECT * FROM accounts;


-- transactions table
CREATE TABLE transactions(
	trans_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
	sender_id BIGINT NOT NULL REFERENCES accounts(acct_id),
	receiver_id BIGINT NOT NULL REFERENCES accounts(acct_id),
	amount DECIMAL(15,2) NOT NULL CHECK(amount>0),
	status VARCHAR(20) NOT NULL DEFAULT 'PENDING'
		CHECK (status IN ('PENDING','SUCCESS','FAILED')),
	created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
	CHECK (sender_id <> receiver_id)
);

SELECT * FROM transactions;

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'