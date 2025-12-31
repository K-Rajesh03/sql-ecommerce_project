create database ecommerce_project;
use ecommerce_project;
create table ecommerce(
order_id int,
order_date varchar(50),
customer varchar(100),
product varchar(100),
category varchar(60),
Quantity int,
price int,
region varchar(50)
);
select*from ecommerce;
-- To verify csv import --

select count(*) from ecommerce;
select*from ecommerce limit 50;

-- To check duplicates --
select count(distinct order_id)from ecommerce;

-- What is total revenue? --

select sum(quantity*price) as total_revenue
from ecommerce;

-- Revenue by category --

select category,
sum(quantity*price) as revenue 
from ecommerce
group by category
order by revenue desc;

-- Top 10 products by revenue --

select product,
sum(quantity*price) as revenue 
from ecommerce
group by product
order by revenue desc
LIMIT 10;

-- Top customers by spending--

select customer,
sum(quantity*price) as total_spent
from ecommerce
group by customer
order by total_spent desc;

-- Region-wise revenue --

select region,
sum(quantity*price) as revenue
from ecommerce
group by region
order by revenue desc;

-- Average order value --

select avg(order_total) as avg_order_value
from(
select order_id,
sum(quantity*price) as order_total
from ecommerce
group by order_id
) as t;


