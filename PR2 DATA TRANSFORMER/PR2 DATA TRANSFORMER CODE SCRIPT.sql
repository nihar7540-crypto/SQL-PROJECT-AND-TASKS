create database data_transformer;
use data_transformer;
create table customers(
    customer_id int primary key,
    full_name varchar(20),
    last_name varchar(20),
    email varchar(50),
    registration_date date
);
create table orders(
    order_id int primary key,
    customer_id int,
    order_date date,
    total_amount decimal(10,2),
    foreign key (customer_id) references customers(customer_id)
);
create table employees(
    employee_id int primary key,
    first_name varchar(10),
    last_name varchar(20),
    department varchar(50),
    hired_date date,
    salary decimal(10,2)
);
show tables;

insert into customers values (1,'john','doe','  john.doe@email.com  ','2022-03-15'),
(2,'jane','smith','jane.smith@gmail.com','2021-11-02'),
(3,'mukesh','ambani','ambani@gmail.com','2023-01-10'),
(4,'tarak','mehta','mehta@gmail.com','2023-05-20'),
(5,'kabir','singh','kabir@gmail.com','2024-02-14');
select * from customers;
insert into orders (order_id,customer_id,order_date,total_amount) values(101,1,'2023-07-01',150.50),
(102,2,'2023-07-03',200.75),
(103,1,'2024-08-10',1200.00),
(104,3,'2024-09-15',650.00),
(105,null,'2024-10-05',400.00);

insert into employees (employee_id,first_name,last_name,department,hired_date,salary) values (1,'mark','johnson','sales','2020-01-15',50000.00),
(2,'susan','lee','hr','2021-03-20',55000.00),
(3,'rahul','mehta','it','2019-06-10',72000.00),
(4,'neha','joshi','sales','2022-02-01',42000.00),
(5,'dev','rao','finance','2021-08-25',60000.00);

select * from employees;
select * from orders;
select* from employees;

select orders.order_id,customers.full_name,customers.last_name,orders.total_amount
from orders
inner join customers on orders.customer_id= customers.customer_id;

select customers.customer_id,customers.full_name,customers.last_name,orders.order_id,orders.total_amount
from customers
left join orders on customers.customer_id =orders.customer_id;

select orders.order_id,orders.order_date,orders.total_amount,customers.customer_id,customers.full_name
from orders
right join customers on orders.customer_id= customers.customer_id;

select customers.customer_id,customers.first_name,orders.order_id,orders.total_amount
from customers
left join orders on customers.customer_id =orders.customer_id
union
select customers.customerid,customers.firstname,orders.orderid,orders.totalamount
from customers
right join orders on customers.customerid= orders.customerid;

select customer_id,full_name,last_name
from customers
where customer_id in (
    select customer_id
    from orders
    where total_amount>(select avg(total_amount) from orders)
);

select employee_id,first_name,last_name,salary
from employees
where salary >(select avg(salary) from employees);

select order_id,year(order_date) as yr,month(order_date) as mnth
from orders;

select order_id,order_date,datediff(curdate(),order_date) as days_diff
from orders;

select order_id,date_format(order_date,'%d-%b-%Y') as formatted_date
from orders;

select customer_id,concat(full_name,' ',last_name) as full_name
from customers;

select customer_id,full_name,replace(full_name,'john','jonathan') as updated_firstname
from customers;

select customer_id,upper(full_name) as upper_first,lower(last_name) as lower_last
from customers;

select customer_id,email,trim(email) as clean_email
from customers;

select order_id,order_date,total_amount,
sum(total_amount) over (order by order_id) as running_total
from orders;

select order_id,customer_id,total_amount,
rank() over (order by total_amount desc) as order_rank
from orders;

select order_id,total_amount,
case
    when total_amount> 1000 then '10% off' when total_amount> 500 then '5% off' else 'no discount'
end as discount_label
from orders;

select employee_id,first_name,salary,
case
    when salary >= 65000 then 'high' when salary >= 50000 then 'medium' else 'low'
end as salary_category
from employees;