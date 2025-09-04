USE food_delivery_db;



#Delivery & Rider Performance Queries

# Query 1: Total Deliveries per Rider. 
# Use case: See who handles the most deliveries.

SELECT dr.name, COUNT(d.delivery_id) AS total_deliveries
FROM delivery_riders dr
JOIN deliveries d ON dr.rider_id = d.rider_id
GROUP BY dr.name
ORDER BY total_deliveries DESC;

#Query 2: Number of Failed Deliveries per Rider. 
#Use case: Identify riders with delivery issues.

SELECT dr.name, COUNT(d.delivery_id) AS failed_deliveries
FROM delivery_riders dr
JOIN deliveries d ON dr.rider_id = d.rider_id
WHERE d.status = 'Failed'
GROUP BY dr.name
ORDER BY failed_deliveries DESC;

#Query 3: Average Delivery Time per Rider (in minutes)
#Use case: Compare speed between riders.

SELECT dr.name, ROUND(AVG(TIME_TO_SEC(d.delivery_time)/60), 2) AS avg_delivery_time_min
FROM delivery_riders dr
JOIN deliveries d ON dr.rider_id = d.rider_id
GROUP BY dr.name
ORDER BY avg_delivery_time_min;

#Query 4: Total Deliveries by Status. 
#Use case: Delivery success/failure ratio.

SELECT status, COUNT(*) AS total_deliveries
FROM deliveries
GROUP BY status
ORDER BY total_deliveries DESC;
