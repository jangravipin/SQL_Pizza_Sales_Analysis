-- Analyze the cumulative revenue generated over time.

SELECT date, SUM(revenue) OVER(order by date) AS cumulative_revenue
FROM
(SELECT orders.date, SUM(order_details.quantity * pizzas.price) AS revenue
FROM order_details
JOIN pizzas
ON order_details.pizza_id = pizzas.pizza_id
JOIN orders
ON orders.order_id = order_details.order_id
GROUP BY orders.date) AS sales;