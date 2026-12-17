1) The company wants to calculate the monthly revenue generated from Delivered orders.

select date_format(o.order_date , '%Y-%m') as order_month,
sum(o.quantity*p.price) as total_revenue
from orders o
join products p
on o.product_id = p.product_id
where o.order_status = 'Delivered'
group by order_month
order by order_month asc;

2) The company wants to find customers whose total spending is greater than the average spending of all customers.

WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.quantity * p.price) AS total_spending
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN products p ON o.product_id = p.product_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_spending
WHERE total_spending > (
    SELECT AVG(total_spending)
    FROM customer_spending
);
