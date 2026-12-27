1) The company wants to find the customer who placed the highest number of Delivered orders.

select customer_id , customer_name ,  number_of_delivery_orders as total_orders
from (select c.customer_id , c.customer_name , count(o.order_id) as number_of_delivery_orders ,
dense_rank()over(order by count(o.order_id) desc) as rnk
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id , c.customer_name
) A
where rnk = 1;

2) The company wants to find customers who have never placed a Cancelled order.

SELECT c.customer_id, c.customer_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
AND o.order_status = 'Cancelled'
WHERE o.order_id IS NULL;
