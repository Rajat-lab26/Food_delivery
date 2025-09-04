USE food_delivery_db;


#Order & Revenue Analysis Queries.

#Query 1: Daily Order Count. 
#Use case: Know how many orders came in each day.

SELECT DATE(order_time) AS order_date, COUNT(*) AS total_orders
FROM orders
GROUP BY DATE(order_time)
ORDER BY order_date;

# Query 2: Daily Revenue (Based on Payments)
# Use case: See revenue trend. 

SELECT DATE(payment_time) AS date, SUM(amount) AS total_revenue
FROM payments
GROUP BY DATE(payment_time)
ORDER BY date;

#Query 3: Total Revenue by Payment Method. 
#Use case: Know which payment method is most used.

SELECT payment_method, SUM(amount) AS total_revenue
FROM payments
GROUP BY payment_method
ORDER BY total_revenue DESC;

#Query 4: Total Orders by Status. 
#Use case: Analyze success vs failed/cancelled orders.

SELECT status, COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

#Query 5: Average Order Value. 
#Use case: Understand typical order spending.

SELECT ROUND(AVG(amount), 2) AS average_order_value
FROM payments;


