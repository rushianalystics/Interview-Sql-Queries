1) The company wants to find cities where the average customer age is greater than 25.

select city , avg(age) as avg_age , count(*) as total_customer
from customers 
group by city
having avg(age) > 25
order by avg(age) desc;

2) The company wants to find products that have been ordered more than 2 times, considering only Delivered orders.

select p.product_name , p.category , count(o.order_id) as total_orders , sum(o.quantity) as total_qty_sold
from products p
join orders o
on p.product_id = o.product_id
where o.order_status = "Delivered"
group by p.product_name , p.category 
having count(o.order_id) > 2
order by sum(o.quantity) desc;
