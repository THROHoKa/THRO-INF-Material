/*

drop table accounts;
drop table data;

create table accounts(
account_no int primary key,
value int
);
insert into accounts (account_no,value) values (1,100);

create table data(
	i int
);
insert into data (i) values 
(1),(2),(3),(4),(5),(6),(7),(8),(9),(0),(9),(6),(4),(5),(6),(4),(4),(4),(4),(4),(4),
(1),(2),(3),(4),(5),(6),(7),(8),(9),(0),(9),(6),(4),(5),(6),(4),(4),(4),(4),(4),(4),
(1),(2),(3),(4),(5),(6),(7),(8),(9),(0),(9),(6),(4),(5),(6),(4),(4),(4),(4),(4),(4),
(1),(2),(3),(4),(5),(6),(7),(8),(9),(0),(9),(6),(4),(5),(6),(4),(4),(4),(4),(4),(4),
(1),(2),(3),(4),(5),(6),(7),(8),(9),(0),(9),(6),(4),(5),(6),(4),(4),(4),(4),(4),(4);

select * from accounts;

*/

SET TRANSACTION ISOLATION LEVEL 
--READ UNCOMMITTED	-- Blocked data can be read, no read locks set by this transaction (all problems)
--READ COMMITTED	-- Blocked data cannot be read, no read locks set by this transaction (no dirty read)
--REPEATABLE READ	-- Blocked data cannot be read, read locks set by this transaction (no dirty read, no nonrepeatable read, no lost update) 
--SERIALIZABLE		-- Blocked data cannot be read, read locks set by this transaction, no new keys can be inserted into blocked tables (no problems)
;   

BEGIN TRANSACTION;

declare @account_balance int;
set @account_balance=(select value from accounts where account_no=1);

---------- We are wasting some time ----------
select * from data d1, data d2, data d3;
----------------------------------------------

-- When we win the lottery in between, its our bad. 
-- Lost Update Problem
-- update accounts set value=value+100000 where account_no=1;

set @account_balance=@account_balance+200;
update accounts set value=@account_balance where account_no=1;

select * from accounts;

commit transaction;

select * from accounts;








