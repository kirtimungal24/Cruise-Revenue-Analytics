/*
==========================================================
Project  : Royal Atlantic Cruises
Module   : Business Queries
==========================================================
*/
USE royal_atlantic_cruises;
-- ======================================================
-- Business Query 1
-- Total Revenue
-- ======================================================
SELECT
    ROUND(SUM(payment_amount),2) AS total_revenue
FROM payments
WHERE payment_status='Paid';
-- ======================================================
-- Business Query 2
-- Revenue by Ship
-- ======================================================
SELECT
    s.ship_name,
    ROUND(SUM(b.fare_amount),2) AS revenue
FROM bookings b
JOIN voyages v
    ON b.voyage_id=v.voyage_id
JOIN ships s
    ON v.ship_id=s.ship_id
WHERE b.booking_status<>'Cancelled'
GROUP BY s.ship_name
ORDER BY revenue DESC;
-- ======================================================
-- Business Query 3
-- Revenue by Voyage
-- ======================================================
SELECT
    v.voyage_id,
    s.ship_name,
    ROUND(SUM(b.fare_amount),2) AS revenue
FROM bookings b
JOIN voyages v
    ON b.voyage_id=v.voyage_id
JOIN ships s
    ON v.ship_id=s.ship_id
WHERE b.booking_status<>'Cancelled'
GROUP BY
    v.voyage_id,
    s.ship_name
ORDER BY revenue DESC;
-- ======================================================
-- Business Query 4
-- Booking Status
-- ======================================================
SELECT
    booking_status,
    COUNT(*) AS total_bookings
FROM bookings
GROUP BY booking_status;
-- ======================================================
-- Business Query 5
-- Revenue by Cabin Category
-- ======================================================
SELECT
    cc.category_name,
    ROUND(SUM(b.fare_amount),2) AS revenue
FROM bookings b
JOIN cabins c
    ON b.cabin_id=c.cabin_id
JOIN cabin_categories cc
    ON c.cabin_category_id=cc.cabin_category_id
WHERE b.booking_status<>'Cancelled'
GROUP BY cc.category_name
ORDER BY revenue DESC;
-- ======================================================
-- Business Query 6
-- Onboard Revenue by Category
-- ======================================================
SELECT
    spending_category,
    ROUND(SUM(amount),2) AS revenue
FROM onboard_spending
GROUP BY spending_category
ORDER BY revenue DESC;
-- ======================================================
-- Business Query 7
-- Excursion Revenue
-- ======================================================
SELECT
    e.excursion_name,
    COUNT(*) AS bookings,
    e.price,
    COUNT(*)*e.price AS revenue
FROM excursion_bookings eb
JOIN excursions e
    ON eb.excursion_id=e.excursion_id
GROUP BY
    e.excursion_name,
    e.price
ORDER BY revenue DESC;
-- ======================================================
-- Business Query 8
-- Average Rating by Voyage
-- ======================================================
SELECT
    voyage_id,
    ROUND(AVG(rating),2) AS average_rating,
    COUNT(*) AS reviews
FROM reviews
GROUP BY voyage_id
ORDER BY average_rating DESC;
-- ======================================================
-- Business Query 9
-- Top Spending Passengers
-- ======================================================
SELECT
    p.first_name,
    p.last_name,
    ROUND(SUM(o.amount),2) AS total_spending
FROM onboard_spending o
JOIN passengers p
    ON o.passenger_id=p.passenger_id
GROUP BY
    p.passenger_id,
    p.first_name,
    p.last_name
ORDER BY total_spending DESC;
-- ======================================================
-- Business Query 10
-- Revenue by Payment Method
-- ======================================================
SELECT
    payment_method,
    ROUND(SUM(payment_amount),2) AS revenue
FROM payments
WHERE payment_status='Paid'
GROUP BY payment_method
ORDER BY revenue DESC;