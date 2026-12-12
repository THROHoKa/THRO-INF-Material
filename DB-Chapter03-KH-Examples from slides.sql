/*
drop table profs;
drop table grades;
drop table offices;
drop table students;
*/
use lecture;
-- Cross product example
create table profs(
	name varchar(200),
	office varchar(200)
);

insert into profs (name,office) values ('HoKa','B1.18'),('TiMa', 'B1.18'),('KuFl', 'B1.20'),('LeSi','A0.1a');

select * 
from   profs as p1, profs as p2 
where  p1.office=p2.office

-- named subqueries
select * from (select * from profs) as p

create table grades(
	grade decimal(2,1),
	lecture varchar(100)
);

insert into grades (grade, lecture) values (2.0,'DB'),(2.3,'DB'),(3.3,'DB'),(1.0,'OOP'),(4.0,'OOP');


select	grades.*, best_grades.best
from	grades, 
	(	select 	MIN(grade) as best, lecture 
		from 	grades group by lecture) as best_grades 
where	grades.lecture=best_grades.lecture

drop table profs;
drop table grades;

-- natural join
create table offices(
	name varchar(256) primary key,
	floor varchar(256)
);

create table profs(
	name varchar(256),
	office varchar(256) foreign key references offices(name)
);

insert into offices (name, floor) values ('B1.18','1'),('B-1.05','-1'),('R0.3','0'),('B1.20','1'),('A0.1a','0');
insert into profs (name,office) values ('HoKa','B1.18'),('TiMa', 'B1.18'),('KuFl', 'B1.20'),('LeSi','A0.1a');

select * from profs, offices where profs.office=offices.name
select * from profs inner join offices on (profs.office=offices.name) 



-- Where simple conditions

create table grades (
matnr int,
grade decimal(2,1),
lecture varchar(256)
)

insert into grades (matnr, grade, lecture) values (12,2.0,'DB'),(13,2.3,'DB'),(14,3.3,'DB'),(12,1.0,'OOP'),(13,4.0,'OOP');

select * from grades where grade < 1.3;

select * 
from 	grades as g1,grades as g2 
where 	g1.lecture = g2.lecture and 	
		g1.grade > g2.grade



-- Range and wildcart selection
select * from grades where grade between 1.0 and 2.0
select * from grades where grade>=1.0 and grade<=2.0

truncate table grades;
insert into grades (matnr, grade, lecture) values (12,2.0,'Databases'),(13,2.3,'database'),(14,3.3,'Databases WS23/24'),(12,1.0,'OOP'),(13,4.0,'OOP'),(15,4.0,'DB'),(16,4.0,'DB');
select * from grades where lecture like '_atabase%'

-- Quantifiers
truncate table grades;
insert into grades (matnr, grade, lecture) values (12,2.0,'DB'),(13,2.3,'DB'),(14,3.3,'DB'),(12,1.0,'OOP'),(13,4.0,'OOP'),(13,4.0,'ITS');

select 	* 
from 	grades 
where 	grade >= all (select grade from grades);

select * from grades where exists (select * from profs);

select 	* 
from 	grades as g 
where 	grade <= all 
		(select grade 
		 from 	 grades 
		 where 	 g.lecture = grades.lecture);

select 	* 
from 	offices 
where 	not exists 
		(select office 
		 from 	 profs 
		 where office=offices.name);

select * from profs 
where office in ('B1.18','B1.20') and office not in ('A0.1a');

select * from profs 
where office not in (	select name 
						from offices 					
						where name like 'A%');

-- Corelated subqueries
select name from profs 
where office not in (	select name 
						from offices 					
						where name like 'A%');

select	profs.name 
from	profs, offices
where 	profs.office=offices.name and 
		offices.name not like 'A%';

-- Select in TSQL
select name, name, name, office from profs;
select name as 'Name', name as 'The same name again' from profs;
select p1.name, *, p2.* from profs as p1, profs as p2;

-- Set semantics
select grade from grades;
select distinct grade from grades;

-- Scalar expressions
select (grade + 1) * 0.5, grade + grade from grades;

select 		name + ' is in room ' + office, 
			CONCAT('His office plate is this long: ',LEN(office),' characters'), 
			'And he works on floor '+SUBSTRING(office,0,CHARINDEX('.',office,0)) 
from 		profs

select DAY(CURRENT_TIMESTAMP), CURRENT_TIMESTAMP+'00:00:20'

-- Scalar expressions in where
create table students(
	name varchar(50),
	bdate date
);

insert into students (name,bdate) values ('Max','2001-01-01'),('Maria','2003-01-01'),('Sarah','2013-01-01'),('Michael','1990-01-01');

select 	* 
from 	students 
where 	DATEDIFF(year,bdate,CURRENT_TIMESTAMP)>10

create table bikes(
name varchar(100),
price decimal(6,2)
);

insert into bikes (name, price) values ('Bikecompany reaction pro',1300.00),('Pucky extreme',199.00),('Bikecompany Stereo',1999.99);

update 	bikes 
set 	price = price * 1.1 
where 	CHARINDEX('Bikecompany',name,0)>0;

-- case
select 
	name,
	case 
		when office is null 
		then 'No office'
		when office like 'B%' or office like 'A%'
		then 'Main building'
		else office
	end as 'Location guidance',
	office
from profs;

--casts
select	CAST(matnr as char(4)) +' has a '+ cast(grade as char(3)) 
from 	grades;

select CONCAT(matnr,' has a ',grade) from grades;

select CAST(grade as int) from grades;

select cast(name as char(256)) from profs
union
select cast(name as char(256)) from students;

-- Set oprations

insert into profs (name,office) values ('Max','B1.18');
insert into students (name,bdate) values ('KuFl','2001-01-01');

select name from profs
union
select name from students;

select name from profs
Intersect 
select name from students;

select name from profs
except
select name from students;


/*
drop table grades;
drop table profs;
drop table offices;
*/
