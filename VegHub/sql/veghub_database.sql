-- Create Database if not exists
CREATE DATABASE IF NOT EXISTS VegHub;
USE VegHub;

-- 1. Users Table
CREATE TABLE IF NOT EXISTS Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    Username VARCHAR(100) NOT NULL,
    Password VARCHAR(255) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    Phone VARCHAR(15),
    Address TEXT,
    Role VARCHAR(20) DEFAULT 'CUSTOMER',
    CreatedDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    LastLoginDate TIMESTAMP NULL ON UPDATE CURRENT_TIMESTAMP
);

-- 2. Restaurant Table
CREATE TABLE IF NOT EXISTS Restaurant (
    RestaurantID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    Phone VARCHAR(15),
    CuisineType VARCHAR(100),
    DeliveryTime VARCHAR(50),
    AdminUserID INT,
    Rating DOUBLE DEFAULT 0.0,
    IsActive BOOLEAN DEFAULT TRUE,
    ImagePath VARCHAR(255)
);

-- 3. Menu Table
CREATE TABLE IF NOT EXISTS Menu (
    MenuID INT AUTO_INCREMENT PRIMARY KEY,
    RestaurantID INT,
    ItemName VARCHAR(100) NOT NULL,
    Description TEXT,
    Price DOUBLE NOT NULL,
    IsAvailable BOOLEAN DEFAULT TRUE,
    Rating DOUBLE DEFAULT 0.0,
    ImagePath VARCHAR(255),
    FOREIGN KEY (RestaurantID) REFERENCES Restaurant(RestaurantID) ON DELETE CASCADE
);

-- 4. Cart Table
CREATE TABLE IF NOT EXISTS Cart (
    CartID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    MenuID INT NOT NULL,
    Quantity INT DEFAULT 1,
    DateAdded TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (MenuID) REFERENCES Menu(MenuID) ON DELETE CASCADE
);

-- 5. Orders Table
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    TotalAmount DOUBLE NOT NULL,
    DeliveryAddress TEXT NOT NULL,
    PaymentMethod VARCHAR(50) NOT NULL,
    OrderStatus VARCHAR(20) DEFAULT 'Pending',
    OrderDate TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 6. OrderItems Table
CREATE TABLE IF NOT EXISTS OrderItems (
    OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
    OrderID INT NOT NULL,
    MenuID INT NOT NULL,
    Quantity INT NOT NULL,
    Price DOUBLE NOT NULL,
    ItemName VARCHAR(100) NOT NULL,
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID) ON DELETE CASCADE,
    FOREIGN KEY (MenuID) REFERENCES Menu(MenuID) ON DELETE CASCADE
);

-- Insert Sample Users
INSERT INTO Users (Username, Password, Email, Phone, Address, Role)
VALUES ('Sreevidya', 'password123', 'sreevidya@gmail.com', '9876543210', 'Hyderabad', 'CUSTOMER')
ON DUPLICATE KEY UPDATE UserID=UserID;

-- Insert Sample Restaurants
INSERT INTO Restaurant (Name, Address, Phone, CuisineType, DeliveryTime, AdminUserID, Rating, IsActive, ImagePath) VALUES
('Saravana Bhavan', 'Connaught Place, New Delhi', '9999999901', 'South Indian', '30 mins', 1, 4.5, TRUE, 'images/saravana_bhavan.png'),
('Udupi Grand', 'Indiranagar, Bangalore', '9999999902', 'South Indian, North Indian', '25 mins', 1, 4.2, TRUE, 'images/udupi_grand.png'),
('Adyar Ananda Bhavan (A2B)', 'Adyar, Chennai', '9999999903', 'Sweets & Snacks, South Indian', '35 mins', 1, 4.4, TRUE, 'images/a2b.png'),
('Sagar Ratna', 'Sector 17, Chandigarh', '9999999904', 'Pure Vegetarian, Chinese', '40 mins', 1, 4.3, TRUE, 'images/sagar_ratna.png'),
('Minerva Coffee House', 'Himayatnagar, Hyderabad', '9999999905', 'South Indian, Tiffins', '20 mins', 1, 4.6, TRUE, 'images/minerva.png'),
('Chutneys', 'Banjara Hills, Hyderabad', '9999999906', 'South Indian, Andhra Thali', '30 mins', 1, 4.7, TRUE, 'images/chutneys.png');

-- Insert Sample Menus for Restaurants
-- Assuming RestaurantID starts from 1 due to AUTO_INCREMENT and empty database
INSERT INTO Menu (RestaurantID, ItemName, Description, Price, IsAvailable, Rating, ImagePath) VALUES
-- Saravana Bhavan (RestaurantID 1)
(1, 'Masala Dosa', 'Crispy rice crepe filled with spiced potato mash, served with coconut chutney and hot sambar.', 120.00, TRUE, 4.7, 'images/masala_dosa.png'),
(1, 'Idli Sambar', 'Soft steamed rice cakes served with flavorful traditional sambar and chutney.', 90.00, TRUE, 4.6, 'images/idli_sambar.png'),
(1, 'Veg Biryani', 'Aromatic long-grain basmati rice cooked with fresh seasonal vegetables and blend of exotic spices.', 250.00, TRUE, 4.8, 'images/veg_biryani.png'),

-- Udupi Grand (RestaurantID 2)
(2, 'Paneer Butter Masala', 'Succulent cottage cheese cubes simmered in a rich, creamy tomato and butter gravy.', 280.00, TRUE, 4.9, 'images/paneer_butter_masala.png'),
(2, 'Gobi Manchurian', 'Crispy deep-fried cauliflower florets tossed in a sweet, tangy and spicy Indo-Chinese sauce.', 220.00, TRUE, 4.7, 'images/gobi_manchurian.png'),
(2, 'Veg Thali', 'A wholesome meal with rice, roti, dal, three types of subji, curd, papad and sweet.', 300.00, TRUE, 4.9, 'images/veg_thali.png'),

-- Adyar Ananda Bhavan (RestaurantID 3)
(3, 'Masala Dosa', 'Traditional crispy dosa with premium ghee and potato stuffing.', 130.00, TRUE, 4.5, 'images/masala_dosa.png'),
(3, 'Veg Biryani', 'Flavored vegetable pulav/biryani with raita.', 240.00, TRUE, 4.4, 'images/veg_biryani.png'),

-- Sagar Ratna (RestaurantID 4)
(4, 'Idli Sambar', 'Steamed idlis with rich ghee and sambar dip.', 95.00, TRUE, 4.3, 'images/idli_sambar.png'),
(4, 'Gobi Manchurian', 'Spicy dry gobi manchurian.', 210.00, TRUE, 4.2, 'images/gobi_manchurian.png'),

-- Minerva Coffee House (RestaurantID 5)
(5, 'Masala Dosa', 'Minerva Special golden brown crispy butter masala dosa.', 140.00, TRUE, 4.8, 'images/masala_dosa.png'),
(5, 'Idli Sambar', 'Mini idlis floating in hot sambar.', 100.00, TRUE, 4.7, 'images/idli_sambar.png'),

-- Chutneys (RestaurantID 6)
(6, 'Veg Thali', 'Special Andhra style vegetarian thali.', 320.00, TRUE, 4.8, 'images/veg_thali.png'),
(6, 'Paneer Butter Masala', 'Rich paneer curry served with butter naan.', 290.00, TRUE, 4.7, 'images/paneer_butter_masala.png');
