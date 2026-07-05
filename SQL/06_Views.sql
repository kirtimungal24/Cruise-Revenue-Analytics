/*
==========================================================
Project  : Royal Atlantic Cruises
Module   : Views
==========================================================
*/
USE royal_atlantic_cruises;
-- ======================================================
-- View 1 : Revenue Summary
-- ======================================================
CREATE OR REPLACE VIEW vw_revenue_summary AS
SELECT
b.booking_id,
s.ship_name,
v.voyage_id,
CONCAT(p.first_name,' ',p.last_name) AS passenger_name,
cc.category_name,
b.fare_amount,
b.booking_status
FROM bookings b
JOIN passengers p
ON b.passenger_id = p.passenger_id
JOIN voyages v
ON b.voyage_id = v.voyage_id
JOIN ships s
ON v.ship_id = s.ship_id
JOIN cabins c
ON b.cabin_id = c.cabin_id
JOIN cabin_categories cc
ON c.cabin_category_id = cc.cabin_category_id;
-- ======================================================
-- View 2 : Passenger Spending
-- ======================================================
CREATE OR REPLACE VIEW vw_passenger_spending AS
SELECT
p.passenger_id,
CONCAT(p.first_name,' ',p.last_name) AS passenger_name,
COALESCE(SUM(o.amount),0) AS onboard_spending
FROM passengers p
LEFT JOIN onboard_spending o
ON p.passenger_id=o.passenger_id
GROUP BY
p.passenger_id,
passenger_name;
-- ======================================================
-- View 3 : Voyage Ratings
-- ======================================================
CREATE OR REPLACE VIEW vw_voyage_ratings AS
SELECT
v.voyage_id,
s.ship_name,
ROUND(AVG(r.rating),2) AS average_rating,
COUNT(r.review_id) AS total_reviews
FROM voyages v
JOIN ships s
ON v.ship_id=s.ship_id
LEFT JOIN reviews r
ON v.voyage_id=r.voyage_id
GROUP BY
v.voyage_id,
s.ship_name;
-- ======================================================
-- View 4 : Payment Summary
-- ======================================================
CREATE OR REPLACE VIEW vw_payment_summary AS
SELECT
payment_method,
COUNT(*) AS total_transactions,
SUM(payment_amount) AS total_revenue
FROM payments
WHERE payment_status='Paid'
GROUP BY payment_method;

SHOW FULL TABLES
WHERE Table_type='VIEW';

SELECT * FROM vw_revenue_summary;
SELECT * FROM vw_passenger_spending;
SELECT * FROM vw_voyage_ratings;
SELECT * FROM vw_payment_summary;