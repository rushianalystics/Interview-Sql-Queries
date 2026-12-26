1) The company wants to find customers who have placed exactly 2 Delivered orders.

select c.customer_id , c.customer_name , count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
where o.order_status = "Delivered"
group by c.customer_id , c.customer_name
having count(o.order_id) = 2;

2) The company wants to find products priced higher than the average price of all products.

select product_name , price
from products
where price > (select avg(price) from products);
