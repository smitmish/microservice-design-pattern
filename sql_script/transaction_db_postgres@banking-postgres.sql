
--password
-- 1. Create Sequence for Transaction IDs
CREATE SEQUENCE transaction_id_seq START WITH 1000001 INCREMENT BY 1 NO CYCLE;

-- 2. Create Transaction Audit Table
CREATE TABLE transaction (
    transaction_id BIGINT PRIMARY KEY DEFAULT nextval('transaction_id_seq'),
    account_number BIGINT NOT NULL,
    transaction_type VARCHAR(20) NOT NULL,
    amount NUMERIC(15, 2) NOT NULL,
    reference_note VARCHAR(255),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

/* Testing script*/

insert into transaction (transaction_id, account_number, transaction_type, amount, reference_note)
values(nextval('transaction_id_seq'), 1100001, 'DEBIT', 125.00, 'rent paid');

select * from transaction;

--drop table transaction;

CREATE TABLE IF NOT EXISTS transaction (
    transaction_id BIGINT PRIMARY KEY DEFAULT nextval('transaction_id_seq'),
    transaction_uuid VARCHAR(100) UNIQUE NOT NULL,  -- Idempotency UUID from Kafka event
    source_account_id BIGINT,                          -- Nullable for CREDIT / Deposit
    target_account_id BIGINT,                          -- Nullable for DEBIT / Withdrawal
    transaction_type VARCHAR(20) NOT NULL,          -- DEBIT / CREDIT / TRANSFER
    amount NUMERIC(15, 2) NOT NULL,
    source_balance_before NUMERIC(15, 2),            -- Audit / Snapshot Feature
    source_balance_after NUMERIC(15, 2),             -- Audit / Snapshot Feature
    target_balance_before NUMERIC(15, 2),            -- Audit / Snapshot Feature
    target_balance_after NUMERIC(15, 2),             -- Audit / Snapshot Feature
    location VARCHAR(100),                           -- Location / Fraud Feature
    device_id VARCHAR(100),                          -- Device / Fraud Feature
    reference_note VARCHAR(255),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- 3. Indexes for Faster Statement Queries
CREATE INDEX IF NOT EXISTS idx_transaction_from_account ON transaction(source_account_id);
CREATE INDEX IF NOT EXISTS idx_transaction_to_account ON transaction(target_account_id);

insert into transaction (transaction_id, transaction_uuid, account_number, transaction_type, amount,
source_balance_before, source_balance_after, location, device_id,reference_note)
values(nextval('transaction_id_seq'),'UUID001', 1100001, 'DEBIT', 125.00, 1125.00, 1200.00,
'AHMEDABAD_IN','DEVC123','rent paid');

select * from transaction;

ALTER TABLE transactions ADD COLUMN IF NOT EXISTS status VARCHAR(50);

ALTER TABLE transactions ALTER COLUMN status SET DEFAULT 'PENDING';

select * from transaction;
select * from transactions;

ALTER TABLE transaction ADD COLUMN IF NOT EXISTS status VARCHAR(50);

ALTER TABLE transaction ALTER COLUMN status SET DEFAULT 'PENDING';

select * from transaction;

update transaction set status='COMPLETED';
