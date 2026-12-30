create database sql_database;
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
    from sales