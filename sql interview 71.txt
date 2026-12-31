1) The company wants to identify product categories that generated more than ₹50,000 in revenue from Delivered orders.

select p.category , sum(o.quantity) as total_qty_sold , sum(o.quantity * p.price) as total_revenue
from products p
join orders o
on p.product_id = o.product_id
where o.order_status = "Delivered"
group by p.category
having total_revenue > 50000
order by total_revenue desc;

2) The company wants to find customers who have placed more than 2 orders, regardless of order status.

select c.customer_name , c.city , count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_name , c.city
having total_orders > 2
order by total_orders desc;
