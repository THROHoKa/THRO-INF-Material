-- Simple example Division with movies
-- drop table movies;
create table movies(
movie varchar(30),
property varchar(30)
);

insert into movies values 
('Die Hard',	'Action'),
('Die Hard',	'Christmas'),
('They Live',	'Sci-Fi'),
('They Live',	'Trash'),
('They Live',	'Horror'), 
('Kin-dza-dza!','Sci-Fi'),
('Kin-dza-dza!','Trash'),
('Dead Snow',	'Trash'),
('Dead Snow',	'Splatter')
;

-- Simple division with some given properties

select movie from movies
except
select movie from (
	-- all combinations that could exist
	select movie, favourite_properties.property from movies, (values ('Sci-Fi'),('Trash')) as favourite_properties(property)
	except
	-- all real combinations of properties
	select movie, property from movies
) as properties_that_do_not_exist;

-- Alternative division
select distinct movie from movies as m1
where not exists (
	select * from favourite_properties
	where not exists (
		select * from movies as m2
		where	m1.movie=m2.movie and 
				m2.property=favourite_properties.property
	)
);


-- Another example with Products and properties
/*
drop table has_property, properties, products
*/

create table products(
pid int primary key,
name varchar(30),
price decimal(8,2)
);

create table properties(
propname varchar(30) primary key
);

create table has_property(
pid int references products(pid),
propname varchar(30) references properties(propname),
propvalue varchar(30)
)

insert into products(pid,name,price) values
(2323, 'Lenovo IdeaPad', 449.99),
(2355, 'Lenovo V15 Laptop', 492.99);

insert into properties (propname) values ('CPU'),('Vendor'),('has keypad');

insert into has_property (pid,propname,propvalue) values 
(2323,'CPU','Intel'),
(2323,'Vendor','Lenovo'),
(2323,'has keypad',null),
(2355,'Vendor','Lenovo'),
(2355,'CPU','AMD');

-- Division with productid, name price
select pid, price, name from products
except
select pid, price, name from (
		select pid, filter_property, filter_value, price, name  
		from	products, 
				(values ('Vendor','Lenovo'),('CPU','Intel'),('has keypad',null)) as filter_properties(filter_property, filter_value)
	except
		select has_property.pid, propname, propvalue, price, name 
		from has_property join products on (products.pid=has_property.pid)
	) as prod_tha_do_not_fulfill

