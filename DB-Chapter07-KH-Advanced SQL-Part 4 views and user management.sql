use BikeStore;

select	staffs.first_name, staffs.last_name, manager.first_name+' '+manager.last_name as manager, stores.store_name 
from	staffs 
		join staffs as manager on(staffs.manager_id=manager.staff_id) 
		join stores on (staffs.store_id=stores.store_id);

create view v_staffs as 
select	staffs.first_name, staffs.last_name, manager.first_name+' '+manager.last_name as manager, stores.store_name 
from	staffs 
		join staffs as manager on(staffs.manager_id=manager.staff_id) 
		join stores on (staffs.store_id=stores.store_id);

select * from v_staffs;

select * from (select	staffs.first_name, staffs.last_name, manager.first_name+' '+manager.last_name as manager, stores.store_name 
				from	staffs join staffs as manager on(staffs.manager_id=manager.staff_id) join stores on (staffs.store_id=stores.store_id)
			  ) as v_staffs

insert into v_staffs (first_name, last_name, manager, store_name) values ('Lisa','Smith','Sarah Miller','New York');

drop view v_Storelist;
create view v_Storelist as
select	store_name
from	stores;
select * from v_Storelist;

select * from stores

insert into v_Storelist values ('New Bike Store');
delete from v_Storelist where store_name='New Bike Store';


drop view v_productlist2018;
create view v_productlist2018 as
select	product_name,
		brand_id,
		category_id,
		model_year,
		list_price 
from	products
where	model_year='2018'
with check option

select count(*) from v_productlist2018;

select * from (
	select	product_name,
			brand_id,
			category_id,
			model_year,
			list_price 
	from	products
	where	model_year='2018') as plist2028

insert into v_productlist2018 values ('My superBike',1,1,'2018',2000.99);
delete from products where product_name='My superBike';



drop view v_staff_orders;
create view v_staff_orders as 
select	orders.order_date, 
		orders.order_status, 
		customers.first_name, 
		customers.last_name, 
		customers.email 
		--,orders.staff_id 
from	staffs 
		join orders on (orders.staff_id=staffs.staff_id) 
		join customers on (customers.customer_id=orders.customer_id) 
		--where staffs.staff_id=9
where staffs.staff_id = cast(substring(system_user,charindex('__', system_user, 0)+2,len(system_user)) as int)
with check option;


create view v_all_products as
select product_name, list_price
from products

grant select on dbo.all_products to public;

revoke select,insert,update,delete on products from public

create login public_web_user with password ='';
create user public_web_user for login public_web_user;

create role store_managers;

create view v_total_of_all_store_trunovers as
select sum(list_price*quantity*(1-discount)) as turnover, store_id
from order_items join orders on (order_items.order_id=orders.order_id)
group by store_id

grant select on v_total_of_all_store_trunovers to store_managers



-------------------------------------------------------------------












