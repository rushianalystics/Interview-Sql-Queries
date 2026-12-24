1) The company wants to calculate the total quantity of products sold in each category.

select p.category , sum(o.quantity) as total_qty_sold
from products p
join orders o
on p.product_id = o.product_id
where o.order_status = "Delivered"
group by p.category
order by total_qty_sold desc;

2) The company wants to find customers who have spent more than ₹30,000 on Delivered orders.

select c.customer_id , c.customer_name , sum(o.quantity * p.price) as total_spending
from customers c
join orders o
on c.customer_id = o.customer_id
join products p
on o.product_id = p.product_id
where order_status = "Delivered" 
group by c.customer_id , c.customer_name 
having sum(o.quantity * p.price) > 30000
order by total_spending desc;
