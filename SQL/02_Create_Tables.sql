/*
==========================================================
Project  : Royal Atlantic Cruises
Module   : Database Schema
==========================================================
*/

USE royal_atlantic_cruises;
-- ======================================================
-- Ship Classes
-- ======================================================
CREATE TABLE ship_classes (
    ship_class_id INT PRIMARY KEY AUTO_INCREMENT,
    class_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);
-- ======================================================
-- Ships
-- ======================================================
CREATE TABLE ships (
    ship_id INT PRIMARY KEY AUTO_INCREMENT,
    ship_name VARCHAR(100) NOT NULL,
    ship_class_id INT NOT NULL,
    capacity INT NOT NULL,
    crew_capacity INT NOT NULL,
    launch_year YEAR NOT NULL,
    gross_tonnage INT NOT NULL,
    FOREIGN KEY (ship_class_id)
        REFERENCES ship_classes(ship_class_id)
);
-- ======================================================
-- Ports
-- ======================================================
CREATE TABLE ports (
    port_id INT PRIMARY KEY AUTO_INCREMENT,
    port_name VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    region VARCHAR(100) NOT NULL
);
-- ======================================================
-- Cabin Categories
-- ======================================================
CREATE TABLE cabin_categories (
    cabin_category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL,
    max_occupancy INT NOT NULL
);
-- ======================================================
-- Cabins
-- ======================================================
CREATE TABLE cabins (
    cabin_id INT PRIMARY KEY AUTO_INCREMENT,
    ship_id INT NOT NULL,
    cabin_category_id INT NOT NULL,
    cabin_number VARCHAR(10) NOT NULL,
    deck_number INT NOT NULL,
    FOREIGN KEY (ship_id)
        REFERENCES ships(ship_id),
    FOREIGN KEY (cabin_category_id)
        REFERENCES cabin_categories(cabin_category_id)
);
-- ======================================================
-- Loyalty Tiers
-- ======================================================
CREATE TABLE loyalty_tiers (
    loyalty_tier_id INT PRIMARY KEY AUTO_INCREMENT,
    tier_name VARCHAR(50) NOT NULL,
    minimum_points INT NOT NULL
);
-- ======================================================
-- Passengers
-- ======================================================
CREATE TABLE passengers (
    passenger_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender ENUM('Male','Female','Other') NOT NULL,
    date_of_birth DATE NOT NULL,
    nationality VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(30),
    loyalty_tier_id INT,
    FOREIGN KEY (loyalty_tier_id)
        REFERENCES loyalty_tiers(loyalty_tier_id)
);
-- ======================================================
-- Voyages
-- ======================================================
CREATE TABLE voyages (
    voyage_id INT PRIMARY KEY AUTO_INCREMENT,
    ship_id INT NOT NULL,
    departure_port_id INT NOT NULL,
    arrival_port_id INT NOT NULL,
    departure_date DATE NOT NULL,
    arrival_date DATE NOT NULL,
    FOREIGN KEY (ship_id)
        REFERENCES ships(ship_id),
    FOREIGN KEY (departure_port_id)
        REFERENCES ports(port_id),
    FOREIGN KEY (arrival_port_id)
        REFERENCES ports(port_id)
);
-- ======================================================
-- Bookings
-- ======================================================
CREATE TABLE bookings (
    booking_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_id INT NOT NULL,
    voyage_id INT NOT NULL,
    cabin_id INT NOT NULL,
    booking_date DATE NOT NULL,
    fare_amount DECIMAL(10,2) NOT NULL,
    booking_status ENUM('Confirmed','Cancelled','Completed') NOT NULL,
    FOREIGN KEY (passenger_id)
        REFERENCES passengers(passenger_id),
    FOREIGN KEY (voyage_id)
        REFERENCES voyages(voyage_id),
    FOREIGN KEY (cabin_id)
        REFERENCES cabins(cabin_id)
);
-- ======================================================
-- Payments
-- ======================================================
CREATE TABLE payments (
    payment_id INT PRIMARY KEY AUTO_INCREMENT,
    booking_id INT NOT NULL,
    payment_date DATE NOT NULL,
    payment_amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(30) NOT NULL,
    FOREIGN KEY (booking_id)
        REFERENCES bookings(booking_id)
);
-- ======================================================
-- Excursions
-- ======================================================
CREATE TABLE excursions (
    excursion_id INT PRIMARY KEY AUTO_INCREMENT,
    port_id INT NOT NULL,
    excursion_name VARCHAR(150) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (port_id)
        REFERENCES ports(port_id)
);
-- ======================================================
-- Excursion Bookings
-- ======================================================
CREATE TABLE excursion_bookings (
    excursion_booking_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_id INT NOT NULL,
    excursion_id INT NOT NULL,
    booking_date DATE NOT NULL,
    FOREIGN KEY (passenger_id)
        REFERENCES passengers(passenger_id),
    FOREIGN KEY (excursion_id)
        REFERENCES excursions(excursion_id)
);
-- ======================================================
-- Onboard Spending
-- ======================================================
CREATE TABLE onboard_spending (
    spending_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_id INT NOT NULL,
    voyage_id INT NOT NULL,
    spending_category VARCHAR(50) NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    spending_date DATE NOT NULL,
    FOREIGN KEY (passenger_id)
        REFERENCES passengers(passenger_id),
    FOREIGN KEY (voyage_id)
        REFERENCES voyages(voyage_id)
);
-- ======================================================
-- Reviews
-- ======================================================
CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    passenger_id INT NOT NULL,
    voyage_id INT NOT NULL,
    rating INT NOT NULL,
    review_text VARCHAR(500),
    review_date DATE NOT NULL,
    FOREIGN KEY (passenger_id)
        REFERENCES passengers(passenger_id),
    FOREIGN KEY (voyage_id)
        REFERENCES voyages(voyage_id)
);

SHOW TABLES; 