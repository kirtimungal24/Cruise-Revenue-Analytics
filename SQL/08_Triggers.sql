/*
==========================================================
Project  : Royal Atlantic Cruises
Module   : Triggers
==========================================================
*/
USE royal_atlantic_cruises;
DROP TRIGGER IF EXISTS trg_booking_positive_fare;
DROP TRIGGER IF EXISTS trg_payment_positive_amount;
DROP TRIGGER IF EXISTS trg_review_rating_validation;
DELIMITER $$
-- ======================================================
-- Trigger 1 : Prevent Negative Fare Amount
-- ======================================================
CREATE TRIGGER trg_booking_positive_fare
BEFORE INSERT
ON bookings
FOR EACH ROW
BEGIN
IF NEW.fare_amount <= 0 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Fare amount must be greater than zero';
END IF;
END $$
-- ======================================================
-- Trigger 2 : Prevent Invalid Payment Amount
-- ======================================================
CREATE TRIGGER trg_payment_positive_amount
BEFORE INSERT
ON payments
FOR EACH ROW
BEGIN
IF NEW.payment_amount <=0 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Payment amount must be greater than zero';
END IF;
END $$
-- ======================================================
-- Trigger 3 : Validate Review Rating
-- ======================================================
CREATE TRIGGER trg_review_rating_validation
BEFORE INSERT
ON reviews
FOR EACH ROW
BEGIN
IF NEW.rating <1 OR NEW.rating>5 THEN
SIGNAL SQLSTATE '45000'
SET MESSAGE_TEXT='Rating must be between 1 and 5';
END IF;
END $$
DELIMITER ;

SHOW TRIGGERS;