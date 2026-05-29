DROP TABLE IF EXISTS Booking;
DROP TABLE IF EXISTS Room;
DROP TABLE IF EXISTS Customer;
DROP TABLE IF EXISTS Hotel;

CREATE TABLE Hotel (
    ID_hotel INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255) NOT NULL
);

CREATE TABLE Room (
    ID_room INT PRIMARY KEY,
    ID_hotel INT,
    room_type VARCHAR(20) NOT NULL CHECK (room_type IN ('Single', 'Double', 'Suite')),
    price DECIMAL(10, 2) NOT NULL,
    capacity INT NOT NULL,
    FOREIGN KEY (ID_hotel) REFERENCES Hotel(ID_hotel)
);

CREATE TABLE Customer (
    ID_customer INT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(20) NOT NULL
);

CREATE TABLE Booking (
    ID_booking INT PRIMARY KEY,
    ID_room INT,
    ID_customer INT,
    check_in_date DATE NOT NULL,
    check_out_date DATE NOT NULL,
    FOREIGN KEY (ID_room) REFERENCES Room(ID_room),
    FOREIGN KEY (ID_customer) REFERENCES Customer(ID_customer)
);

INSERT INTO Hotel (ID_hotel, name, location) VALUES
(1, 'Grand Hotel', 'Paris, France'),
(2, 'Ocean View Resort', 'Miami, USA'),
(3, 'Mountain Retreat', 'Aspen, USA'),
(4, 'City Center Inn', 'New York, USA'),
(5, 'Desert Oasis', 'Las Vegas, USA'),
(6, 'Lakeside Lodge', 'Lake Tahoe, USA'),
(7, 'Historic Castle', 'Edinburgh, Scotland'),
(8, 'Tropical Paradise', 'Bali, Indonesia'),
(9, 'Business Suites', 'Tokyo, Japan'),
(10, 'Eco-Friendly Hotel', 'Copenhagen, Denmark');

INSERT INTO Room (ID_room, ID_hotel, room_type, price, capacity) VALUES
(1, 1, 'Single', 150.00, 1),
(2, 1, 'Double', 200.00, 2),
(3, 1, 'Suite', 350.00, 4),
(4, 2, 'Single', 120.00, 1),
(5, 2, 'Double', 180.00, 2),
(6, 2, 'Suite', 300.00, 4),
(7, 3, 'Double', 250.00, 2),
(8, 3, 'Suite', 400.00, 4),
(9, 4, 'Single', 100.00, 1),
(10, 4, 'Double', 150.00, 2),
(11, 5, 'Single', 90.00, 1),
(12, 5, 'Double', 140.00, 2),
(13, 6, 'Suite', 280.00, 4),
(14, 7, 'Double', 220.00, 2),
(15, 8, 'Single', 130.00, 1),
(16, 8, 'Double', 190.00, 2),
(17, 9, 'Suite', 360.00, 4),
(18, 10, 'Single', 110.00, 1),
(19, 10, 'Double', 160.00, 2);

INSERT INTO Customer (ID_customer, name, email, phone) VALUES
(1, 'John Doe', 'john.doe@example.com', '+1234567890'),
(2, 'Jane Smith', 'jane.smith@example.com', '+0987654321'),
(3, 'Alice Johnson', 'alice.johnson@example.com', '+1122334455'),
(4, 'Bob Brown', 'bob.brown@example.com', '+2233445566'),
(5, 'Charlie White', 'charlie.white@example.com', '+3344556677'),
(6, 'Diana Prince', 'diana.prince@example.com', '+4455667788'),
(7, 'Ethan Hunt', 'ethan.hunt@example.com', '+5566778899'),
(8, 'Fiona Apple', 'fiona.apple@example.com', '+6677889900'),
(9, 'George Washington', 'george.washington@example.com', '+7788990011'),
(10, 'Hannah Montana', 'hannah.montana@example.com', '+8899001122');

INSERT INTO Booking (ID_booking, ID_room, ID_customer, check_in_date, check_out_date) VALUES
(1, 1, 1, '2025-05-01', '2025-05-05'),
(2, 2, 2, '2025-05-02', '2025-05-06'),
(3, 3, 3, '2025-05-03', '2025-05-07'),
(4, 4, 4, '2025-05-04', '2025-05-08'),
(5, 5, 5, '2025-05-05', '2025-05-09'),
(6, 6, 6, '2025-05-06', '2025-05-10'),
(7, 7, 7, '2025-05-07', '2025-05-11'),
(8, 8, 8, '2025-05-08', '2025-05-12'),
(9, 9, 9, '2025-05-09', '2025-05-13'),
(10, 10, 10, '2025-05-10', '2025-05-14'),
(11, 1, 2, '2025-05-11', '2025-05-15'),
(12, 2, 3, '2025-05-12', '2025-05-14'),
(13, 3, 4, '2025-05-13', '2025-05-15'),
(14, 4, 5, '2025-05-14', '2025-05-16'),
(15, 5, 6, '2025-05-15', '2025-05-16'),
(16, 6, 7, '2025-05-16', '2025-05-18'),
(17, 7, 8, '2025-05-17', '2025-05-21'),
(18, 8, 9, '2025-05-18', '2025-05-19'),
(19, 9, 10, '2025-05-19', '2025-05-22'),
(20, 10, 1, '2025-05-20', '2025-05-22'),
(21, 1, 2, '2025-05-21', '2025-05-23'),
(22, 2, 3, '2025-05-22', '2025-05-25'),
(23, 3, 4, '2025-05-23', '2025-05-26'),
(24, 4, 5, '2025-05-24', '2025-05-25'),
(25, 5, 6, '2025-05-25', '2025-05-27'),
(26, 6, 7, '2025-05-26', '2025-05-29');

-- Задача 1. Ищем клиентов с 3+ бронями и разными отелями.
SELECT
    c.name,
    c.email,
    c.phone,
    COUNT(*) AS total_bookings,
    STRING_AGG(DISTINCT h.name, ', ' ORDER BY h.name) AS hotels,
    AVG(b.check_out_date - b.check_in_date)::DECIMAL(10, 4) AS average_stay_duration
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
    SELECT ID_customer, name, SUM(spent)::DECIMAL(10, 2) AS total_spent, COUNT(*) AS total_bookings
    FROM booking_money
    GROUP BY ID_customer, name
    HAVING SUM(spent) > 500
)
SELECT ac.ID_customer, ac.name, ac.total_bookings, bs.total_spent, ac.unique_hotels
FROM active_customers AS ac
JOIN big_spenders AS bs ON bs.ID_customer = ac.ID_customer
ORDER BY bs.total_spent, ac.ID_customer;

-- Задача 3. Категоризируем отели по средней цене номера и поднимаем клиента до самой дорогой посещенной категории.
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
        WHEN BOOL_OR(hotel_type = 'Дорогой') THEN 'Дорогой'
        WHEN BOOL_OR(hotel_type = 'Средний') THEN 'Средний'
        ELSE 'Дешевый'
    END AS preferred_hotel_type,
    STRING_AGG(DISTINCT hotel_name, ',' ORDER BY hotel_name) AS visited_hotels
FROM customer_hotels
GROUP BY ID_customer, customer_name
ORDER BY
    CASE
        WHEN BOOL_OR(hotel_type = 'Дорогой') THEN 3
        WHEN BOOL_OR(hotel_type = 'Средний') THEN 2
        ELSE 1
    END,
    ID_customer;
