-- Author: Kai Höfig
-- This script is not executable, it is just a template/cheatsheet.
-- It contains all relevant commands from the first sql chapter.
-- It is syntactically correct, but has no further use.

								-- ### Cheatsheet PSM ###

								-- ### Variables ###
declare @test int;					-- Declaration
set @test=10;						-- Direct assign
select @test=count(*)				-- Assign by select
from Customers;	
select @test;						-- Output
print @test;						-- Output to console

								-- ### Control structures ###
if (@test <> 0)						-- if-then-else
	begin
		set @test=2;
	end 
else 
	begin 
		set @test=3;
	end;
set @test =							-- Case Block
	case 
		when @test=1 then 2
		when @test=3 then 4
		else 5
	end;

drop function f;				-- ### Functions ###
create function f (@p1 int, @p2 int)-- Parameter 
returns int as						-- Returntype	
begin
	return 1;
end;
select f(1,2);						-- Call and return 

drop procedure p;				-- ### Procedures ###
create procedure p @p1 int,	@p2 int,-- Input params 
@p3 int output, @p4 int output as	-- Output params
begin
	set @p3=1; set @p4=2;
end;
declare @getp3 int; declare @getp4 int;
execute	p 1, 2,						-- Call
		@p3=@getp3 output,			-- Assign output to local variables
		@p4=@getp4 output; 
select  @getp3,@getp4;				-- Output


declare c cursor for			-- ### Cursor ### 
	select name, id 
	from customers;
open c;								-- open
declare @a_name nvarchar(30);		-- local variables
declare @an_id int;
fetch next from c					-- first fetch ..
into @a_name, @an_id				
while @@FETCH_STATUS = 0			-- while loop over cursor
begin
	fetch next from c				-- inner fetch 
	into @a_name, @an_id
end;
close c;							-- close
deallocate c;						-- free ressources

	

