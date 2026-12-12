--aggregate functions
select avg(p1), p2 from P group by p2 having avg(p1)>10

-- nesting
select * from a, (Select * from b) as B

-- left join
Select * from A left join B on (A.key=B.foreign_key) where B.foreign_key is null

-- Set operations
select a from A
union / except / intersect
select a from B

-- ORDER
select * from A order by a asc, b DESC

-- top
select top(10) from A

--WITH
with name(a1, a2) as 
(Select a1, a2 from B)
select * from name

-- recursion
with recursive_table(a1, a2) as (
	select * from A
	union ALL
	Select * from recursive_table, A
)
select recursive_table

--division
select a1 from A
except(
	select * from X --all possible combinations
	except
	select * from Y -- all exsiting combinations)
--




