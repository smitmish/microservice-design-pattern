-- Switch to the Pluggable Database where app schemas 
alter session set container = FREEPDB1;

-- Check if your user already exists inside FREEPDB1
select username,account_status from dba_users where username like '%APP%'; 

select * from dba_users;
--ACCOUNT_USER	OPEN

--Grant privilleges to account_user
GRANT DBA TO ACCOUNT_USER;
ALTER USER ACCOUNT_USER QUOTA UNLIMITED ON USERS;