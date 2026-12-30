create database croma_db;
use croma_db;
create table products(pro_id int,pro_name varchar(100),pro_category varchar(50),buyprice decimal(10,2),quantity int);

rename table products to pro;
alter table pro add column expiry_date date;
alter table pro rename column pro_id to p_id;
alter table pro drop column quantity;
alter table pro modify pro_name varchar(150);

desc pro;

insert into pro(p_id,pro_name,pro_category,buyprice,expiry_date)
values(101,'abc','qq',25000,'2030-12-31');

select * from pro;

insert into pro(p_id,pro_name,pro_category,buyprice,expiry_date)
values
(102,'bca','qq',35000,'2035-11-04'),
(103,'cvs','pp',12000,'2028-12-31'),
(104,'ghj','pp',8000,'2029-04-25');

insert into pro set p_id=105,pro_name='hgj',pro_category='tvs',buyprice=54000,expiry_date='2030-01-01';
select * from pro;

update pro set pro_name='abhinav' where p_id=101;
select * from pro;
set sql_safe_updates=0;
delete from pro where p_id=105;
select * from pro;

start transaction;
delete from pro where p_id=102;
rollback;


start transaction;
truncate table pro;
select * from pro;
rollback;


start transaction;
drop table pro;
select * from pro;
rollback;

select * from pro;
drop database croma_db;