/*
==========================================================
Project  : Royal Atlantic Cruises
Module   : Seed Data
==========================================================
*/
USE royal_atlantic_cruises;
-- ======================================================
-- Ship Classes
-- ======================================================
INSERT INTO ship_classes (class_name, description)
VALUES
('Ocean Class','Large ocean-going cruise ships'),
('Explorer Class','Expedition cruise ships'),
('Luxury Class','Premium luxury cruise ships');
-- ======================================================
-- Ships
-- ======================================================
INSERT INTO ships
(ship_name, ship_class_id, capacity, crew_capacity, launch_year, gross_tonnage)
VALUES
('Atlantic Majesty',1,3200,1200,2019,145000),
('Ocean Serenity',1,2800,1050,2018,132000),
('Northern Explorer',2,1800,750,2021,98000),
('Royal Horizon',3,2200,900,2022,118000);
-- ======================================================
-- Ports
-- ======================================================
INSERT INTO ports
(port_name,country,region)
VALUES
('Southampton','United Kingdom','Europe'),
('Barcelona','Spain','Europe'),
('Rome','Italy','Europe'),
('Bergen','Norway','Europe'),
('Lisbon','Portugal','Europe'),
('Miami','USA','North America'),
('Nassau','Bahamas','Caribbean'),
('Reykjavik','Iceland','Europe');
-- ======================================================
-- Cabin Categories
-- ======================================================
INSERT INTO cabin_categories
(category_name,max_occupancy)
VALUES
('Interior',2),
('Ocean View',2),
('Balcony',3),
('Suite',4);
-- ======================================================
-- Loyalty Tiers
-- ======================================================
INSERT INTO loyalty_tiers
(tier_name,minimum_points)
VALUES
('Bronze',0),
('Silver',1000),
('Gold',5000),
('Platinum',10000);
-- ======================================================
-- Cabins
-- ======================================================
INSERT INTO cabins
(ship_id,cabin_category_id,cabin_number,deck_number)
VALUES
(1,1,'101',1),
(1,2,'201',2),
(1,3,'301',3),
(1,4,'401',4),
(2,1,'102',1),
(2,2,'202',2),
(2,3,'302',3),
(2,4,'402',4),
(3,1,'103',1),
(3,2,'203',2),
(3,3,'303',3),
(3,4,'403',4),
(4,1,'104',1),
(4,2,'204',2),
(4,3,'304',3),
(4,4,'404',4);
-- ======================================================
-- Passengers
-- ======================================================
INSERT INTO passengers
(first_name,last_name,gender,date_of_birth,nationality,email,phone,loyalty_tier_id)
VALUES
('John','Smith','Male','1982-05-12','United Kingdom','john.smith@email.com','7000000001',3),
('Emma','Johnson','Female','1991-09-18','United Kingdom','emma.johnson@email.com','7000000002',2),
('Michael','Brown','Male','1978-03-08','USA','michael.brown@email.com','7000000003',4),
('Sophia','Taylor','Female','1996-11-25','Canada','sophia.taylor@email.com','7000000004',1),
('Liam','Wilson','Male','1987-01-15','Australia','liam.wilson@email.com','7000000005',3),
('Olivia','Davis','Female','1992-07-30','Ireland','olivia.davis@email.com','7000000006',2),
('Noah','Martinez','Male','1985-04-19','Spain','noah.martinez@email.com','7000000007',1),
('Ava','Thomas','Female','1998-12-03','Germany','ava.thomas@email.com','7000000008',3),
('James','Anderson','Male','1976-06-21','Norway','james.anderson@email.com','7000000009',4),
('Isabella','Moore','Female','1994-10-10','Portugal','isabella.moore@email.com','7000000010',2);
-- ======================================================
-- Voyages
-- ======================================================
INSERT INTO voyages
(ship_id,departure_port_id,arrival_port_id,departure_date,arrival_date)
VALUES
(1,1,4,'2025-01-05','2025-01-12'),
(1,1,5,'2025-02-10','2025-02-17'),
(2,2,3,'2025-03-08','2025-03-15'),
(3,1,8,'2025-04-12','2025-04-20'),
(4,6,7,'2025-05-10','2025-05-17');
-- ======================================================
-- Bookings
-- ======================================================
INSERT INTO bookings
(passenger_id,voyage_id,cabin_id,booking_date,fare_amount,booking_status)
VALUES
(1,1,3,'2024-11-10',1800,'Confirmed'),
(2,2,6,'2024-12-05',1200,'Confirmed'),
(3,3,12,'2025-01-01',3500,'Confirmed'),
(4,4,13,'2025-02-01',800,'Cancelled'),
(5,5,15,'2025-03-01',1800,'Confirmed'),
(6,1,2,'2024-11-15',1200,'Completed'),
(7,2,7,'2024-12-18',1800,'Confirmed'),
(8,3,11,'2025-01-08',1800,'Confirmed'),
(9,4,16,'2025-02-20',3500,'Completed'),
(10,5,14,'2025-03-18',1200,'Confirmed');
-- ======================================================
-- Payments
-- ======================================================
INSERT INTO payments
(booking_id,payment_date,payment_amount,payment_method,payment_status)
VALUES
(1,'2024-11-10',1800,'Credit Card','Paid'),
(2,'2024-12-05',1200,'Debit Card','Paid'),
(3,'2025-01-01',3500,'Bank Transfer','Paid'),
(4,'2025-02-01',800,'Credit Card','Refunded'),
(5,'2025-03-01',1800,'Credit Card','Paid'),
(6,'2024-11-15',1200,'PayPal','Paid'),
(7,'2024-12-18',1800,'Debit Card','Paid'),
(8,'2025-01-08',1800,'Credit Card','Paid'),
(9,'2025-02-20',3500,'Bank Transfer','Paid'),
(10,'2025-03-18',1200,'Credit Card','Paid');
-- ======================================================
-- Excursions
-- ======================================================
INSERT INTO excursions
(port_id,excursion_name,price)
VALUES
(4,'Norwegian Fjord Tour',150),
(5,'Lisbon City Experience',120),
(3,'Rome Historical Tour',180),
(8,'Iceland Volcano Adventure',250),
(7,'Bahamas Beach Escape',140);
-- ======================================================
-- Excursion Bookings
-- ======================================================
INSERT INTO excursion_bookings
(passenger_id,excursion_id,booking_date)
VALUES
(1,1,'2025-01-06'),
(2,2,'2025-02-12'),
(3,3,'2025-03-10'),
(4,4,'2025-04-15'),
(5,5,'2025-05-13'),
(6,1,'2025-01-07'),
(7,2,'2025-02-13'),
(8,3,'2025-03-11'),
(9,4,'2025-04-16'),
(10,5,'2025-05-14');
-- ======================================================
-- Onboard Spending
-- ======================================================
INSERT INTO onboard_spending
(passenger_id,voyage_id,spending_category,amount,spending_date)
VALUES
(1,1,'Dining',250,'2025-01-06'),
(1,1,'Spa',180,'2025-01-07'),
(2,2,'Dining',300,'2025-02-12'),
(3,3,'Casino',650,'2025-03-10'),
(4,4,'Shopping',120,'2025-04-15'),
(5,5,'Bar',220,'2025-05-13'),
(6,1,'Wi-Fi',80,'2025-01-08'),
(7,2,'Dining',275,'2025-02-13'),
(8,3,'Shopping',450,'2025-03-11'),
(9,4,'Casino',700,'2025-04-16'),
(10,5,'Spa',190,'2025-05-14');
-- ======================================================
-- Reviews
-- ======================================================
INSERT INTO reviews
(passenger_id,voyage_id,rating,review_text,review_date)
VALUES
(1,1,5,'Amazing cruise experience!','2025-01-13'),
(2,2,4,'Very good service.','2025-02-18'),
(3,3,5,'Loved every moment.','2025-03-16'),
(4,4,2,'Trip was cancelled.','2025-04-21'),
(5,5,5,'Excellent staff and food.','2025-05-18'),
(6,1,4,'Very enjoyable voyage.','2025-01-14'),
(7,2,4,'Great dining options.','2025-02-19'),
(8,3,5,'Luxury at its best.','2025-03-17'),
(9,4,5,'Fantastic excursions.','2025-04-22'),
(10,5,4,'Would definitely return.','2025-05-19');
































SELECT COUNT(*) FROM ship_classes;
SELECT COUNT(*) FROM ships;
SELECT COUNT(*) FROM ports;
SELECT COUNT(*) FROM cabin_categories;
SELECT COUNT(*) FROM loyalty_tiers;
SELECT COUNT(*) FROM cabins;
SELECT COUNT(*) FROM passengers;
SELECT COUNT(*) FROM voyages;
SELECT COUNT(*) FROM bookings;
SELECT COUNT(*) FROM payments;
SELECT COUNT(*) FROM excursions;
SELECT COUNT(*) FROM excursion_bookings;
SELECT COUNT(*) FROM onboard_spending;
SELECT COUNT(*) FROM reviews;