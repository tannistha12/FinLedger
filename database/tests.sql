-- insert test records
INSERT INTO users (name)
VALUES ('Rahul');

INSERT INTO accounts (user_id, bank, balance)
VALUES
    (1, 'HDFC', 10000.00),
    (1, 'Kotak', 5000.00);

SELECT * FROM accounts;

-- test 1 check constraint violation
INSERT INTO accounts (user_id, bank, balance)
VALUES (1, 'ICICI', -5000);

-- test 2 foreign key violation
INSERT INTO accounts (user_id, bank, balance)
VALUES (999, 'SBI', 5000);

-- test 3 check constraint violation
INSERT INTO transactions(sender_id, receiver_id, amount)
VALUES (1, 1, 2000);