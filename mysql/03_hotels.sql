-- MySQL-версия решений. Схему и тестовые INSERT можно взять из текста задания без изменений.

-- Задача 1.
SELECT
    c.name,
    c.email,
    c.phone,
    COUNT(*) AS total_bookings,
    GROUP_CONCAT(DISTINCT h.name ORDER BY h.name SEPARATOR ', ') AS hotels,
    CAST(AVG(DATEDIFF(b.check_out_date, b.check_in_date)) AS DECIMAL(10, 4)) AS average_stay_duration
FROM Customer AS c
JOIN Booking AS b ON b.ID_customer = c.ID_customer
JOIN Room AS r ON r.ID_room = b.ID_room
JOIN Hotel AS h ON h.ID_hotel = r.ID_hotel
GROUP BY c.ID_customer, c.name, c.email, c.phone
HAVING COUNT(*) > 2
   AND COUNT(DISTINCT h.ID_hotel) > 1
ORDER BY total_bookings DESC, c.name;

-- Задача 2. По ожидаемому выводу сумма считается как сумма цен забронированных комнат.
-- Если считать реальные ночи проживания, цифры будут другими.
WITH booking_money AS (
    SELECT
        c.ID_customer,
        c.name,
        b.ID_booking,
        h.ID_hotel,
        r.price AS spent
    FROM Customer AS c
    JOIN Booking AS b ON b.ID_customer = c.ID_customer
    JOIN Room AS r ON r.ID_room = b.ID_room
    JOIN Hotel AS h ON h.ID_hotel = r.ID_hotel
),
active_customers AS (
    SELECT ID_customer, name, COUNT(*) AS total_bookings, COUNT(DISTINCT ID_hotel) AS unique_hotels
    FROM booking_money
    GROUP BY ID_customer, name
    HAVING COUNT(*) > 2
       AND COUNT(DISTINCT ID_hotel) > 1
),
big_spenders AS (
    SELECT ID_customer, name, CAST(SUM(spent) AS DECIMAL(10, 2)) AS total_spent, COUNT(*) AS total_bookings
    FROM booking_money
    GROUP BY ID_customer, name
    HAVING SUM(spent) > 500
)
SELECT ac.ID_customer, ac.name, ac.total_bookings, bs.total_spent, ac.unique_hotels
FROM active_customers AS ac
JOIN big_spenders AS bs ON bs.ID_customer = ac.ID_customer
ORDER BY bs.total_spent, ac.ID_customer;

-- Задача 3.
WITH hotel_categories AS (
    SELECT
        h.ID_hotel,
        h.name,
        CASE
            WHEN AVG(r.price) < 175 THEN 'Дешевый'
            WHEN AVG(r.price) <= 300 THEN 'Средний'
            ELSE 'Дорогой'
        END AS hotel_type
    FROM Hotel AS h
    JOIN Room AS r ON r.ID_hotel = h.ID_hotel
    GROUP BY h.ID_hotel, h.name
),
customer_hotels AS (
    SELECT DISTINCT c.ID_customer, c.name AS customer_name, hc.ID_hotel, hc.name AS hotel_name, hc.hotel_type
    FROM Customer AS c
    JOIN Booking AS b ON b.ID_customer = c.ID_customer
    JOIN Room AS r ON r.ID_room = b.ID_room
    JOIN hotel_categories AS hc ON hc.ID_hotel = r.ID_hotel
)
SELECT
    ID_customer,
    customer_name AS name,
    CASE
        WHEN MAX(hotel_type = 'Дорогой') = 1 THEN 'Дорогой'
        WHEN MAX(hotel_type = 'Средний') = 1 THEN 'Средний'
        ELSE 'Дешевый'
    END AS preferred_hotel_type,
    GROUP_CONCAT(DISTINCT hotel_name ORDER BY hotel_name SEPARATOR ',') AS visited_hotels
FROM customer_hotels
GROUP BY ID_customer, customer_name
ORDER BY
    CASE
        WHEN MAX(hotel_type = 'Дорогой') = 1 THEN 3
        WHEN MAX(hotel_type = 'Средний') = 1 THEN 2
        ELSE 1
    END,
    ID_customer;
