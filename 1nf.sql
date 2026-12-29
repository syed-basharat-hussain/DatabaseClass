create database NF1;
-- drop database NF1;
use NF1;
create table Students(
sid int primary key,
sname varchar(100) not null,
sphone varchar(20) not null
);

insert into Students values 
(1, "Ali", "+92983409803"),
(2, "Ahmad", "+92783409803");
select * from Students;
