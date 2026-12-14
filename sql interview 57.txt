1) Find the total number of orders for each product category.

select p.category , count(o.order_id) as total_orders
from products p
join orders o
on p.product_id = o.product_id
where order_status = "Delivered"
group by p.category
order by total_orders desc;

2) The company wants to find the second-highest priced product.

select product_name , price
from products
where price = (select distinct price
               from products
               order by price desc
               limit 1 offset 1);

3) Find customers who have placed orders using more than one payment mode.

select c.customer_id , c.customer_name , count(distinct o.payment_mode) as total_mayment_modes
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id , c.customer_name
having total_mayment_modes > 1;

4) The company wants to identify products that have never been ordered.

select p.product_id , p.product_name , p.category
from products p
left join orders o
on p.product_id = o.product_id
where o.product_id is null;

5) The company wants to find the top 3 customers based on their total spending.

select c.customer_id , c.customer_name , sum(p.price * o.quantity) as total_spending
from customers c
join orders o
on c.customer_id = o.customer_id
join products p
on p.product_id = o.product_id
where o.order_status = 'Delivered'
group by c.customer_id , c.customer_name 
order by total_spending desc
limit 3;

