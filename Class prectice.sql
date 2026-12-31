create database sql_database;
-- drop database sql_database;
use sql_database;
create table sales(
id int primary key,
city varchar(50),
product varchar(50),
month int,
amount int
);
insert into sales(id, city, product, month, amount) values
(1, "Lahore", "leptop", 1, 900),
(2, "Lahore", "Mouse", 1, 100),
(3, "Lahore", "leptop", 1, 700),
(4, "Karachi", "leptop", 1, 800),
(5, "Karachi", "Mouse", 1, 200),
(6, "Karachi", "leptop", 1, 800);
select * from sales;

select
	count(*) as n,
	sum(amount) as total_amount,
    avg(amount) as average,
    max(amount) as high,
    min(amount) as low
    from sales;
    
    select
	count(*) as orders,
    count(distinct city) as cities,
    count(distinct product) as products
    from sales;
    
    create table null_table (
    std_id int primary key,
    name varchar(40),
    marks int
    );
    insert into null_table values
    (1, "Ali", 45),
    (2,"Ahmad",null),
    (3, "Liaqat", 50);
    select*from null_table;
    
select avg(marks) as student_marks
    from null_table;
select avg(coalesce(null,0))
from null_table;		
    
    select city,
    sum(case when product="Laptop"
    then amount else 0 end) as laptop,
    sum(case when product="mouse"
    then amount else 0 end) as mouses
    from sales 
    group by city
    order by city;