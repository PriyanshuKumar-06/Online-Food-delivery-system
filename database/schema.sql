DROP DATABASE IF EXISTS food_delivery;
CREATE DATABASE food_delivery;
USE food_delivery;

CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE Addresses (
    address_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    street VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    pincode VARCHAR(20) NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

CREATE TABLE Restaurants (
    restaurant_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    cuisine_type VARCHAR(100),
    rating DECIMAL(3,2) DEFAULT 0.00,
    area VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE Dishes (
    dish_id INT AUTO_INCREMENT PRIMARY KEY,
    restaurant_id INT NOT NULL,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    category VARCHAR(100),
    is_veg BOOLEAN DEFAULT FALSE,
    is_available BOOLEAN DEFAULT TRUE,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id) ON DELETE CASCADE
);

CREATE TABLE Orders (
    order_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    address_id INT NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status ENUM('Pending', 'Preparing', 'Out for Delivery', 'Delivered', 'Cancelled') DEFAULT 'Pending',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id),
    FOREIGN KEY (address_id) REFERENCES Addresses(address_id)
);

CREATE TABLE Order_Items (
    item_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    dish_id INT NOT NULL,
    quantity INT NOT NULL,
    price_at_order DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (dish_id) REFERENCES Dishes(dish_id)
);

CREATE TABLE Payments (
    payment_id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    method ENUM('COD', 'Credit Card', 'UPI', 'Net Banking') NOT NULL,
    status ENUM('Pending', 'Completed', 'Failed', 'Refunded') DEFAULT 'Pending',
    amount DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES Orders(order_id) ON DELETE CASCADE
);

CREATE TABLE Reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    restaurant_id INT NOT NULL,
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    comment TEXT,
    reviewed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(restaurant_id) ON DELETE CASCADE
);

-- PRELOAD DATA (Dummy Data)
INSERT INTO Users (name, email, password, phone) VALUES 
('Alice Smith', 'alice@example.com', '$2b$10$wE/.z27z0.y2KikcOH90PeyD6d5m6XQ2Gz.rNclP60a7Z.s7bZJgG', '1234567890'),
('Bob Johnson', 'bob@example.com', '$2b$10$wE/.z27z0.y2KikcOH90PeyD6d5m6XQ2Gz.rNclP60a7Z.s7bZJgG', '0987654321');

INSERT INTO Addresses (user_id, street, city, pincode) VALUES
(1, '123 Main St', 'New York', '10001'),
(2, '456 Elm St', 'Los Angeles', '90001');

-- 1. Haldiram's
INSERT INTO Restaurants (name, cuisine_type, rating, area) VALUES ('Haldiram''s', 'North Indian', 4.6, 'Connaught Place');
-- 2. Bikanervala
INSERT INTO Restaurants (name, cuisine_type, rating, area) VALUES ('Bikanervala', 'Street Food', 4.4, 'Karol Bagh');
-- 3. Saravana Bhavan
INSERT INTO Restaurants (name, cuisine_type, rating, area) VALUES ('Saravana Bhavan', 'South Indian', 4.7, 'Janpath');
-- 4. Barbeque Nation
INSERT INTO Restaurants (name, cuisine_type, rating, area) VALUES ('Barbeque Nation', 'North Indian', 4.5, 'Sushant Lok');
-- 5. Wow! Momo
INSERT INTO Restaurants (name, cuisine_type, rating, area) VALUES ('Wow! Momo', 'Tibetan', 4.3, 'Sector 18');
-- 6. Domino''s Pizza
INSERT INTO Restaurants (name, cuisine_type, rating, area) VALUES ('Domino''s Pizza', 'Italian', 4.1, 'Lajpat Nagar');
-- 7. McDonald''s
INSERT INTO Restaurants (name, cuisine_type, rating, area) VALUES ('McDonald''s', 'American', 4.3, 'Select Citywalk');
-- 8. KFC
INSERT INTO Restaurants (name, cuisine_type, rating, area) VALUES ('KFC', 'American', 4.2, 'Cyber Hub');
-- 9. Pizza Hut
INSERT INTO Restaurants (name, cuisine_type, rating, area) VALUES ('Pizza Hut', 'Italian', 4.0, 'Vasant Kunj');
-- 10. Subway
INSERT INTO Restaurants (name, cuisine_type, rating, area) VALUES ('Subway', 'Healthy Food', 4.4, 'Hauz Khas');

INSERT INTO Dishes (restaurant_id, name, price, category, is_veg) VALUES
-- Haldiram's (pure veg)
(1, 'Raj Kachori', 140.00, 'Street Food', TRUE),
(1, 'Chole Bhature', 180.00, 'Main Course', TRUE),
(1, 'Paneer Tikka', 250.00, 'Appetizer', TRUE),
(1, 'Masala Dosa', 160.00, 'South Indian', TRUE),
(1, 'Rasgulla (2 pcs)', 60.00, 'Dessert', TRUE),
(1, 'Aloo Tikki Chaat', 120.00, 'Street Food', TRUE),
(1, 'Dal Makhani', 220.00, 'Main Course', TRUE),
(1, 'Kaju Katli (250g)', 350.00, 'Dessert', TRUE),
(1, 'Pav Bhaji', 150.00, 'Street Food', TRUE),
(1, 'Sweet Lassi', 80.00, 'Beverage', TRUE),

-- Bikanervala (pure veg)
(2, 'Pani Puri (10 pcs)', 60.00, 'Street Food', TRUE),
(2, 'Deluxe Thali', 350.00, 'Main Course', TRUE),
(2, 'Dhokla (200g)', 90.00, 'Appetizer', TRUE),
(2, 'Veg Hakka Noodles', 180.00, 'Chinese', TRUE),
(2, 'Gulab Jamun (2 pcs)', 70.00, 'Dessert', TRUE),
(2, 'Papdi Chaat', 110.00, 'Street Food', TRUE),
(2, 'Kadhai Paneer', 260.00, 'Main Course', TRUE),
(2, 'Mixed Veg Kulcha', 85.00, 'Bread', TRUE),
(2, 'Sponge Rasgulla (2 pcs)', 50.00, 'Dessert', TRUE),
(2, 'Cold Coffee', 120.00, 'Beverage', TRUE),

-- Saravana Bhavan (pure veg)
(3, 'Idli (2 pcs)', 60.00, 'South Indian', TRUE),
(3, 'Medu Vada (2 pcs)', 75.00, 'South Indian', TRUE),
(3, 'Onion Rava Dosa', 140.00, 'South Indian', TRUE),
(3, 'Ghee Roast Dosa', 160.00, 'South Indian', TRUE),
(3, 'South Indian Meals', 220.00, 'Main Course', TRUE),
(3, 'Pongal', 90.00, 'South Indian', TRUE),
(3, 'Filter Coffee', 45.00, 'Beverage', TRUE),
(3, 'Mysore Pak', 85.00, 'Dessert', TRUE),
(3, 'Uttapam', 130.00, 'South Indian', TRUE),
(3, 'Tomato Bath', 100.00, 'South Indian', TRUE),

-- Barbeque Nation
(4, 'Non-Veg Buffet', 899.00, 'Premium', FALSE),
(4, 'Veg Buffet', 799.00, 'Premium', TRUE),
(4, 'Chicken Tikka Biryani', 320.00, 'Main Course', FALSE),
(4, 'Mutton Seekh Kebab', 420.00, 'Appetizer', FALSE),
(4, 'Cajun Spiced Potatoes', 220.00, 'Appetizer', TRUE),
(4, 'Tandoori Prawns', 550.00, 'Appetizer', FALSE),
(4, 'Paneer Butter Masala', 280.00, 'Main Course', TRUE),
(4, 'Butter Chicken', 340.00, 'Main Course', FALSE),
(4, 'Crispy Corn', 180.00, 'Appetizer', TRUE),
(4, 'Chocolate Brownie', 150.00, 'Dessert', TRUE),

-- Wow! Momo
(5, 'Veg Darjeeling Pan Fried Momo', 140.00, 'Appetizer', TRUE),
(5, 'Chicken Fried Momo', 160.00, 'Appetizer', FALSE),
(5, 'Chicken Cheese Momo', 190.00, 'Appetizer', FALSE),
(5, 'Veg Moburg', 90.00, 'Main Course', TRUE),
(5, 'Chicken Moburg', 110.00, 'Main Course', FALSE),
(5, 'Chicken Thukpa', 170.00, 'Main Course', FALSE),
(5, 'Veg Hakka Noodles with Momo', 210.00, 'Combo', TRUE),
(5, 'Chocolate Momo (Dessert)', 120.00, 'Dessert', TRUE),
(5, 'Spicy Chicken Momo', 180.00, 'Appetizer', FALSE),
(5, 'Diet Cola', 60.00, 'Beverage', TRUE),

-- Domino's Pizza
(6, 'Margherita Pizza (Regular)', 129.00, 'Main Course', TRUE),
(6, 'Farmhouse Pizza (Medium)', 459.00, 'Main Course', TRUE),
(6, 'Pepper Barbecue Chicken', 499.00, 'Main Course', FALSE),
(6, 'Chicken Golden Delight', 529.00, 'Main Course', FALSE),
(6, 'Peppy Paneer (Medium)', 459.00, 'Main Course', TRUE),
(6, 'Garlic Breadsticks', 119.00, 'Appetizer', TRUE),
(6, 'Stuffed Garlic Bread', 169.00, 'Appetizer', TRUE),
(6, 'Choco Lava Cake', 109.00, 'Dessert', TRUE),
(6, 'Zingy Parcel Veg', 55.00, 'Appetizer', TRUE),
(6, 'Roasted Chicken Wings', 189.00, 'Appetizer', FALSE),

-- McDonald's
(7, 'McAloo Tikki Burger', 55.00, 'Main Course', TRUE),
(7, 'McVeggie Burger', 115.00, 'Main Course', TRUE),
(7, 'McSpicy Chicken Burger', 190.00, 'Main Course', FALSE),
(7, 'Chicken Maharaja Mac', 245.00, 'Main Course', FALSE),
(7, 'Veg Maharaja Mac', 230.00, 'Main Course', TRUE),
(7, 'French Fries (Large)', 120.00, 'Side', TRUE),
(7, 'Chicken McNuggets (6 pcs)', 155.00, 'Appetizer', FALSE),
(7, 'McFlurry Oreo', 105.00, 'Dessert', TRUE),
(7, 'Coke (Medium)', 75.00, 'Beverage', TRUE),
(7, 'Aloo Wrap', 90.00, 'Main Course', TRUE),

-- KFC
(8, 'Hot & Crispy Chicken (4 pcs)', 450.00, 'Main Course', FALSE),
(8, 'Chicken Zinger Burger', 190.00, 'Main Course', FALSE),
(8, 'Veg Zinger Burger', 180.00, 'Main Course', TRUE),
(8, 'KFC Chicken Popcorn', 130.00, 'Appetizer', FALSE),
(8, 'Chicken Strips (3 pcs)', 160.00, 'Appetizer', FALSE),
(8, 'Smoky Red Chicken (2 pcs)', 250.00, 'Main Course', FALSE),
(8, 'Chicken Bucket (8 pcs)', 850.00, 'Premium', FALSE),
(8, 'Fries (Medium)', 110.00, 'Side', TRUE),
(8, 'Choco Mud Pie', 120.00, 'Dessert', TRUE),
(8, 'Krushers Frappe', 150.00, 'Beverage', TRUE),

-- Pizza Hut
(9, 'Tandoori Paneer Pizza (Medium)', 480.00, 'Main Course', TRUE),
(9, 'Veggie Supreme (Medium)', 520.00, 'Main Course', TRUE),
(9, 'Chicken Supreme Pizza', 560.00, 'Main Course', FALSE),
(9, 'Chicken Tikka Pizza', 540.00, 'Main Course', FALSE),
(9, 'Margherita (Personal)', 130.00, 'Main Course', TRUE),
(9, 'Garlic Bread Spicy Supreme', 150.00, 'Appetizer', TRUE),
(9, 'Potato Wedges', 110.00, 'Side', TRUE),
(9, 'Penne Pasta in White Sauce', 220.00, 'Main Course', TRUE),
(9, 'Red Velvet Volcano', 140.00, 'Dessert', TRUE),
(9, 'Pepsi (500ml)', 60.00, 'Beverage', TRUE),

-- Subway
(10, 'Paneer Tikka Sub (15 cm)', 180.00, 'Healthy Food', TRUE),
(10, 'Veggie Delight Sub (15 cm)', 150.00, 'Healthy Food', TRUE),
(10, 'Aloo Patty Sub (15 cm)', 160.00, 'Healthy Food', TRUE),
(10, 'Chicken Teriyaki Sub', 210.00, 'Healthy Food', FALSE),
(10, 'Roasted Chicken Sub', 200.00, 'Healthy Food', FALSE),
(10, 'Tuna Sub (15 cm)', 240.00, 'Healthy Food', FALSE),
(10, 'Veggie Patty Salad', 220.00, 'Healthy Food', TRUE),
(10, 'Chicken Tikka Salad', 260.00, 'Healthy Food', FALSE),
(10, 'Oatmeal Raisin Cookie', 45.00, 'Dessert', TRUE),
(10, 'Subway Beverage', 60.00, 'Beverage', TRUE);

INSERT INTO Orders (user_id, restaurant_id, address_id, total_amount, status) VALUES
(1, 1, 1, 17.98, 'Delivered'),
(2, 3, 2, 21.97, 'Delivered');

INSERT INTO Order_Items (order_id, dish_id, quantity, price_at_order) VALUES
(1, 1, 1, 12.99),
(1, 3, 1, 4.99),
(2, 11, 1, 14.99),
(2, 13, 1, 2.99),
(2, 15, 1, 3.99);

INSERT INTO Payments (order_id, method, status, amount) VALUES
(1, 'Credit Card', 'Completed', 17.98),
(2, 'COD', 'Pending', 21.97);

INSERT INTO Reviews (user_id, restaurant_id, rating, comment) VALUES
(1, 1, 5, 'Great pizza, fast delivery!'),
(2, 3, 4, 'Tasty food but a bit spicy.');

-- NAMED SQL QUERIES (Demonstrating DBMS concepts)
-- 1. INNER JOIN — order history with restaurant and dish names
/*
SELECT o.order_id, r.name as restaurant_name, d.name as dish_name, oi.quantity, oi.price_at_order 
FROM Orders o 
INNER JOIN Restaurants r ON o.restaurant_id = r.restaurant_id 
INNER JOIN Order_Items oi ON o.order_id = oi.order_id 
INNER JOIN Dishes d ON oi.dish_id = d.dish_id 
WHERE o.user_id = 1;
*/

-- 2. GROUP BY — total orders per restaurant
/*
SELECT restaurant_id, COUNT(*) as total_orders 
FROM Orders 
GROUP BY restaurant_id;
*/

-- 3. AVG() — average rating per restaurant
/*
SELECT restaurant_id, AVG(rating) as avg_rating 
FROM Reviews 
GROUP BY restaurant_id;
*/

-- 4. HAVING — restaurants with more than 1 order
/*
SELECT restaurant_id, COUNT(*) as total_orders 
FROM Orders 
GROUP BY restaurant_id 
HAVING COUNT(*) > 1;
*/

-- 5. Subquery — users who have placed at least one order
/*
SELECT name, email 
FROM Users 
WHERE user_id IN (SELECT DISTINCT user_id FROM Orders);
*/
