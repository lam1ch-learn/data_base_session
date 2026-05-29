DROP TABLE IF EXISTS Bicycle;
DROP TABLE IF EXISTS Motorcycle;
DROP TABLE IF EXISTS Car;
DROP TABLE IF EXISTS Vehicle;

CREATE TABLE Vehicle (
    maker VARCHAR(100) NOT NULL,
    model VARCHAR(100) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('Car', 'Motorcycle', 'Bicycle')),
    PRIMARY KEY (model)
);

CREATE TABLE Car (
    vin VARCHAR(17) NOT NULL,
    model VARCHAR(100) NOT NULL,
    engine_capacity DECIMAL(4, 2) NOT NULL,
    horsepower INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    transmission VARCHAR(20) NOT NULL CHECK (transmission IN ('Automatic', 'Manual')),
    PRIMARY KEY (vin),
    FOREIGN KEY (model) REFERENCES Vehicle(model)
);

CREATE TABLE Motorcycle (
    vin VARCHAR(17) NOT NULL,
    model VARCHAR(100) NOT NULL,
    engine_capacity DECIMAL(4, 2) NOT NULL,
    horsepower INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('Sport', 'Cruiser', 'Touring')),
    PRIMARY KEY (vin),
    FOREIGN KEY (model) REFERENCES Vehicle(model)
);

CREATE TABLE Bicycle (
    serial_number VARCHAR(20) NOT NULL,
    model VARCHAR(100) NOT NULL,
    gear_count INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('Mountain', 'Road', 'Hybrid')),
    PRIMARY KEY (serial_number),
    FOREIGN KEY (model) REFERENCES Vehicle(model)
);

INSERT INTO Vehicle (maker, model, type) VALUES
('Toyota', 'Camry', 'Car'),
('Honda', 'Civic', 'Car'),
('Ford', 'Mustang', 'Car'),
('Yamaha', 'YZF-R1', 'Motorcycle'),
('Harley-Davidson', 'Sportster', 'Motorcycle'),
('Kawasaki', 'Ninja', 'Motorcycle'),
('Trek', 'Domane', 'Bicycle'),
('Giant', 'Defy', 'Bicycle'),
('Specialized', 'Stumpjumper', 'Bicycle');

INSERT INTO Car (vin, model, engine_capacity, horsepower, price, transmission) VALUES
('1HGCM82633A123456', 'Camry', 2.5, 203, 24000.00, 'Automatic'),
('2HGFG3B53GH123456', 'Civic', 2.0, 158, 22000.00, 'Manual'),
('1FA6P8CF0J1234567', 'Mustang', 5.0, 450, 55000.00, 'Automatic');

INSERT INTO Motorcycle (vin, model, engine_capacity, horsepower, price, type) VALUES
('JYARN28E9FA123456', 'YZF-R1', 1.0, 200, 17000.00, 'Sport'),
('1HD1ZK3158K123456', 'Sportster', 1.2, 70, 12000.00, 'Cruiser'),
('JKBVNAF156A123456', 'Ninja', 0.9, 150, 14000.00, 'Sport');

INSERT INTO Bicycle (serial_number, model, gear_count, price, type) VALUES
('SN123456789', 'Domane', 22, 3500.00, 'Road'),
('SN987654321', 'Defy', 20, 3000.00, 'Road'),
('SN456789123', 'Stumpjumper', 30, 4000.00, 'Mountain');

-- Задача 1. Берем только спортивные мотоциклы, которые проходят по мощности и цене.
SELECT
    v.maker,
    m.model
FROM Motorcycle AS m
JOIN Vehicle AS v ON v.model = m.model
WHERE m.horsepower > 150
  AND m.price < 20000
  AND m.type = 'Sport'
ORDER BY m.horsepower DESC;

-- Задача 2. Склеиваем три разных типа транспорта в один общий список.
SELECT
    maker,
    model,
    horsepower,
    engine_capacity,
    vehicle_type
FROM (
    SELECT v.maker, c.model, c.horsepower, c.engine_capacity, 'Car' AS vehicle_type
    FROM Car AS c
    JOIN Vehicle AS v ON v.model = c.model
    WHERE c.horsepower > 150
      AND c.engine_capacity < 3
      AND c.price < 35000

    UNION ALL

    SELECT v.maker, m.model, m.horsepower, m.engine_capacity, 'Motorcycle' AS vehicle_type
    FROM Motorcycle AS m
    JOIN Vehicle AS v ON v.model = m.model
    WHERE m.horsepower > 150
      AND m.engine_capacity < 1.5
      AND m.price < 20000

    UNION ALL

    SELECT v.maker, b.model, NULL::INT AS horsepower, NULL::DECIMAL(4, 2) AS engine_capacity, 'Bicycle' AS vehicle_type
    FROM Bicycle AS b
    JOIN Vehicle AS v ON v.model = b.model
    WHERE b.gear_count > 18
      AND b.price < 4000
) AS all_vehicles
ORDER BY horsepower DESC NULLS LAST;
