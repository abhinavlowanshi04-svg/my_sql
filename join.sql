create database db_joins;

use db_joins;

create table table1(id int);
create table table2(id int);
insert into table1(id) values (1),(1),(1),(2),(3),(3),(3),(null);
insert into table2(id) values (1),(1),(2),(4),(null),(null);
select * from table1;
select * from table2;

# cross join  :- number of recode of table one multiply by number of recode of table2
# select columnlist from table1name cross join table2name
select * from table1 cross join table2;
select count( *) from table1 cross join table2;

# note :- cross join with comman column condition  behaves like cross join 
select count(*) from table1 t1 cross join table2 t2 on t1.id = t2.id;

# inner join  :- match recode of comman column between both table
# select columnlist from table1name join/ inner join table2name
# on commoncolumn condition ;

select * from table1 t1 inner join table2 t2 on t1.id = t2.id;
select count(*) from table1 t1 inner join table2 t2 on t1.id = t2.id;

# note :- inner join without comman column condition  behaves like cross join 
select count(*) from table1 t1 inner join table2 t2 ;

#left join  - Inner join + remaining values of left table 
select * from table1 t1 left join table2 t2 on t1.id=t2.id;
select count(*) from table1 t1 left join table2 t2 on t1.id=t2.id;

# left exclusive 
select * from table1 t1 left join table2 t2 on t1.id=t2.id
where t2.id is null;

#right  join  - Inner join + remaining values of right table 
select * from table1 t1 right join table2 t2 on t1.id=t2.id;
select count(*) from table1 t1 right join table2 t2 on t1.id=t2.id;

# right exclusive 
select * from table1 t1 right join table2 t2 on t1.id=t2.id
where t1.id is null;

# full join  
 # inner join + remaning values of left table + remaning values of right table
 # left join union all right exclusive join 
select * from  table1 t1 left join table2 t2 on t1.id= t2.id
union all
select * from table1 t1 right join table2 t2 on t1.id=t2.id where t1.id is null;

select count( *) from  table1 t1 left join table2 t2 on t1.id= t2.id
union all
select count( *) from table1 t1 right join table2 t2 on t1.id=t2.id where t1.id is null;
 
# left exclusive + right table 

select * from table1 t1 left join table2 t2 on t1.id=t2.id where t2.id is null
union all
select * from table1 t1 right join table2 t2 on t1.id=t2.id;

select count( * )from table1 t1 left join table2 t2 on t1.id=t2.id where t2.id is null
union all
select count(*) from table1 t1 right join table2 t2 on t1.id=t2.id;


# natural join 
 ## when comman column name are same natural join behaves like inner join
select * from table1 t1 natural join table2 t2;
select count(*) from table1 t1 natural join table2 t2;
 ## when comman column name are different natural join behaves like inner join
alter table table2 rename column id to eid;
select * from table1 t1 natural join table2 t2;

alter table table2 rename column eid to id;


use dummy;

#cross join
select count(*) from customers cross join  orders;

#inner join
select count(*) from customers c inner join orders o 
on c.customernumber=o.customernumber;

#left join 
select count(*) from customers c left join orders o 
on c.customernumber=o.customernumber;

#left excusive
select count(*) from customers c left join orders o 
on c.customernumber=o.customernumber where o.customernumber is null;

#right join
select count(*) from customers c right join orders o 
on c.customernumber=o.customernumber;

#right excusive
select count(*) from customers c right join orders o 
on c.customernumber=o.customernumber 
where c.customernumber is null;

# full join
select count(*) from customers c left join orders o 
on c.customernumber=o.customernumber where o.customernumber is null
union all
select count(*) from customers c right join orders o 
on c.customernumber=o.customernumber;

#natural join
select count(*) from customers natural join orders;