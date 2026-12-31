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
    
    select city, null as product, sum(amount)
		from sales
        group by city 
--         order by amounts
        
        union all
        select null ,product, sum(amount)
        from sales
        group by product
        union all
        select null, null, sum(amount)
        from sales;
--         order by amount;

 select city, product, sum(amount)
 from sales
 group by city ,product with rollup;
 
 select city, id, amount, sum(amount) over (partition by city
 order by amount desc) as total_amount
 from sales;
 
 select amount ,
	row_number() over w as rownumber,
    rank() over w as rankno ,
     dense_rank() over w as denserankno
     from sales
     window w as (order by amount desc);
     select mont, sum(amount)as total,
     sum(sum(amount))over (
     order by month 
     