CREATE SEQUENCE customer_id_seq
    START WITH 1000001
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;
    
CREATE TABLE customer(
    customer_id NUMBER(19)DEFAULT customer_id_seq.NEXTVAL PRIMARY KEY ,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) DEFAULT 'help@gmail.com' NOT NULL,
    phone_number NUMBER(10) DEFAULT '9999988888' NOT NULL,
    created_by VARCHAR2(50) DEFAULT 'system' NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

SELECT * FROM CUSTOMER;

CREATE SEQUENCE account_id_seq
    START WITH 1000001
    INCREMENT BY 1
    NOCACHE NOCYCLE;
    
CREATE TABLE account (
    account_id NUMBER(19) PRIMARY KEY,
    customer_id NUMBER(19) NOT NULL,
    account_number NUMBER(19) NOT NULL UNIQUE,
    account_type VARCHAR2(15) NOT NULL,
    balance NUMBER(15,2) DEFAULT 0.00 NOT NULL,
    created_by VARCHAR2(50) DEFAULT 'system' NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT fk_account_to_customer FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE SEQUENCE savings_account_id_seq 
    START WITH 1100001
    INCREMENT BY 1
    NOCACHE NOCYCLE;
    
CREATE TABLE savings_account(
    savings_account_id NUMBER(19) PRIMARY KEY,
    account_id NUMBER(19) NOT NULL,
    interest_rate NUMBER(5,2) DEFAULT 4.00 NOT NULL,
    minimum_balance NUMBER(15,2) DEFAULT 1000.00 NOT NULL,
    CONSTRAINT fk_savings_to_acconunt FOREIGN KEY(account_id) REFERENCES account(account_id)
    ON DELETE CASCADE
);

CREATE SEQUENCE business_account_id_seq 
    START WITH 1200001
    INCREMENT BY 1
    NOCACHE NOCYCLE;
    
CREATE TABLE business_account (
    business_account_id NUMBER(19) PRIMARY KEY,
    account_id NUMBER(19) NOT NULL,
    tax_id VARCHAR2(50) NOT NULL,
    overdraft_limit NUMBER(15,2) DEFAULT 50000.00 NOT NULL,
    CONSTRAINT fk_business_to_account FOREIGN KEY (account_id) REFERENCES account(account_id)
    ON DELETE CASCADE
);

CREATE SEQUENCE saving_account_num_seq 
    START WITH 1100000001
    INCREMENT BY 1
    NOCACHE NOCYCLE;
    
CREATE SEQUENCE business_account_num_seq 
    START WITH 1200000001
    INCREMENT BY 1
    NOCACHE NOCYCLE;
--DROP SEQUENCE CUSTOMER_ID_SEQ;
--DROP SEQUENCE ACCOUNT_ID_SEQ;
--DROP TABLE CUSTOMERS;
--DROP TABLE ACCOUNTS;


/*Testing Scripts for above tables */
--INSERT INTO customer(customer_id, first_name, last_name)
--VALUES(customer_id_seq.nextval, 'SMITA', 'MISHRA');
--
--INSERT INTO account(account_id, customer_id, account_number, account_type, balance)
--VALUES(account_id_seq.nextval, customer_id_seq.currval, savings_account_id_seq.nextval,'SAVINGS',5000);
--
--INSERT INTO savings_account(savings_account_id, account_id, interest_rate, minimum_balance)
--VALUES (savings_account_id_seq.nextval, account_id_seq.currval, 4.50, 1000.00);
--
--
--SELECT * FROM customer;
--
--SELECT * FROM account;
--
--SELECT * FROM savings_account;
--
--SELECT
--    c.customer_id,
--    c.first_name ||' '|| c.last_name as customer_name,
--    a.account_number,
--    a.account_type,
--    a.balance,
--    s.interest_rate,
--    s.minimum_balance
--FROM
--customer c, account a, savings_account s
--where c.customer_id = a.customer_id
--and a.account_id = s.account_id;
--
--delete from account where account_number = 1100001;
--
--select * from savings_account;

/* End script */


CREATE SEQUENCE outbox_msg_id_seq
    START WITH 1000001
    INCREMENT BY 1
    NOCACHE NOCYCLE;

CREATE TABLE outbox_messages(
    outbox_msg_id NUMBER(19) PRIMARY KEY,
    topic VARCHAR2(100) NOT NULL,
    payload VARCHAR2(4000) NOT NULL,
    status VARCHAR2(10) DEFAULT 'PENDING' NOT NULL, --PENDING, PROCESSED, FAILED
    created_by VARCHAR2(50) DEFAULT 'system' NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

select * from savings_account;

select * from outbox_messages;

--ALTER TABLE outbox_messages MODIFY (payload CLOB); --getting error hence dropping it.

--DROP TABLE outbox_messages;

CREATE TABLE outbox_messages (
    outbox_msg_id NUMBER(19) PRIMARY KEY,
    topic VARCHAR2(100) NOT NULL,
    payload CLOB NOT NULL,
    status VARCHAR2(10) DEFAULT 'PENDING' NOT NULL,
    created_by VARCHAR2(50) DEFAULT 'system' NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- Re-create the polling index
CREATE INDEX idx_outbox_status_id ON outbox_messages(status, outbox_msg_id);

--INSERT INTO customer(customer_id, first_name, last_name)
--VALUES(customer_id_seq.nextval, 'SHAKSHI', 'PATEL');
--
--INSERT INTO customer(customer_id, first_name, last_name)
--VALUES(customer_id_seq.nextval, 'VINIT', 'MODI');
--
--INSERT INTO customer(customer_id, first_name, last_name)
--VALUES(customer_id_seq.nextval, 'NAMRATA', 'SONI');
--
--INSERT INTO customer(customer_id, first_name, last_name)
--VALUES(customer_id_seq.nextval, 'KIRIT', 'JANI');
--
--INSERT INTO customer(customer_id, first_name, last_name)
--VALUES(customer_id_seq.nextval, 'JAYSHREE', 'RAWAT');
--
--INSERT INTO customer(customer_id, first_name, last_name)
--VALUES(customer_id_seq.nextval, 'DINESH', 'MENON');

--1000001	SMITA	MISHRA
--1000002	SHAKSHI	PATEL
--1000003	VINIT	MODI
--1000004	NAMRATA	SONI
--1000005	KIRIT	JANI
--1000006	JAYSHREE	RAWAT
--1000007	DINESH	MENON

select * from account order by created_at desc;

select * from business_account;


