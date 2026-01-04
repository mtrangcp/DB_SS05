create database ss05_k1;
use ss05_k1;
drop database ss05_k1;

create table Orders (
	order_id int primary key auto_increment,
    customer_id int not null,
    total_amount decimal(10,2) not null,
    order_date date not null,
    status enum('pending', 'completed', 'cancelled') default('pending'),
    
    constraint chb_01 check(total_amount > 0)
);

insert into Orders (customer_id, total_amount, order_date, status) values  
(101, 150.50, '2025-12-20', 'completed'),
(102, 2500.00, '2025-12-21', 'pending'),
(103, 45.00, '2025-12-22', 'cancelled'),
(101, 320.75, '2025-12-23', 'completed'),
(105, 1200.10, '2025-12-24', 'pending'),
(106, 89.99, '2025-12-25', 'completed'),
(102, 550.00, '2025-12-26', 'pending'),
(108, 12.50, '2025-12-27', 'cancelled'),
(109, 999.00, '2025-12-28', 'completed'),
(110, 210.30, '2025-12-29', 'pending');

select * from Orders where status <> 'cancelled';
select * from Orders order by  order_date desc limit 3;
select * from Orders order by  order_date desc limit 3 offset 3;
select * from Orders order by  order_date desc limit 3 offset 6;


