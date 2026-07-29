-- ============================================================
-- Ride-Hailing Business KPI & RCA Analysis
-- Dataset: NCR Ride Bookings (150,000 records)
-- ============================================================

-- 1. Overall booking status breakdown (completion & cancellation rate)
SELECT
    Booking_Status,
    COUNT(*) AS total_bookings,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM bookings), 2) AS pct_of_total
FROM bookings
GROUP BY Booking_Status
ORDER BY total_bookings DESC;

-- 2. Cancellation rate by hour of day (core RCA query)
SELECT
    Hour,
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN Booking_Status IN ('Cancelled by Driver','Cancelled by Customer') THEN 1 ELSE 0 END) AS cancelled,
    ROUND(100.0 * SUM(CASE WHEN Booking_Status IN ('Cancelled by Driver','Cancelled by Customer') THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_rate_pct
FROM bookings
GROUP BY Hour
ORDER BY Hour;

-- 3. Cancellation reasons breakdown (Customer side)
SELECT
    Reason_for_cancelling_by_Customer AS reason,
    COUNT(*) AS occurrences
FROM bookings
WHERE Booking_Status = 'Cancelled by Customer'
GROUP BY reason
ORDER BY occurrences DESC;

-- 4. Cancellation reasons breakdown (Driver side)
SELECT
    Driver_Cancellation_Reason AS reason,
    COUNT(*) AS occurrences
FROM bookings
WHERE Booking_Status = 'Cancelled by Driver'
GROUP BY reason
ORDER BY occurrences DESC;

-- 5. Average fare and distance by vehicle type (completed rides only)
SELECT
    Vehicle_Type,
    COUNT(*) AS completed_rides,
    ROUND(AVG(Booking_Value), 2) AS avg_fare,
    ROUND(AVG(Ride_Distance), 2) AS avg_distance_km
FROM bookings
WHERE Booking_Status = 'Completed'
GROUP BY Vehicle_Type
ORDER BY completed_rides DESC;

-- 6. Top 10 pickup locations by trip volume
SELECT
    Pickup_Location,
    COUNT(*) AS total_bookings
FROM bookings
GROUP BY Pickup_Location
ORDER BY total_bookings DESC
LIMIT 10;

-- 7. Average ratings by vehicle type (completed rides)
SELECT
    Vehicle_Type,
    ROUND(AVG(Driver_Ratings), 2) AS avg_driver_rating,
    ROUND(AVG(Customer_Rating), 2) AS avg_customer_rating
FROM bookings
WHERE Booking_Status = 'Completed'
GROUP BY Vehicle_Type;

-- 8. Day-of-week trend (volume and cancellation rate)
SELECT
    DayOfWeek,
    COUNT(*) AS total_bookings,
    ROUND(100.0 * SUM(CASE WHEN Booking_Status IN ('Cancelled by Driver','Cancelled by Customer') THEN 1 ELSE 0 END) / COUNT(*), 2) AS cancellation_rate_pct
FROM bookings
GROUP BY DayOfWeek
ORDER BY total_bookings DESC;

-- 9. Payment method distribution (completed rides)
SELECT
    Payment_Method,
    COUNT(*) AS total,
    ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM bookings WHERE Booking_Status='Completed'), 2) AS pct
FROM bookings
WHERE Booking_Status = 'Completed'
GROUP BY Payment_Method
ORDER BY total DESC;
