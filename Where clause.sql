# where is a clause which is used to filter recode/row on the basis pf specific column condictions 

# syntax :- 
#select column/* from table name 
#where  search condition  
#order by column name {asc/desc};

# order of execution 
# from ----> where ------> select ------> order by 
# column aliasing connot be used in where clause ,due to order of execution ,where execution before select command/clause 
#S,where column aliases are defined

# where with comparision operator
# wasq to fetch customernumber,customername ,city ,state ,country, creditlimit from customers table 
#only fetch the detail of customer who belongs to usa

#[with equals to ]

select customernumber ,customername,city,state,country,creditlimit from customers 
where country = "usa"
order by creditLimit asc;

#[not equals to ]

select customernumber ,customername,city,state,country,creditlimit from customers 
where country != "usa"
order by creditLimit asc;

#wasq to fetch employeenumber , employeefullname , employeelastname ,jobtitel , opffice code ,from employees table\
# only fetch the employees who belongs to officecode 1?
select employeenumber ,concat( firstname ," ",lastname) ,jobtitle , officecode from employees
where officecode = 1;

# wasq to fetch ordernumber ,orderdate ,shippeddate and status  from orders 
#only fetch the order who place after 2003
select ordernumber, orderdate,shippeddate ,status from orders
where orderdate >= "2004-01-01";

#wasq to fetch employeenumber , firstname ,lastname , jobtitle,officecode , from employees and only fetch the employee whose jobtitle 
# sales representative?
select  employeenumber , firstname ,lastname , jobtitle,officecode from employees  
where jobTitle ="sales rep";

# wasq to fetch ordernumber ,productcode and ordervalues from orderdetails thable and fetch the orders where ordervalues is greater than 2500
# and sort the data by ord3ervalues in desc order
select ordernumber ,productcode,quantityOrdered * priceEach as ordervalues from orderdetails
where quantityOrdered * priceEach >2500
order by ordervalues desc;

# wsq to fetvh ,productcode ,productname  , productline , msrp, buyprice from products and fetch the products who belongs to 
#productline classic cars ,and sort the data by msrp in desc order
SELECT 
    productcode, productname, productline, msrp, buyprice
FROM
    products
WHERE
    productLine = 'classic cars'
ORDER BY MSRP DESC;


# wasq to fetch the customer payment details  who made payment before 2005  and sort it by paymentdate first in asc order and then 
# by amount in desc order
SELECT 
    *
FROM
    payments
WHERE
    paymentDate < '2005-01-01'
ORDER BY amount DESC;

# wasq to fetch customernumber,customername ,creditlimit from customer tables only fetch the customer whose creditlimit is less than 
# or eqals to 100k?

SELECT 
    customernumber, customername, creditlimit
FROM
    customers
WHERE
    creditlimit <= '100000';



### where with logical operater 

## with and operater

# wasq to fetch emplooyenumber,empname,jobtitel ,officecode from emplooyes table and only fetch the emp who belong to office code 1 
# and have jobtitel salerep
select employeenumber ,concat(firstname," ",lastname) as empname , jobtitle,officecode from employees 
where officecode = 1 and jobtitle = "sales rep";

## with or operater

select employeenumber ,concat(firstname," ",lastname) as empname , jobtitle,officecode from employees 
where officecode = 1 or jobtitle = "sales rep";

# wasq  to fetch customernumber,customername,city ,state,country,from customers, only fetch the customer who belong tom usa,france,japan
select customernumber,customername,city ,state,country from customers
where country= "usa" or country ="france" or country="japan";


#wasq to fetch ordernumber ,orderdate , status , ferom orders and only fectch the oreder placed inn 2004 
select ordernumber ,orderdate , status from orders 
where orderdate >= "2004-01-01 " and orderdate <= "2004-12-31" ;

# wasq to fetch customernumber , customername,city,state,country , creditlimit from customers and only fetch the customers 
# who belong to usa,australia ,germany and have creditlimit greterthan  or eqal to 50000
select customernumber , customername,city,state,country , creditlimit from customers 
where(country = "usa" or country="australia" or country = "germany") and creditLimit >=50000;

# wasq to fetch customernumber ,checknumber ,amount ,paymentdate only from payments table fetch the payment where amount paid between 3000 to 10000

SELECT 
    customernumber, 
    checknumber, 
    amount, 
    paymentdate
FROM 
    payments
WHERE amount >= 3000
    and amount <= 10000;

# wasq to fetch customer details from customer and fetch the customer who belongs to country exept name usa and 
#have creditlimit less than equal to  50000 and gretethan  or = to 100000

select * from customers
where country != "usa" and (creditlimit <=50000 or creditlimit >=100000);

# wasq to fetch orfddrnumber ,productcode ,ordervaluse ferom orderdetails  table and fetch the ordervalues 
#betwwemn 2000 to 3000

select ordernumber ,productcode , quantityordered*priceeach as ordervaluse from orderdetails
where quantityordered*priceeach >= 2000 and quantityordered*priceeach  <= 3000;

### where clause  between / not between 
# columnname between low value and high value 
# both low and high are inclusive

# wasq to fetch employeenumber , empname , jobtitel ,officecode from employees 
# only fetch the employee who belong to officecode 2,3,4,5?
select employeenumber , concat(firstname, " " , lastname) as  empname , jobtitle ,officecode from employees 
where officecode between 2 and 5;

# wasq to fetch employeenumber , empname , jobtitel ,officecode from employees 
# only fetch the employee who not belong to officecode 2,3,4,5?
select employeenumber , concat(firstname, " " , lastname) as  empname , jobtitle ,officecode from employees 
where officecode not between 2 and 5;

# wasq to fetch ordernumber ,orderdate shipeddate , status, from orders thabl
# fetch the order placed between 2003 to 2004
 select ordernumber ,orderdate ,shippeddate , status from orders 
 where orderDate between "2003-01-01" and "2004-12-31";

# wasq to fetch  ordernumber ,productcode , and their ordervalues  form orderdetails table and fetch the recode 
# whose ordervalues less than 2000 or greater than 3000
select  ordernumber ,productcode , quantityordered*priceeach as  ordervalues  from orderdetails
where quantityordered*priceeach not between 2000 and 3000;

### where clause  -- operatoar -- IN/NOT IN 

# wasq to fetch  customernumber ,customername,city ,state,country from customers  and 
# only fetch recode whi belong to us ,france,germany,australia,japan ?
select customernumber ,customername,city ,state,country from customers
where country in  ("usa" ,"france","germany","australia","japan");

# wasq to fetch  customernumber ,customername,city ,state,country from customers  and 
# only fetch recode who not  belong to us ,france,germany,australia,japan ?
select customernumber ,customername,city ,state,country from customers
where country not in  ("usa" ,"france","germany","australia","japan");

# wasq to fetch employees details from employees table and fetch the employees who belong to office code 2,4,5,7
select * from employees where officecode in (2,4,5,7);
# wasq productline , productcode ,productname ,msqp and buyprice from product table only fetch the product  whos product line either
# classicar or vintage car  and have buyprice  gerte = to 30 and less = to 60

select productline , productcode ,productname ,msrp, buyprice from products 
where productLine in ("classic cars" ,"vintage cars") and buyprice between 30 and 60;

### where clause IS/IS NOT
 ## is /is not noly work with null 
 
#wasq to fetch customernumber ,customername, city ,country from customrs and only the customer whose state is null
select customernumber ,customername, city ,country from customers 
where state is null;

 #is not
 
select customernumber ,customername, city ,country from customers 
where state is not null;

#wasq to fetch employes  details who dose not report to anyone
select * from employees where reportsTo is null;
select * from employees where reportsTo is not null;


### like operator 
# it is used for pattern matehing
# % ---> n no of charater 
# _ (uderscore) ----> equivalent to single charater 

# wasq to fetch customername  who dosnt manage by any salesrep
select customername , salesRepEmployeeNumber from customers 
where  salesRepEmployeeNumber is null;

# wasq to fetch customername fro  customer tab le only fetch the customers whose name start with "a" and end with "." 
SELECT 
    customername
FROM
    customers
WHERE
    customername LIKE 'a%.';
 
# wasq to fetch employeename from employrs table whos last name end with "son"
SELECT 
    CONCAT(firstname, ' ', lastname) AS empoyeename
FROM
    employees
WHERE
    lastname LIKE '%son';

# wasq to fetch productname from products table who productname  contais "car" kwywors in it 
SELECT 
    productname
FROM
    products
WHERE
    productName LIKE '%car%';

# wasa to fetch cusromername  from customers table whose name starts with vowels 
SELECT 
    customername
FROM
    customers
WHERE
    customerName LIKE 'a%'
        OR customerName LIKE 'e%'
        OR customerName LIKE 'i%'
        OR customerName LIKE 'o%'
        OR customerName LIKE 'u%';


# wasqa trofetch customername from customers table where  2nd charater is "i"
 SELECT 
    customername
FROM
    customers
WHERE
    customername LIKE '_i%';

### Disting 
# syntax 
# select disting columnname from tablename where search condition order by columnname (asc/desc)

# order for execution 
# from -----> where ------> select ----> disting -----> order by 
 
 
 # wasq to fetch country from customers table?
 select country from customers;
select distinct country from customers;
select distinct country,state from customers;
select distinct country,state,city from customers;

# wasq to fetch distinct status form orders 
select distinct status from orders ;
# wasq to fetch distinct productline from products
select distinct productline from products;

## limit - row count 
# select distinct columnlist from tablename where search condition order by columnname (asc/desc)
# limit rowcount offset [number]

# by default offset - 0 (means first recode )
# order of execution
# from -----> where ------> select ----> disting -----> order by -----> limit

# wasq to fetch customernumber,customername,creditlimit from customer  fetch top 5 recode?
select customernumber,customername,creditlimit from customers
limit 5;

select customernumber,customername,creditlimit from customers
limit 5 offset 0;

#wasq to fetch top 5 hig creditlimit cutomer from customers and fetch customernumber ,customername,creditlimit
select customernumber ,customername,creditlimit  from customers
order by creditLimit desc limit 5 offset 0;

#wasq to fetch top 2 hig creditlimit cutomer from customers and fetch customernumber ,customername,creditlimit
select customernumber ,customername,creditlimit  from customers
order by creditLimit desc limit 1 offset 1;

#wasq to fetch top 2 and 3 hig creditlimit cutomer from customers and fetch customernumber ,customername,creditlimit
select customernumber ,customername,creditlimit  from customers
order by creditLimit desc limit 2 offset 1;

#wasq to fetch 2 and 3 lest amount paid from payments and fetch customernumber ,paymentdate and amount
select customernumber ,paymentdate , amount from payments
order by amount asc limit 2 offset 1 ;


