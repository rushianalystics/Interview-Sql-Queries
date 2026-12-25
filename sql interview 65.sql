1) Find the number of Delivered orders placed by customers from each city.

select c.city , count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
where o.order_status = 'Delivered'
group by c.city
having count(o.order_id) >= 3
order by count(o.order_id) desc;

2) The company wants to find the average price of products in each category.

select category , avg(price) as avg_price
from products
group by category
having avg(price) > 5000
order by avg(price) desc;

