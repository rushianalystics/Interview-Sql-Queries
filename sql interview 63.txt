1) The company wants to find the most popular product in each category based on the number of Delivered orders.

select category , product_name , number_of_orders
from (select p.category , p.product_name , count(o.order_id) as number_of_orders,
dense_rank()over(partition by p.category order by count(o.order_id) desc) as rnk
from products p
join orders o
on p.product_id = o.product_id
WHERE o.order_status = 'Delivered'
GROUP BY p.category, p.product_name
) A
where rnk = 1;

2) The company wants to identify customers who placed a Delivered order in 2024 but did not place any Delivered order after June 2024.

SELECT
    c.customer_id,
    c.customer_name
FROM customers c
WHERE EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
      AND o.order_status = 'Delivered'
      AND o.order_date >= '2024-01-01'
      AND o.order_date <= '2024-12-31'
)
AND NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.customer_id
      AND o.order_status = 'Delivered'
      AND o.order_date > '2024-06-30'
      AND o.order_date <= '2024-12-31'
);
