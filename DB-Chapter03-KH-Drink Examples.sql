/*
drop table recipe;
drop table ingredients;
drop table drinks;
*/

create table drinks(
	name varchar(100) primary key,
	type varchar (100) null,	
	price decimal(4,2) not null check (price > 0),
	date_of_creation date null
);

create table ingredients(
	name varchar(100),
	producer varchar (100),
	alk int check (alk between 0 and 100) not null,
	ean_code char(13) not null,
	primary key (name,producer),
	ml_in_stock int not null
);

create table recipe(
	drink varchar(100) references drinks(name) on update cascade on delete cascade,
	ingredientName varchar(100),
	ingredientProducer varchar(100),
	foreign key (ingredientName,ingredientProducer) references ingredients(name, producer),
	primary key (drink,ingredientName,ingredientProducer),
	amount int check (amount >0) not null
);


insert into drinks (name,type, price,date_of_creation) values 
('TS','Coctail',4.99,null),
('GT','Longdrink',4.19,null),
('Gin','Shot',3.00,null),
('Water','Soda',3.00,null),
('VM','Coctail',8.00,'2010-01-01');

insert into ingredients (name,producer,alk,ml_in_stock,ean_code) values
('T','A',40,2000,12345678),
('OJ','B',0,10000,34565455),
('GR','B',0,1000,847625637647),
('G','A',41,1000,23462346),
('TW','B',0,5000,9182635),
('W','C',0,0,12837),
('Ice','I',0,10000,234123),
('Mint','I',0,200,4342314234),
('VC','D',0,500,12341234);

insert into recipe (drink,ingredientName,ingredientProducer, amount) values
('TS','T','A',150),
('TS','OJ','B',30),
('TS','GR','B',20),
('GT','G','A',170),
('GT','TW','B',30),
('Gin','G','A',20),
('Water','W','C',200),
('VM','W','C',30),
('VM','Ice','I',30),
('VM','Mint','I',30),
('VM','VC','D',120);


-- menu with 'since..'
-- Recipe list for the barkeeper
-- natural join
-- all alcohol free drinks
-- all drinks with alcohol
-- menu with 'non-alcoholoc' or 'alcoholic'
-- all drinks we can mix
-- all drinks we cannot mix





