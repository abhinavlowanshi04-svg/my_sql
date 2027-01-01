## Aggregate function
#that perform calculation on set of row /data values and writen a summarise row (single output)

## group by 
# it is a clause use to combine rows that have identical / same values in a specific column into a summarise row  
# it is mostly use with aggregate funnction like  sum(),max(),min(),avg(),count()

# syntax
# select columnlist form tablename 
# where search conmdition 
#groupby column name
# oreder by column name [asc/desc
#limit 

# order of execution 
# from ---> where ----> group by ---> select ----> distinct ---->order by ---> limit
# exception in my sql :- column alis work in group by  clause

# basic group by 
select status from orders;
select distinct status from orders;
select status from orders group by status;

select status ,count(status) as statuscount from orders group by status;

# wasq to fetch product count and productline
select productline , count(productcode) from products group by productLine;
# wasq to fetch country and ther customer count from customer table
select country ,count(customernumber)  as customercount from customers group by country ;

# wasq to fetch total ordervalues of each productlines
select productline , sum(quantityordered*priceeach) as ordervalues from products inner join orderdetails using (productcode) group by productLine;
# wasq to fetch customer and thir order count 
select customername , count(ordernumber) from customers inner join orders using(customernumber) group by customername;
# wasq to fetch employeename and their customercount
select concat(firstname ,' ',lastname) as empname , count(customernumber) from customers inner join employees
 on salesRepEmployeeNumber = employeeNumber  group by empname;
