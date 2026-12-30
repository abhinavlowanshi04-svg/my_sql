# select
select 10*10;
select 1+3;
select now();
select concat("decode","","data","","acadamy")as fullname;
# concat it use to combine the sting
# select...from
# syntax 
# select * /columnlist/ expression /function from tablename;

# order of execution 
# from ------> select

# write a que fetch customers detail from customer's table;

select * from customers;


# write a que  to productcode,productname,productline,msrp,buyprice from products table;

select productcode,productname,productline,msrp,buyprice from products;

# write a que to fetch ordernumber,productcode,and ordervalue from orderdetails table

select ordernumber,productcode,quantityordered * priceeach as ordervalue from orderdetails;

# write a que fetch employeenumber,empfullname, jobtitle, officecode, from employees table;

select employeenumber, concat(firstname,"",lastname) as empfullname,jobtitle,officecode
from employees;

# write a que fetch customernumber,contactfullname,city,state,country ,creditlimit from customers;

# write a que fetch ordenumber,orderdate,shippedate,status,from order table

# write a que fetch  customer payment details from payments table;

# write a que to fetch ordernumber,ordervalue,and orderlinenumber from orderdetails table

#ans1
select customernumber,concat(contactFirstName," ",contactLastName) as contactfullname,city,state,country,creditlimit from customers;

#ans2
select ordernumber,orderdate,shippeddate, status from orders;

#ans 3
select * from payments;

#ans4 
select ordernumber,quantityordered * priceeach as ordervalue ,orderlinenumber from orderdetails;