1) The company wants to find the total number of orders and total quantity sold for each product.

select p.product_name , count(o.order_id) as total_number_of_orders , sum(o.quantity) as total_qty_sold
from products p
join orders o
on p.product_id = o.product_id
where o.order_status = "Delivered"
group by p.product_name
having sum(o.quantity) > 3
order by total_qty_sold desc;

2) The company wants to find customers who have placed orders using UPI payment mode.

select c.customer_id , c.customer_name , count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
where o.order_status = "Delivered"
and o.payment_mode = "UPI"
group by c.customer_id , c.customer_name 
having count(o.order_id) >= 2
order by total_orders desc;

