#1. Find customers whose customerName starts with A and
#creditLimit is greater than 50000.
select * from customers where customername like 'a%' and creditLimit > 50000;

#2. Retrieve customers whose country is USA and state is CA and creditLimit is greater than 70000.
select * from customers where country = 'usa'  and state = "ca" and creditLimit > 70000;

#3. Find customers whose customerName contains Co and creditLimit is between 50000 and 120000.
select * from customers where customername like '%co%' and creditLimit  between 50000 and 120000;

#4. Retrieve customers whose country is either USA or France
select * from customers where country in ('usa','france');
#5. Find customers whose creditLimit is not between 30000 and 90000 and country is Germany
select * from customers where creditLimit not between 30000 and 90000 and country = "germany";

#7. Find customers whose customerName ends with Inc and creditLimit is greater than 60000.
select * from customers where customername like '%inc' and creditLimit > 60000;
 
#8. Retrieve customers whose city starts with S and country is USA and creditLimit is less than 100000.
select * from customers where city like 's%' and country = "usa" and creditLimit < 100000;

#9. Find customers whose country is not in (USA ,Canada) and creditLimit is greater than 50000.
select * from customers where country not in  ('usa','canada') and creditLimit > 50000;

#10.Retrieve customers whose customerName contains Gift and country is in (USA,UK) and creditLimit is greater than 40000.
select * from customers where customername like '%gift%' and country in ('usa','uk')and creditLimit > 40000;

# 11. Find customers whose country is USA and creditLimit is either greater than 100000 or less than 30000.
select * from customers where country = 'usa' and creditLimit not between 30000 and 100000;

#12. Retrieve customers whose customerName starts with A and ends with Co and creditLimit is greater than 50000.
select * from customers where customername like 'a%co' and  creditLimit > 50000;

#13. Find customers whose city has a as the second character and creditLimit is greater than 40000.
select * from customers where city like '_a%'  and creditLimit > 40000;

#14. Retrieve customers whose creditLimit is between 20000 and 100000 and country is not USA and state is not NULL.
select * from customers where creditLimit between 20000 and 100000 and country not in ("USA") and state is not NULL;

#15. Find customers whose customerName contains Store or creditLimit is between 70000 and 90000.
select * from customers where customername like '%store% ' or creditLimit between 70000 and 90000;


# 16. Retrieve customers whose country is USA and state is either CA or NY and creditLimit is greater than 100000 or less than 30000.
select * from customers where country = 'usa' and state in ('ca' , 'ny') and creditLimit between 30000 and 100000;

#17. Find customers whose customerName contains Gift and
#country is in (USA,France, Germany) and creditLimit is not between 50000 and 120000.
select 	* from customers where country in ('USA','France', 'Germany') and creditLimit not between 50000 and 120000;

#18. Retrieve customers whose state is NULL and country is
#not in (France, Germany) and creditLimit is greater than 60000.
select * from customers where state is null and country in ('france','germany') and creditlimit >60000;

#19. Find customers whose country is USA and state is CA or country is France and creditLimit is greater than 100000.
select * from customers where country in ('usa' or 'france') and state='ca' and creditLimit > 100000;

#20. Retrieve customers whose creditLimit is greater than 50000 and customerName contains o and 
#country is either USA or UK and state is not NULL and creditLimit is not between 60000 and 80000.
select * from customers where creditlimit > 50000 and customername like '%o%' and country in ('usa', ' uk' ) and 
state is not null and creditlimit not between 60000 and 80000;

#21. Wasq to fetch 2 nd and 3 rd highest ordervalue order from orderdetails table?
select quantityOrdered*priceEach as ordervalue  from orderdetails 
order by quantityOrdered*priceEach desc limit 2 offset 1;

#22. Wasq to fetch least msrp product from products table?
select msrp from products order by MSRP asc limit 1;
