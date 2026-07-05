/*
==========================================================
Project  : Royal Atlantic Cruises
Module   : Stored Procedures
==========================================================
*/
USE royal_atlantic_cruises;
DROP PROCEDURE IF EXISTS sp_revenue_by_ship;
DROP PROCEDURE IF EXISTS sp_passenger_booking_history;
DROP PROCEDURE IF EXISTS sp_voyage_summary;
DELIMITER $$
-- ======================================================
-- Procedure 1 : Revenue by Ship
-- ======================================================
CREATE PROCEDURE sp_revenue_by_ship()
BEGIN
SELECT
s.ship_name,
ROUND(SUM(b.fare_amount),2) AS total_revenue
FROM bookings b
JOIN voyages v
ON b.voyage_id=v.voyage_id
JOIN ships s
ON v.ship_id=s.ship_id
WHERE b.booking_status<>'Cancelled'
GROUP BY s.ship_name
ORDER BY total_revenue DESC;
END $$
-- ======================================================
-- Procedure 2 : Passenger Booking History
-- ======================================================
CREATE PROCEDURE sp_passenger_booking_history
(
IN p_passenger_id INT
)
BEGIN
SELECT
b.booking_id,
CONCAT(p.first_name,' ',p.last_name) AS passenger_name,
s.ship_name,
v.departure_date,
v.arrival_date,
b.fare_amount,
b.booking_status
FROM bookings b
JOIN passengers p
ON b.passenger_id=p.passenger_id
JOIN voyages v
ON b.voyage_id=v.voyage_id
JOIN ships s
ON v.ship_id=s.ship_id
WHERE p.passenger_id=p_passenger_id;
END $$
-- ======================================================
-- Procedure 3 : Voyage Summary
-- ======================================================
CREATE PROCEDURE sp_voyage_summary()
BEGIN
SELECT
v.voyage_id,
s.ship_name,
COUNT(b.booking_id) AS total_bookings,
ROUND(SUM(b.fare_amount),2) AS total_revenue
FROM voyages v
LEFT JOIN bookings b
ON v.voyage_id=b.voyage_id
AND b.booking_status<>'Cancelled'
JOIN ships s
ON v.ship_id=s.ship_id
GROUP BY
v.voyage_id,
s.ship_name
ORDER BY total_revenue DESC;
END $$
DELIMITER ;


CALL sp_revenue_by_ship();
CALL sp_passenger_booking_history(1);
CALL sp_voyage_summary();