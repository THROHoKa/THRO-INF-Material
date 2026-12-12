use BikeStore;

select	COUNT(*) as 'Number of customers' 
from	customers;

select	COUNT(state) 
from	customers 
where	state is not null;

select	product_name
from	products 
where	list_price > (select AVG(list_price) from products);

select	COUNT(*) 
from	customers 
where	phone is not null;

select	COUNT(phone) 
from	customers;

select  product_name 
from    products 
where   list_price > (
		select AVG(list_price) 
		from products);

select  product_name, list_price-avg_price.price 
from    products, (
select	AVG(list_price) as price 
from	products) as avg_price;


select		brand_id, 
			count(product_name) as count
from		products 
group by	brand_id



select		first_name, 
			last_name,
			COUNT(*) as orders 
from		customers, 
			orders 
where		orders.customer_id=customers.customer_id 
group by	first_name, last_name
having		COUNT(*)>1



select		customers.first_name, 
			customers.last_name, 
			orders.order_date,
			SUM(order_items.list_price*order_items.quantity) 
from		orders 
			join customers on (orders.customer_id=customers.customer_id) 
			join order_items on (order_items.order_id=orders.order_id) 
where		datediff(day,cast('2017-01-01' as date),orders.order_date) between 0 and 365
group by	customers.first_name, customers.last_name,orders.order_date

select		order_sums.first_name, 
			order_sums.last_name, 
			AVG(order_sums.value)
from		(select		customers.first_name, 
			customers.last_name, 
			orders.order_date,
			SUM(order_items.list_price*order_items.quantity) as value
from		orders 
			join customers on (orders.customer_id=customers.customer_id) 
			join order_items on (order_items.order_id=orders.order_id) 
			group by customers.first_name, customers.last_name,orders.order_date) as order_sums
group by order_sums.first_name, order_sums.last_name


select * from stores join staffs on (stores.store_id=staffs.store_id)
-- same as
select * from  staffs join stores on (stores.store_id=staffs.store_id)
-- same as
select * from  staffs,stores where stores.store_id=staffs.store_id


select store_name, product_id from stores join stocks on (stores.store_id=stocks.store_id and stocks.quantity<=0)

select distinct customers.* from customers join orders on (customers.customer_id=orders.customer_id)


select products.product_id from products
except 
select stocks.product_id from stocks

select stocks.product_id from stocks
except
select products.product_id from products

select products.product_name, stocks.quantity from products join stocks on (products.product_id=stocks.product_id)



select customers.first_name, customers.last_name, products.product_name 
from customers join orders on (customers.customer_id=orders.customer_id) join order_items on (orders.order_id=order_items.order_id) join products on (order_items.product_id=products.product_id)

select email,order_id
from customers 
left join orders on (customers.customer_id=orders.customer_id) 

select customers.first_name, customers.last_name, isnull(SUM(order_items.list_price*order_items.discount*order_items.quantity),0) as value
from customers 
left join orders on (customers.customer_id=orders.customer_id) 
left join order_items on (orders.order_id=order_items.order_id) 
left join products on (order_items.product_id=products.product_id)
group by customers.first_name, customers.last_name
order by value

select email,order_id
from customers 
left join orders on (customers.customer_id=orders.customer_id) 
where orders.customer_id is null

select email,order_id
from  orders
	right join customers on 	(customers.customer_id=orders.customer_id) 
	where order_id is null



select *
from customers 
full outer join orders on (customers.customer_id=orders.customer_id) 
where orders.order_id is null or customers.customer_id is null



select email,order_id
from customers 
	join orders on 	(customers.customer_id=orders.customer_id)

union

select email, null
from customers
where customers.customer_id not in 
	(select customer_id from orders where customer_id is not null);


select * from orders order by order_date desc, order_status asc,  customer_id asc

select COUNT(*) as x, customer_id from orders group by customer_id order by x desc

select top(3) COUNT(*) as x, customer_id from orders group by customer_id order by x desc

select		COUNT(*), 
			o1.customer_id, 
			o1.order_date 
from		orders as o1, 
			orders as o2 
where		o1.order_date<o2.order_date 
group by	o1.customer_id, o1.order_date 
having		COUNT(*) <= 3 
order by	COUNT(*) asc

select top(3) * from orders order by order_date desc

select top(3) 
		SUM(order_items.list_price*order_items.quantity) as value, 
		orders.customer_id 
from	orders join order_items on (orders.order_id=order_items.order_id) 
group by orders.customer_id 
order by value desc


with order_list (cid,iid,price,quantity) as (
	select	orders.customer_id,
			order_items.item_id,
			order_items.list_price*(1+order_items.discount),
			order_items.quantity
	from orders join order_items on (orders.order_id=order_items.order_id)
)

select * from order_list;



with order_values(orderid, value) as(
	select order_id, SUM(quantity*(list_price*(1 - discount)))
	from order_items
	group by order_id
),

average_order_value(value) as (
	select AVG(value) from order_values
)

select	* 
from	order_values 
where	value	between (select value*0.9 from average_order_value) 
				and (select value*1.1 from average_order_value);


with order_values(orderid, value) as(
	select order_id, SUM(quantity*(list_price*(1 - discount)))
	from order_items
	group by order_id
),

average_order_value(value) as (
	select AVG(value) from order_values
)

select	* 
from	order_values 
where	value	between (select value*0.9 from average_order_value) 
		and (select value*1.1 from average_order_value);


select	* 
from	(	select order_id, SUM(quantity*(list_price*(1 - discount))) as value
			from order_items
			group by order_id) as order_values
where	value	between (	select avg(order_values.value)*0.9 
							from (	select order_id, SUM(quantity*(list_price*(1 - discount))) as value
									from order_items
									group by order_id) as order_values) 
				and (	select avg(order_values.value)*1.1
							from (	select order_id, SUM(quantity*(list_price*(1 - discount))) as value
									from order_items
									group by order_id) as order_values);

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


