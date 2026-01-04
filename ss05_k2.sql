create database ss05_k1;
use ss05_k1;
drop database ss05_k1;

create table Customers(
	customer_id int primary key auto_increment,
    full_name varchar(255) not null,
    email varchar(255) not null unique,
    city varchar(255) not null,
    status enum('active','inactive') default('active')
);

insert into Customers (full_name, email, city, status ) values 
('Nguyen Van A', 'anv@gmail.com', 'Ho Chi Minh', default),
('Do Van B', 'bdv@gmail.com', 'Ha Noi', default),
('Pham Van C', 'cpv@gmail.com', 'Ho Chi Minh', 'inactive'),
('Tran Van D', 'dtv@gmail.com', 'Ha Noi', default),
('Nguyen Van E', 'env@gmail.com', 'Da Nang', 'inactive'),
('Le Thi F', 'flv@gmail.com', 'Hue', default);

select * from Customers;
select * from Customers where city = 'Ho Chi Minh';
select * from Customers where status = 'active' and city = 'Ha Noi';
select * from Customers order by full_name;
