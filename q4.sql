USE food_delivery_db;


#Customer Insights Queries:


#Query 1: Top 5 Customers by Total Spending
#Use case: Find VIP customers to offer loyalty rewards.

SELECT c.name, SUM(p.amount) AS total_spent
FROM payments p
JOIN orders o ON p.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 5;

#Query 2: Customers with the Most Orders.
#Use case: Identify high-frequency app users.

SELECT c.name, COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_orders DESC
LIMIT 5;

# Query 3: Customers Who Rated More Than 1 Restaurant
# Use case: Find active reviewers on the platform.

SELECT c.name, COUNT(r.rating_id) AS total_reviews
FROM customers c
JOIN ratings r ON c.customer_id = r.customer_id
GROUP BY c.name
HAVING total_reviews > 1
ORDER BY total_reviews DESC;


# Query 4: Customers Who Gave 1-Star Ratings.
# Use case: Investigate low satisfaction cases.

SELECT c.name, r.restaurant_id, r.rating
FROM ratings r
JOIN customers c ON r.customer_id = c.customer_id
WHERE r.rating = 1;


# Query 5: Cities with the Most Customers.
# Use case: Know where most users are located.

SELECT SUBSTRING_INDEX(address, ',', -1) AS city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
ORDER BY customer_count DESC;

