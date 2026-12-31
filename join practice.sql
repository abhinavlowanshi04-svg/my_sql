#wasq to fetch customer number ,customername,and the amount paid only fetch the recode where amount
 #is greter than 5k short the recode by pamentdate from most recent to least recent
 
 select c.customernumber,customername,amount from customers c inner join  payments p 
 on c.customerNumber=p.customernumber where amount > 5000 
 order by paymentDate desc;
 
 # wasq to fetch cusromername  who have placed any order 
 select customername from customers c inner join orders o on c.customernumber = o.customerNumber;
 select  distinct  customername from customers c inner join orders o on c.customernumber = o.customerNumber;
 
 # wasq to fetch customername ,ordernumber , only fetch  customre's either who have placed any order or not 
 
 select customername ,ordernumber from 
 customers c left join orders o 
 on c.customerNumber = o.customerNumber order by orderNumber asc;
 
 # wasq to fetch customername who has not placed any order ?
 
 select customername ,ordernumber from customers c left join orders o on c.customernumber = o.customernumber 
 where o.customernumber is null;  
 
 # wasq to fetch ordernumber , orderdate ,ordervalue only fetch the orders whose values 
 # gre than eql to 2000 and less than eql to 3000
 select o.ordernumber ,orderdate, quantityordered*priceeach as ordervalues from orders o inner join orderdetails od
 on o.orderNumber=od.orderNumber where quantityordered*priceeach between 2000 and 3000;
 
 #wasq to fetch productname that have never been sold
 select productname from products p left join orderdetails od 
 on p.productcode=od.productCode
 where od.productCode is null;
 
 # wasq to fetch employeename and the name of customers they managed 
 select concat(firstname ," " , lastname),customername 
 from employees e inner join customers c 
 on e.employeeNumber=c.salesRepEmployeeNumber;
 
 
 # wasq to fetch employeename who does not manage any customer
select concat(firstname ," " , lastname),customername 
 from employees e left join customers c 
 on e.employeeNumber=c.salesRepEmployeeNumber
where c.salesRepEmployeeNumber is null;

# Wasq to fetch customernumber ,customername, ordernumber, orderdate, ordervalues and productname (only fetch the recod )
# whose order values is greter than 2000
SELECT 
    c.customernumber,
    customername,
    o.ordernumber,
    orderdate,
    quantityordered * priceeach,
    productname
FROM
    customers  c
        INNER JOIN
    orders o ON c.customerNumber = o.customernumber
        INNER JOIN
    orderdetails od ON o.ordernumber = od.orderNumber
        INNER JOIN
    products p ON od.productCode = p.productCode
WHERE
    quantityOrdered * priceEach > 2000;
    
    # wasq to fetch customernumber and there ordervalues 
    # fetch the customer either who have placed order or not
    
    SELECT 
    customernumber, quantityordered * priceeach
FROM
    customers c
        LEFT JOIN
    orders o USING (customernumber)
        LEFT JOIN
    orderdetails USING (ordernumber);
    
#wasq to fetch customername employename and there representive name (only fetch the customer who have sales rep but not placed any orders)
select concat(firstname," " ,lastname) as sales_rep_name ,customername 
from employees e inner join customers c on e.employeenumber = c.salesRepEmployeeNumber
left join orders o using (customernumber)
where o.customerNumber is null;

# wasq to fetch customername who have placed an order but not made any payment yet
select customername from customers inner join orders  using (customernumber)
left join payments p using (customernumber)
where p.customernumber is null;

# wasq to fetch empname and ordervalues  (fetch employess who have  managed any customer )
select concat(firstname, " " , lastname) ,quantityordered*priceeach from customers c inner join employees e 
on c.salesRepEmployeeNumber=e.employeeNumber
inner join orders o using (customernumber)
inner join orderdetails using (ordernumber);

# wasq to fetch employe full name customername (only fetch a the emp and custo who live in same city )
SELECT 
    CONCAT(firstname, ' ', lastname) AS emplyess_fullname,
    customernumber
FROM
    customers c
        INNER JOIN
    employees e ON c.salesRepEmployeeNumber = e.employeeNumber
        INNER JOIN
    offices o ON c.city = o.city
WHERE
    o.city = c.city;
    
    
# 1.wasq to fetch customernumber, creditlimit , ordernumber ,orderdate from customers?(fetch record either who have placed order or not ).
SELECT 
    c.customerNumber, creditLimit, o.ordernumber, orderdate
FROM
    customers c
        LEFT JOIN
    orders o ON c.customernumber = o.customernumber; 

# 2.wasq to fetch customername and their ordervalue (fetch records of a customer who have placed any order)?

select customername ,quantityordered * priceeach as ordervalue from customers c inner join orders o 
using (customernumber) inner join orderdetails od using (ordernumber);


# 3.Wasq to fetch customernumber , customername, city,state,country,paymentdate and amount?(customer who made payment)
select c.customernumber , customername, city,state,country,paymentdate, amount from customers c inner join payments p using(customernumber);

# 4.wasq to fetch employeenumber, employeename and their ordervalue (only fetch common records between tables )?
select  employeenumber, concat(firstname ,' ',lastname ) as employeename , quantityordered * priceeach as ordervalue from customers c inner join employees e
 on c.salesRepEmployeeNumber=e.employeeNumber
 inner join orders o using(customernumber)
 inner join orderdetails od using (ordernumber);

# 5.wasq to fetch productline ,productname ,orderdate and ordervalue ?(fetch the records of a product #that have been sold)?
select productline , productname ,orderdate , quantityordered * priceeach as ordervalue from products p inner join orderdetails od  using (productcode)
inner join orders o using(ordernumber);

# 6. wasq to fetch customers who have sales representative but never placed any order?(fetch employeename, customername only)
select concat(firstname ,' ',lastname ) as employeename , customername from employees e inner join customers c on e.employeeNumber=c.salesRepEmployeeNumber
left join orders o using(customernumber) where o.customerNumber is null;

# 7wasq to fetch employeename and ordervalue ? (only fetch the employee who managed any customer)

# 8. wasq to fetch customer who have placed any order but not made any payment yet? (# customer,orders,payments table)


##  self join 

select * from employees;
desc employees;

# wasq to fetch mangaername and ther direct repotes  empname ?
select m.employeenumber,concat(m.firstname," " ,m.lastname) as managername , concat(e.firstname," " , e.lastname) , e.employeenumber from 
employees  m inner join employees e on m.employeenumber = e.reportsto;

# right join 
select m.employeenumber,concat(m.firstname," " ,m.lastname) as managername , concat(e.firstname," " , e.lastname) , e.employeenumber from 
employees  m right join employees e on m.employeenumber = e.reportsto;

# left join 
select m.employeenumber,concat(m.firstname," " ,m.lastname) as managername , concat(e.firstname," " , e.lastname) , e.employeenumber from 
employees  m left  join employees e on m.employeenumber = e.reportsto;


#wasq to fetch parent name and parent age coressponding to there child name and age 
create table family (member_id  varchar(10),name varchar(50) , age int ,parent_id varchar(10));
insert into family values ('F1','DAVID',4,'F5'),('F2','CAROL',10,'F5'),('F3','MICHAEL',12,'F5'),('F4','JOHNSON',36,NULL),('F5','MARYAM',40,'F6'),('F6','STEWART',70,NULL),
('F7','ROHAN',6,'F4'),('F8','ASHA',8,'F4');
SELECT * FROM family;

select p.name,p.age,c.name,c.age from family p inner join family c on p.member_id = c.parent_id;

select p.name,p.age,c.name,c.age from family p left join family c on p.member_id = c.parent_id;

select p.name,p.age,c.name,c.age from family p right join family c on p.member_id = c.parent_id;