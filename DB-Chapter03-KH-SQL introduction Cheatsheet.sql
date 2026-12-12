-- This script is not executable, it is just a template/cheatsheet.
-- It contains all relevant commands from the first sql chapter.
-- It is syntactically correct, but has no further use.

create table recipe(
	drinkname varchar(30),
	ingredient varchar(30)	,
	amount int,
	foreign key (drinkname) references drinks(name),
	foreign key (ingredient) references ingredients(name),
	primary key (drinkname,ingredient),
);

drop table ingredients;

alter table recipe add new_field varchar(30);
alter table recipe drop column new_field;
alter table recipe add constraint no_negative_amount check (menge >0);
alter table recipe drop constraint no_negative_amount

insert into drinks (name, price) values 
	('TQS',3.99),
	('PGDG',10.00);
	
update drinks set name='TQS' where name like '%TQS_'

select 
	d.name,
	r.inredient,
	cast(z.alcohol as varchar)+'%',
	z.alcohol,
	case 
		when z.alcohol = 0 then 'suitable for any age'
		else '16'
	end as 'Age restriction',
	substring(d.name,1,1) as 'First letter of drink name',
	charindex('act', z.name) as 'position of "act"?',
	'It is now '+cast(convert(time, current_timestamp) as varchar(5))+' OClock' as Uhrzeit
from
	drinks as d
	inner join recipe as r on (d.name = r.drinkname)
	inner join ingredients as z on (r.ingredient = z.name)
where
	d.name like '_G%' and
	d.name not in ('TQS','PGDG') and
	d.price >= all(select price from drinks)

