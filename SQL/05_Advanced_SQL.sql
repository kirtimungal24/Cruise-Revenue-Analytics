/*
==========================================================
Project  : Royal Atlantic Cruises
Module   : Advanced SQL
==========================================================
*/
USE royal_atlantic_cruises;
-- ======================================================
-- Advanced Query 1
-- Rank Ships by Revenue
-- ======================================================
WITH ship_revenue AS
(
    SELECT
        s.ship_name,
        SUM(b.fare_amount) AS revenue
    FROM bookings b
    JOIN voyages v
        ON b.voyage_id = v.voyage_id
    JOIN ships s
        ON v.ship_id = s.ship_id
    WHERE b.booking_status <> 'Cancelled'
    GROUP BY s.ship_name
)

SELECT
    ship_name,
    revenue,
    RANK() OVER(ORDER BY revenue DESC) AS revenue_rank
FROM ship_revenue;
-- ======================================================
-- Advanced Query 2
-- Passenger Lifetime Revenue
-- ======================================================
SELECT
    p.passenger_id,
    CONCAT(p.first_name,' ',p.last_name) AS passenger_name,
    SUM(b.fare_amount) AS total_fare_paid
FROM passengers p
JOIN bookings b
    ON p.passenger_id = b.passenger_id
WHERE b.booking_status <> 'Cancelled'
GROUP BY
    p.passenger_id,
    passenger_name
ORDER BY total_fare_paid DESC;
-- ======================================================
-- Advanced Query 3
-- Running Revenue
-- ======================================================
SELECT
    payment_date,
    payment_amount,
    SUM(payment_amount)
    OVER(
        ORDER BY payment_date
    ) AS cumulative_revenue
FROM payments
WHERE payment_status='Paid';
-- ======================================================
-- Advanced Query 4
-- Average Fare by Cabin Category
-- ======================================================
SELECT
    cc.category_name,
    ROUND(AVG(b.fare_amount),2) AS average_fare
FROM bookings b
JOIN cabins c
    ON b.cabin_id = c.cabin_id
JOIN cabin_categories cc
    ON c.cabin_category_id = cc.cabin_category_id
WHERE b.booking_status <> 'Cancelled'
GROUP BY cc.category_name
ORDER BY average_fare DESC;
-- ======================================================
-- Advanced Query 5
-- Highest Spending Passenger
-- ======================================================
SELECT
    CONCAT(p.first_name,' ',p.last_name) AS passenger_name,
    SUM(o.amount) AS onboard_spend
FROM onboard_spending o
JOIN passengers p
    ON o.passenger_id=p.passenger_id
GROUP BY passenger_name
ORDER BY onboard_spend DESC
LIMIT 5;