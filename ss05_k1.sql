create database ss05_k1;
use ss05_k1;
drop database ss05_k1;

create table Student (
	product_id int primary key auto_increment,
    product_name varchar(255) not null,
    price decimal(10,2) not null,
    stock int not null,
    status enum('active', 'inactive') default('active')
);

insert into Student (product_name, price, stock, status)  values 
('Lap top', 32000000, 20, default),
('Man hinh led', 150000, 20, default),
('Chuot day', 150000, 20,'inactive'),
('Lot chuot', 15000, 20, default),
('Ban phim co', 350000, 20, default),
('Hop but', 300000, 20, 'inactive');

select * from Student;
select * from Student where status = 'active';
select * from Student where status = 'active' order by price;
select * from Student where price > 1000000;