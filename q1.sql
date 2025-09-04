-- Create database
CREATE DATABASE food_delivery_db;
USE food_delivery_db;

drop DATABASE food_delivery_db;

#TABLE - 1
#Table: customers
#column name : (customer_id,name,email,phone,address)

CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15),
    address TEXT
);

#TABLE - 2
#Table: restaurants 
#column name : (restaurant_id, name, location, rating)
CREATE TABLE restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    location VARCHAR(100),
    rating DECIMAL(2,1)
);

#TABLE - 3
#Table: food_items 
#column name : (item_id, restaurant_id,item_name, price)
#FOREIGN KEY :
#[restaurant_id] from TABLE - 2

CREATE TABLE food_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_id INT,
    item_name VARCHAR(100),
    price DECIMAL(10,2),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

#TABLE - 4
#Table: orders
#column name : (order_id, customer_id, order_time, delivery_address, status)
#FOREIGN KEY :
#[customer_id] from TABLE - 1

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    order_time DATETIME,
    delivery_address TEXT,
    status VARCHAR(30),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

#TABLE - 5
#Table: order_items
#column name : ( order_item_id, order_id, item_id, quantity)
#FOREIGN KEY : 
#[order_id] from TABLE - 4
#[item_id ] from TABLE - 3

CREATE TABLE order_items (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    item_id INT,
    quantity INT,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (item_id) REFERENCES food_items(item_id)
);

#TABLE - 6
#Table: delivery_riders
#column name : ( rider_id, name, phone)

CREATE TABLE delivery_riders (
    rider_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    phone VARCHAR(15)
);

#TABLE - 7
#Table: deliveries
#column name : (delivery_id, order_id, rider_id, delivery_time, status)
#FOREIGN KEY : 
#[order_id] from TABLE - 4
#[rider_id ] from TABLE - 6

CREATE TABLE deliveries (
    delivery_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    rider_id INT,
    delivery_time TIME,
    status VARCHAR(30),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (rider_id) REFERENCES delivery_riders(rider_id)
);

#TABLE - 8
#Table: ratings
#column name : (rating_id, customer_id, restaurant_id,rating, review)
#FOREIGN KEY : 
#[customer_id] from TABLE - 1
#[restaurant_id ] from TABLE - 2

CREATE TABLE ratings (
    rating_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    restaurant_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    review TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (restaurant_id) REFERENCES restaurants(restaurant_id)
);

#TABLE - 9
#Table: payments
#column name : (payment_id,order_id,payment_method,amount,payment_time)
#FOREIGN KEY : 
#[order_id] from TABLE - 4

CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT,
    payment_method VARCHAR(30),
    amount DECIMAL(10,2),
    payment_time DATETIME,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

select * from customers;
select * from restaurants;
select * from food_items;

select * from orders;
select * from order_items;
select * from delivery_riders;

select * from deliveries;
select * from ratings;
select * from payments;



drop table customers;
drop table restaurants;
drop table  food_items;
drop table  orders;
drop table  order_items;
drop table  delivery_riders;
drop table  deliveries;
drop table ratings;
drop table payments;
