use BikeStore;


drop function dbo.getAge;
create function getAge(@product_id int) 
returns int
begin
	declare @age int;

	select	@age=YEAR(CURRENT_TIMESTAMP)-model_year
	from	products
	where	product_id=@product_id;
	
	return @age;
end;

select *, dbo.getAge(product_id) from products
select * from products

declare @number_of_products int;
declare @avg_price decimal(8,2);
select @number_of_products=COUNT(*), @avg_price=avg(list_price) from products;
print @number_of_products;
print @avg_price;

set @avg_price = (select AVG(list_price) from products);
print 'Average price is '+ cast(@avg_price as varchar);

select * from customers;
declare @some_customer_id int;
select @some_customer_id=customer_id from customers;
print @some_customer_id;

declare @price_category char;
declare @price int = 10;
set @price_category = case when @price<10 then 'A' when @price<100 then 'B' when @price<1000 then 'C' end;

if @price<10 
set @price_category='A';
else if @price<100 
set @price_category='B';
else 
set @price_category='C';
;


create function not_allowed(@product_id int) 
returns int
begin
	update products set list_price=100 where product_id=@product_id;
	return 1;
end;

create function get_random_customer() 
returns int
begin
	declare @rand_id int = rand()*(select COUNT(*) from customers);
	return @rand_id;
end;

drop function dbo.price_category;
create function price_category(@product_id int)
returns char
begin
	declare @price_category char;
	declare @list_price decimal(8,2) = (select list_price from products where product_id=@product_id);
	
if @list_price <100 
		set @price_category='A';
	else if @list_price<1000 
		set @price_category='B';
	else 
		set @price_category='C';
	return @price_category;
end;

select product_name, list_price, dbo.price_category(product_id) from products --where dbo.price_category(product_id)='A' 
order by list_price asc;

drop procedure increasePricesByCategory;
create procedure increasePricesByCategory
@price_category char,
@percent int,
@number_of_prices_increased int out
as begin
update products set list_price=list_price+(list_price*@percent) where dbo.price_category(product_id)=@price_category;
end;

declare @number_of_prices int;
execute dbo.increasePricesByCategory 'A', -10, @number_of_prices out;
print @number_of_prices;


-- ABC Analysis

-- first we need the 80%, 15% and the 5% thresholds
with ABC_marks(A,B,C) as(
		select	sum(quantity*list_price*(1-discount))*0.8, 
				sum(quantity*list_price*(1-discount))*0.95,
				sum(quantity*list_price*(1-discount))
		from order_items
	),
-- then we need to kow how much turnover a singel customer made
customer_turnover(id, turnover) as(
		select	customers.customer_id,
				isnull(sum(quantity*list_price*(1-discount)),0)  
		from	customers 
				left join orders on (customers.customer_id=orders.customer_id)
				left join order_items on (orders.order_id=order_items.order_id)
		group by customers.customer_id
	),

ABC_analysis(id,turnover,accumulated_turnover,class) as (
	select	t.id,
			t.turnover,
			(Select sum(v.turnover) from customer_turnover as v where v.turnover>=t.turnover),
			case 
				when (Select sum(v.turnover) from customer_turnover as v where v.turnover>=t.turnover)<=(select A from ABC_marks) then 'A' -- Is this sum smaller than 80% of the turnover, its an A customer
				when (Select sum(v.turnover) from customer_turnover as v where v.turnover>=t.turnover)<=(select B from ABC_marks) then 'B' -- smaller than 95% its a B
				when (Select sum(v.turnover) from customer_turnover as v where v.turnover>=t.turnover)<=(select C from ABC_marks) then 'C' -- Otherwiese a C customer
			end
	from customer_turnover as t
)
select * from ABC_analysis, ABC_marks order by turnover desc;

-- ABC Analysis using functions

drop function dbo.getCustomerSales;
create function getCustomerSales(@customer_id int)
returns decimal (10,2)
begin
declare @value decimal(10,2)=0;

select	@value=isnull(sum(quantity*list_price*(1-discount)),0)  
		from	customers 
				left join orders on (customers.customer_id=orders.customer_id)
				left join order_items on (orders.order_id=order_items.order_id)
		where customers.customer_id=@customer_id
		group by customers.customer_id;

return @value;
end;

select customer_id, dbo.getCustomerSales(customer_id) from customers order by dbo.getCustomerSales(customer_id) asc;

drop function dbo.getABCLevel;
create function getABCLevel(@level char)
returns decimal(10,2)
begin 
declare @value decimal(10,2);
declare @abcpercentage decimal(3,2)=1.00;

if @level='A' set @abcpercentage=0.80;
if @level='B' set @abcpercentage=0.95;

select	@value=sum(quantity*list_price*(1-discount))*@abcpercentage
from order_items

return @value;
end;

select dbo.getABCLevel('A'),dbo.getABCLevel('B'),dbo.getABCLevel('C');

drop function dbo.getCumulativeSales;
create function getCumulativeSales(@customer_id int)
returns decimal(10,2)
begin
declare @value decimal(10,2)=0;

Select @value=sum(dbo.getCustomerSales(customer_id)) 
from customers 
where dbo.getCustomerSales(customer_id)>=dbo.getCustomerSales(@customer_id);

return @value;
end;

select customer_id, dbo.getCustomerSales(customer_id), dbo.getCumulativeSales(customer_id) from customers order by dbo.getCumulativeSales(customer_id) desc;

drop function dbo.getCustomerClassification;
create function getCustomerClassification(@customer_id int)
returns char
begin
declare @class char = 'C';

select	@class=case 
				when dbo.getCumulativeSales(@customer_id)<=dbo.getABCLevel('A') then 'A'
				when dbo.getCumulativeSales(@customer_id)<=dbo.getABCLevel('B') then 'B'
				when dbo.getCumulativeSales(@customer_id)<=dbo.getABCLevel('C') then 'C'
			   end
	from customers
	where customer_id=@customer_id;

return @class;
end;

select customer_id, dbo.getCustomerClassification(customer_id) from customers

-- Cursor
declare product_cursor cursor for select product_name, list_price from products order by list_price asc;
open product_cursor;
declare @a_product_name varchar(255)='';
declare @a_list_price decimal(10,2)=0.0;
fetch next from product_cursor INTO @a_product_name, @a_list_price;
while @@FETCH_STATUS = 0 
begin
print @a_product_name+' costs '+cast(@a_list_price as varchar);
fetch next from product_cursor INTO @a_product_name, @a_list_price;
end;
deallocate product_cursor;

-- trigger
drop trigger dbo.DeliveryInFuture;
create trigger DeliveryInFuture on orders
instead of insert as
begin
	if not exists (select * from inserted where required_date<order_date) 
	insert into orders (customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id ) select customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id  from inserted;
end;

INSERT INTO orders(customer_id, order_status, order_date, required_date, shipped_date, store_id,staff_id) VALUES(97,4,'20170501','20160503','20170502',1,3);

select * from orders where customer_id=97


-- trigger
drop trigger dbo.DeliveryInFuture;
create trigger DeliveryInFuture on orders
instead of insert as
begin
	if not exists (select * from inserted where required_date<order_date) 
	insert into orders (customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id ) select customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id  from inserted;
	else
	begin
		insert into orders (customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id ) select customer_id, order_status, order_date, order_date, shipped_date, store_id, staff_id  from inserted where  required_date<order_date;
		insert into orders (customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id ) select customer_id, order_status, order_date, required_date, shipped_date, store_id, staff_id  from inserted where  required_date>=order_date;
	end;
end;

INSERT INTO orders(customer_id, order_status, order_date, required_date, shipped_date, store_id,staff_id) VALUES(97,4,'20170501','20160503','20170502',1,3);

select * from orders where customer_id=97


drop trigger dbo.no_negaive_prices
create trigger no_negaive_prices on products
after insert as
begin
if exists (select * from inserted where list_price<0) rollback;
end;

delete from products where list_price=0.25;
insert into products (product_name,brand_id,category_id,model_year,list_price) values ('Bottle Deposit', 1,1,2021,-0.25);

create table old_products(
	product_name VARCHAR (255) NOT NULL,
	brand_name VARCHAR (255) NOT NULL,
	category_name VARCHAR (255) NOT NULL,
	model_year SMALLINT NOT NULL,
	list_price DECIMAL (10, 2) NOT NULL
) 

drop trigger dbo.backup_products;
create trigger backup_products on products 
after delete as
begin
	insert into old_products (product_name, brand_name, category_name, model_year, list_price) 
		select p.product_name, b.brand_name, c.category_name, p.model_year, p.list_price 
		from   deleted as p
			   join brands as b on (p.brand_id=b.brand_id)
			   join categories as c on (p.category_id=c.category_id)
end;

insert into products (product_name,brand_id,category_id,model_year,list_price) values ('Old Product', 1,1,2021,199.00);
delete from products where product_name='Old Product';
select * from old_products;

