create database cons;
use cons;

# create table using constraints

create table students(stu_id int primary key , sname varchar(100)not null,
age tinyint,city varchar(100)default"bhopal",fees decimal(10,2), moblie varchar(20)unique,
check(age>=18 and age<=60),
check(city in ('bhopal','gwalior','indore')));
 
desc students; 

# remove constraints 
# remove primary key 
#alter table tablename drop primary key;
alter table students drop primary key;
desc students;

alter table students modify stu_id int;
desc students;

# remove not-null 
# alter table tablename modify columnname datatype;
alter table students modify sname varchar(100);
desc students;

# remove default 
# alter table tablename modify columnname datatype;
alter  table students modify city varchar(100);
desc students;

# remover unique 
# alter table tablename drop key unniquekeydefaultname;
alter table students drop key moblie;
desc students;

#remove constraint
#alter table tablename drop constraint checkcondefaultname;
alter table students drop constraint students_chk_1;
alter table students drop constraint students_chk_2;

# add primary key 
# alter table tablename add primary key (coloumname);
alter table students add primary key(stu_id);
desc students;

# add not null
# alter table tablename modify columnname datatype not null;
alter table students modify sname varchar(100) not null;
desc students;

# add default
#alter table tablename modify columnname datatype default "dv";
alter table students modify city varchar(100) default "bhopal";

#v add unique 
# alter table tablename add unique (columnname);
alter table students add unique (moblie);
desc students;

#  add check constraint 
# alter table tablename add constraint check(column with condition);
alter table students add constraint check (age>=18 and age<=60);
alter table students add constraint check (city in ('bhopal','indore','jabalpur'));
desc students;
