1) The company wants to find customers who have purchased products from more than one category.

select c.customer_name , c.city , count(distinct p.category) as total_category
from customers c
join orders o
on c.customer_id = o.customer_id
join products p
on o.product_id = p.product_id
where o.order_status = "Delivered"
group by c.customer_name , c.city 
having  count(distinct p.category) > 1
order by total_category desc;

2) The company wants to find customers who have placed orders using more than one payment mode.

select c.customer_name , c.city , count(distinct(o.payment_mode)) as total_payment_orders
from customers c
join orders o
on c.customer_id = o.customer_id
where o.order_status = "Delivered"
group by c.customer_name , c.city
having total_payment_orders > 1
order by total_payment_orders desc;

