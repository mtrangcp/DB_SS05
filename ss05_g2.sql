create database ss05_k1;
use ss05_k1;
drop database ss05_k1;

create table Product(
	product_id int primary key auto_increment,
	product_name varchar(255) not null,
    price decimal(10,2) not null,
    stock int not null,
    status enum('active', 'inactive') default('active'),
    
    constraint chb_stock check(stock > 0),
    constraint chb_price check(price > 0)
);

alter table Product
add column sold_quantity int not null check(sold_quantity >= 0);

insert into Product (product_name, price, stock, status, sold_quantity) values 
('iPhone 15 Pro', 25000000.00, 50, 'active', 10),
('Samsung Galaxy S24', 21000000.00, 40, 'active', 5),
('MacBook Air M3', 28000000.00, 30, 'active', 8),
('Sony WH-1000XM5', 8500000.00, 100, 'active', 25),
('iPad Pro M2', 23000000.00, 20, 'active', 2),
('Apple Watch Series 9', 10500000.00, 60, 'inactive', 15),
('Logitech MX Master 3S', 2500000.00, 150, 'active', 45),	
('Dell XPS 13', 32000000.00, 15, 'active', 3),
('AirPods Pro 2', 5500000.00, 200, 'active', 80),
('Kindle Paperwhite 5', 3800000.00, 70, 'active', 12);

select * from Product order by sold_quantity desc limit 5;
select * from Product order by sold_quantity desc limit 5 offset 5;
select * from Product where price < 20000000 order by sold_quantity desc;

