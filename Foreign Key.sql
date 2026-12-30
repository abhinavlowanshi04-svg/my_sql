create database lotus;

use lotus;
create table products(pid int primary key ,pname varchar(100),price decimal (10,2));

create table users(uid int primary key ,uname varchar(100),city varchar(100));

# create table tablename(column1.......n,foreign key (columnname)references parenttable name(primary key column name));

create table orders(oid int primary key , pid int , userid int , foreign key (userid) references users(uid));
desc orders;

# add foreign key to an exixting table 
# alter table tablename add foreign key (column name ) references parenttablename (primary key cloumnname);

alter table orders add foreign key(pid) references products(pid);
desc orders;

# drop foreignn key from table 

#alter table tablename drop foreign key fkdefalutname;
# alter table tablename drop key non uniquesdefaultname;

alter table orders drop foreign key orders_ibfk_1;
alter table orders drop key userid;
desc orders;

alter table orders drop foreign key orders_ibfk_2;
alter table orders drop key pid;
desc orders;

alter table orders add foreign key  (userid) references users(uid);
desc orders;

# insert  into parent table name
insert into users(uid,uname,city)values
(1,"A","X"),(2,"B","Y"),(3,"C","X"),(4,"D","X"),
(5,"E","Y"),(6,"F","X");

select * from users;

#insert intom child table - orders
insert into orders (oid,pid,userid) values
(101,201,1);
select * from orders;

insert into orders(oid,pid,userid) values
(102,201,20);
#error - because userid -20 dose not exist in parent table 

insert into orders (oid,pid,userid)values
(102,201,2),(103,202,1),(104,203,3),(105,203,4),(106,203,2),(107,201,1),(108,202,4);
select * from orders;

# delete from parent table (user) 
delete from users where uid=6;
select * from users;

delete from users where udi=1;
# error - uidm  1 also exist in parent table 
alter table orders drop foreign key orders_ibfk_1;
alter table orders drop key userid;

alter table orders add foreign key (userid) references users(uid) 
on delete set null;
delete from users where uid=1;

select * from users;
select * from orders;
# delete from child table
delete from orders where oid=104;
select * from orders;


#update in parent table :(users)
update users set uid=50 where uid=5;
select * from users;

update users set uid=20 where uid=2;
#error - uid 2 also exist in child tables 

alter table orders drop foreign key orders_ibfk_1;
alter table orders drop key userid;

alter table orders add foreign key (userid) references users(uid)
on update cascade on delete cascade;

update users set uid=20 where uid=2;
select * from users;
select * from orders;

# update in child table
update orders set userid=40 where oid=105;
#error


# delete from parent table (on delete cascade)
delete from users where uid=4;
select * from users;
select * from orders;
 