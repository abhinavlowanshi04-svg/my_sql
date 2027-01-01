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
select productline , sum(quantityordered*priceeach) as ordervalues from products inner join orderdetails 
using (productcode) group by productLine;
# wasq to fetch customer and thir order count 
select customername , count(ordernumber) from customers inner join orders using(customernumber) group by customername;
# wasq to fetch employeename and their customercount
select concat(firstname ,' ',lastname) as empname , count(customernumber) from customers inner join employees
 on salesRepEmployeeNumber = employeeNumber  group by empname;
 
 ## multipal aggregate column eith single non aggregate column 
 # wasq to fetch totalquantityorderd , totalordervalues  of each productline 
select productline , sum(quantityordered) as tqo , sum(quantityordered * priceeach ) as tov from products inner join orderdetails
using(productcode) group by productLine;

 # wasq to fetch ordercount , totalordervalues  of each customer
select customername , count(distinct ordernumber ) as ordercount , sum(quantityordered * priceeach ) as tov from customers
 inner join orders using (customernumber) inner join orderdetails using (ordernumber)
 group by customername;
 
 #wasq to fetch totalordervalue of each productline of each orderyear 
select productline ,year(orderdate) as orderyear, sum(quantityordered * priceeach) as tov from products inner join orderdetails 
using (productcode) inner join orders using (ordernumber) group by productline,orderyear;

# wasq to fetch total quantity order ,total order value of each customer of each year 
SELECT 
    customernumber,
    YEAR(orderdate) AS yeardate,
    SUM(quantityordered) AS tq,
    SUM(quantityordered * priceeach) AS tov
FROM
    customers
        INNER JOIN
    orders USING (customernumber)
        INNER JOIN
    orderdetails USING (ordernumber)
GROUP BY customernumber , yeardate;

# asq to fetch avg amount paid by customers in each paymentyear
SELECT 
    customername,
    YEAR(paymentdate) AS paymentyear,
    AVG(amount) AS avg_amount
FROM
    customers
        INNER JOIN
    payments USING (customernumber)
GROUP BY customername , paymentyear;
 
 # wasaq to fetch customercount ,total ordervalues of each employeename (only fetch the emp who has managed  any customer )
 SELECT 
    CONCAT(firstname, ' ', lastname) AS empname,
    COUNT(DISTINCT customername) AS customercount,
    SUM(quantityordered * priceeach) AS tov
FROM
    employees
        INNER JOIN
    customers ON employeenumber = salesRepEmployeeNumber
        INNER JOIN
    orders USING (customernumber)
        INNER JOIN
    orderdetails USING (ordernumber)
GROUP BY empname;