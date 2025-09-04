USE food_delivery_db;


#Restaurant Performance Queries

#Query 1: Top 5 Highest Rated Restaurants.
#Use case: Highlight top-performing partners on the app.

SELECT name, rating
FROM restaurants
ORDER BY rating DESC
LIMIT 5;


# Query 2: Total Orders per Restaurant.
#Use case: Measure restaurant popularity.

SELECT r.name, COUNT(oi.order_id) AS total_orders
FROM restaurants r
JOIN food_items fi ON r.restaurant_id = fi.restaurant_id
JOIN order_items oi ON fi.item_id = oi.item_id
GROUP BY r.name
ORDER BY total_orders DESC;


#Query 3: Restaurants With Most Cancellations.
#Use case: Flag underperforming restaurants for review.

SELECT r.name, COUNT(o.order_id) AS cancelled_orders
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN food_items fi ON oi.item_id = fi.item_id
JOIN restaurants r ON fi.restaurant_id = r.restaurant_id
WHERE o.status = 'Cancelled'
GROUP BY r.name
ORDER BY cancelled_orders DESC
LIMIT 5;



#Query 4: Average Rating per Restaurant Based on Customer Feedback.
#Use case: Compare platform rating vs user reviews.

SELECT r.name, AVG(rt.rating) AS average_rating
FROM restaurants r
JOIN ratings rt ON r.restaurant_id = rt.restaurant_id
GROUP BY r.name
ORDER BY average_rating DESC;


