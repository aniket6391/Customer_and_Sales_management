create database shop_db;
use shop_db;

create table customers(
customer_id int primary key,
customer_name varchar(40),
city varchar(30)
);

insert into customers values
(1,'Aman','Jalandhar'),
(2,'Priya','Ludhiana'),
(3,'Rahul','Amritsar'),
(4,'Naman','Delhi'),
(5,'Karan','Noida');

select*from customers;

create table sales(
sales_id int primary key,
customer_id int,
product varchar(50),
amount decimal(10,2),
sales_date date,
foreign key(customer_id)references customers(customer_id)
);

insert into sales values
(101, 1, 'Laptop', 55000, '2026-12-01'),
(102, 2, 'Mouse', 800, '2026-12-02'),
(103, 1, 'Keyboard', 1500, '2026-12-03'),
(104, 3, 'Laptop', 52000, '2026-12-04'),
(105, 4, 'Headphones', 2500, '2026-12-05'),
(106, 2, 'Monitor', 12000, '2026-12-06'),
(107, 5, 'Mouse', 750, '2026-12-07'),
(108, 4, 'Keyboard', 1800, '2026-12-08');

select*from sales;

--Filter(where)
select*from sales
where amount>5000;

--Order By - sort records
select*from sales
order by amount desc;

--Group by- calculate product-wise sales
select product, sum(amount) as total_sales
from sales
group by product;

--join  both tables
select
customers.customer_name,customers.city,
sales.product,sales.amount
from customers
inner join sales
on customers.customer_id=sales.customer_id;


--Business insights
/*
1. Laptop generates the highest revenue.
2. Mouse has the lowest transaction value.
3. WHERE helps identify high-value sales.
4. ORDER BY helps identify the most expensive transactions.
5. GROUP BY calculates total sales for each product.
6. JOIN connects customer information with their purchases.
*/
