USE food_delivery_db;


#Ratings & Reviews Analysis

# Query 1: Average Rating for Each Restaurant. 
#Use case: Measure public sentiment for each restaurant.

SELECT r.name, ROUND(AVG(rt.rating), 2) AS average_rating
FROM restaurants r
JOIN ratings rt ON r.restaurant_id = rt.restaurant_id
GROUP BY r.name
ORDER BY average_rating DESC;

#Query 2: Restaurants With More Than 5 Ratings. 
# Use case: See which restaurants are most reviewed.

SELECT r.name, COUNT(rt.rating_id) AS rating_count
FROM restaurants r
JOIN ratings rt ON r.restaurant_id = rt.restaurant_id
GROUP BY r.name
HAVING rating_count > 5
ORDER BY rating_count DESC;


#Query 3: 1-Star Ratings and Their Reviews. 
# Use case: Investigate critical feedback.

SELECT c.name AS customer_name, r.name AS restaurant_name, rt.review
FROM ratings rt
JOIN customers c ON rt.customer_id = c.customer_id
JOIN restaurants r ON rt.restaurant_id = r.restaurant_id
WHERE rt.rating = 1;


# Query 4: Average Rating by City (based on restaurant location. 
#Use case: Understand which cities have the happiest customers.

SELECT r.location AS city, ROUND(AVG(rt.rating), 2) AS avg_rating
FROM restaurants r
JOIN ratings rt ON r.restaurant_id = rt.restaurant_id
GROUP BY city
ORDER BY avg_rating DESC;
