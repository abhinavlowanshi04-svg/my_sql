#DDL- Data defination language 
#create 
#create database

#create database databasename;
create database db100;

use db100;

#create table without constraints
#syntax
#create table tablename(col1name,col2name dt.....colNname dt);
 
 create table student(sid int,sname varchar(50),city 
 varchar(100),dob date,fees decimal(10,2),mobile varchar(20));
 
 desc student;
 
 #rename
 #rename table tableoldname to tablenewname;
 
 rename table student to stu;
 desc stu;
 # alter 
# add column to an existing table(structure)
# alter table tablename add column columname datatype;

alter table stu add column gender varchar(10);

desc stu;

# remove column from an existing structure
# alter table tablename drop column columnname;

alter table stu drop column city;
desc stu;

# rename column 
# alter table tablename rename column cololdname to colnewname;

alter table stu rename column sid to stu_id;

desc stu;

# change datatype
# alter table tablename modify columnname newdatatype;

alter table stu modify stu_id tinyint;

alter table stu modify dob datetime;

alter table stu modify sname varchar(100);

alter table stu modify fees decimal(8,2);

desc stu;