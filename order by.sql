# order by is clause which is used to arrange / sort  recode (row) eathier in ascending order or decending order 
# bydefault order by clause sort data in ascending order 
# syntax:- select column list/* from tablename order by columnname {asc/desc};

# order by execution :-
#from ----> select -----> order by 
#column aliasing will work in order by clause  due to order of execution , order  by executed after select command

# write a que to fetch customer number , customer fullname ,city ,state, country ,criditlimit from customer 
#and sort the recode by criditelimit in desc order 
select customernumber , customername , city ,state ,country,creditlimit from customers 
order by creditLimit desc;

# write a que to fetch employnumber , empfullname, jobtitle, officecode from employe table
#and sort the recode by criditelimit in desc order 
select employeenumber , concat(firstName," ",lastName)as empfullname, jobtitle, officecode from employees
order by firstName asc;

# writw a que to fetch ordernumber ,orderdate ,shippeddate,status from order table and sort the recode by order placed
#most recent one to lest recent one 

select ordernumber ,orderdate ,shippeddate,status from orders
order by orderdate desc;

# order vy with null values 
#wasq to fetch customernumber,customername, city,state,country , from customer
# and sort the data by state in asc order

select customernumber,customerName, city,state,country from customers
order by state desc;

#order by clause with column alisaing 
# wasq to fetch ordernumber ,productcode, ordervalue, from orderdetalis table and sort the data by ordervalue in desc order
 select  ordernumber ,productcode,Quantityordered*priceeach as ordervalue from orderdetails
 order by ordervalue desc;


# multiple column sorting 

#wasq to fetch customerrnumber , customername, city ,state ,country ,creditlimit from customers table and sort a data by country in alph order
# first then by credit limit in desc order

select customernumber , customername, city ,state,country,creditlimit from customers 
order by country asc , creditLimit desc;


# wasq to fetch employeenumber,employeename,officecode, jobtitle from employees and sort data by officecode first in asc order ,
# and then by jobtitle in asc order

select employeenumber,concat(firstname," ",lastname) as employeename,officecode,jobtitle from employees
order by officeCode asc,jobTitle asc;

#wasq to fetch customernumber contactlastname ,contactrfirstname , from customers table and sort by contaactlastname and 
#contactfirstname both is alph order\
select customernumber ,contactlastname, contactfirstname  from customers order by contactLastName asc,contactFirstName asc;

# wsql to fetch produtcode productname , productline,msrp,buyprice, from products tabkle , and sort by 
#productline in asc ,amd then buyprice in desc order

select productcode,productname , productline,msrp,buyprice from products order by productLine asc, buyPrice desc;




