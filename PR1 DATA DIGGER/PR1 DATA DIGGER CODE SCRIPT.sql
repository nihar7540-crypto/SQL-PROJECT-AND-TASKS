create database data_digger;
use data_digger;
create table customer(
    customer_id int primary key,
    name varchar(20),
    email varchar(50),
    address varchar(200));
create table orders(
    order_id int primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    foreign key (customer_id) references customer(customer_id));
create table products(
    product_id int primary key,
    product_name varchar(20),
    price decimal(10,2),
    stock int);
create table order_details(
    orderdetail_id int primary key,
    order_id int,
    product_id int,
    quantity int,
    subtotal decimal(10,2),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id));
show tables;

insert into customer(customer_id,name,email,address) values 
(1,'Rohan','rohan@gail.com','ahmedabad'),
(2,'Khushboo','khushboo@gmail.com','gandhinagar'),
(3,'Paarth','paarth@gmail.com','meerut'),
(4,'Nihar','nihar@gmail.com','surendranagar'),
(5,'Dushyant','dushyant@gmail.com','indore');

insert into orders (order_id,customer_id,order_date,total_amount) values 
(1,1,'2026-12-01',1500.00),
(2,1,'2026-11-20',800.00),
(3,2,'2026-10-01',2200.00),
(4,3,'2026-12-05',600.00),
(5,4,'2026-11-15',1200.00);

insert into products (product_id,product_name,price,stock) values
(1,'mouse',450.00,20),
(2,'keyboard',1200.00,15),
(3,'headphones',1800.00,0),
(4,'pendrive',650.00,30),
(5,'monitor',8500.00,8);

insert into order_details (orderdetail_id,order_id,product_id,quantity,subtotal) values
(1,1,1,2,900.00),
(2,1,4,1,650.00),
(3,2,2,1,1200.00),
(4,3,3,1,1800.00),
(5,4,1,1,450.00);
select* from customer;
select* from orders;
select* from products;
select* from order_details;

update customer
set address ='surat'
where customer_id= 2;
select* from customer where customer_id =2;

insert into customer values (6,'Jethalal Champaklal Gada','jethiya@gmail.com','kachch');
delete from customer
where customer_id= 6;
select * from customer;

select *
from customer
where name ='Nihar';

select *
from orders
where customer_id =1;

update orders
set total_amount= 1650.00
where order_id =1;
select* from orders where order_id= 1;

insert into orders values (6,5,'2026-12-02',500.00);
delete from orders
where order_id= 6;
select * from orders;

select *
from orders
where order_date>=date_sub(curdate(),interval 30 day);


select max(total_amount) as highest_order,min(total_amount) as lowest_order,avg(total_amount) as avg_order
from orders;

select *
from products
order by price desc;

update products
set price =500.00
where product_id= 1;
select * from products where product_id =1;

delete from products
where stock =0;
select * from products;

select *
from products
where price between 500 and 2000;

select max(price) as expensive,min(price) as cheapest
from products;

select *
from order_details
where order_id= 1;

select sum(subtotal) as total_revenue
from order_details;

select product_id,sum(quantity) as total_qty
from order_details
group by product_id
order by total_qty desc
limit 3;

select count(*) as times_sold
from order_details
where product_id =1;