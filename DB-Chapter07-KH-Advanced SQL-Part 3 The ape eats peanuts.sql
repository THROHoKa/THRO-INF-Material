drop table eats;
drop table animals;
drop table food;

create table animals(
	name varchar(30) primary key,
	birthday date,
	weight int
)

create table food(
	name varchar(30) primary key,
	kcal_per_100g int
)

create table eats(
	animal_name varchar(30) references animals(name),
	food_name varchar(30) references food(name),
	is_favourite bit,
	primary key (animal_name,food_name)
)

insert into animals (name, birthday, weight) values 
('ape', '2009-03-01', 40),('rino', '2001-12-24',870);
insert into food (name, kcal_per_100g) values 
('chips', 500), ('watermelon', 80),('peanut', 350);
insert into eats (animal_name, food_name, is_favourite) values 
('ape','chips',1),('rino', 'watermelon', 1),('ape','peanut',0);



drop trigger only_one_favourite_food;
create trigger only_one_favourite_food on eats 
after insert, update as

end;







drop trigger only_one_favourite_food;
create trigger only_one_favourite_food on eats 
after insert, update as
begin
	if (	select	max(number_of_fav) 
			from	( select count(*) as number_of_fav 
					  from eats where is_favourite=1 group by animal_name )
					 as x) > 1 
		rollback
end;

insert into eats (animal_name, food_name, is_favourite) values ('rino', 'chips', 1);
update eats set is_favourite=1 where animal_name='ape' and food_name='peanut';


