1) The company wants to find products whose price is greater than ₹10,000 and that have been ordered at least once.

select p.product_name , p.category ,p.price , count(o.order_id) as totle_orders
from products p
join orders o
on p.product_id = o.product_id
where p.price > 10000
and o.order_status = "Delivered"
group by p.product_name , p.category ,p.price
having count(o.order_id) >= 1
order by p.price desc;

2) The company wants to find customers who have spent more than ₹20,000 on Delivered orders.

select c.customer_id , c.customer_name , c.city ,  sum(o.quantity * p.price) as total_spent
from customers c
join orders o
on c.customer_id = o.customer_id
join products p
on o.product_id = p.product_id
where o.order_status = "Delivered"
group by c.customer_id , c.customer_name , c.city 
having sum(o.quantity * p.price) > 20000
order by sum(o.quantity * p.price) desc;
