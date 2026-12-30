#dml  works on datavalues /recode

#insert
#stander insertion
#single recode insertion

# insert into tablename(column1,column2,.......n)
# values(dv1,dv2........n);
insert into stu(stu_id,sname,fees,dob,mobile,gender)
value
(101,"abc",35000,"2000-01-01",+916586547892,"M");

select * from stu;
use decode_db100;



# multi recode insertion

insert into stu(stu_id,sname,fees,dob,mobile,gender)values
(102,"def",45000,"2000-07-14","+912354789125","F"),
(103,"pqr",45000,"2000-11-25","+916598752489","F"),
(104,"xyz",25000,"2000-04-25","+916584233579","M");

select * from stu;


# extension based insertion : useing set 
# insert into tablename set column1=value,column2=values........n
insert into stu set stu_id=105,sname="hig",fees=35000,dob="2000-02-11",
mobile="+916854789425",gender="F";
select * from stu;

# update
#update tablename set columnname = new datavalue
#where columnname= dv;

update stu set sname="aman"
where stu_id=101;


set sql_safe_updates=0;
select * from stu;

update stu set sname="msd",fees=42000,gender="M"
where stu_id=102;
select * from stu;

# dont use where when we want to change the whole datavalues of perticular column 
update stu set fees=40000;
select*from stu;

# delete
#delete from tablename where columnname=dv;
delete from stu where stu_id=103;
select*from stu;


# use start transaction for temp delete 

start transaction;

delete from stu where stu_id=102;
select*from stu;
# rollback use to recover temp delete datavalues
rollback;


# if dont give where than it delete whole datavalues
start transaction;

delete from stu;
rollback;