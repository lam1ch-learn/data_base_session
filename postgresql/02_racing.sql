DROP TABLE IF EXISTS Results;
DROP TABLE IF EXISTS Races;
DROP TABLE IF EXISTS Cars;
DROP TABLE IF EXISTS Classes;

CREATE TABLE Classes (
    class VARCHAR(100) NOT NULL,
    type VARCHAR(20) NOT NULL CHECK (type IN ('Racing', 'Street')),
    country VARCHAR(100) NOT NULL,
    numDoors INT NOT NULL,
    engineSize DECIMAL(3, 1) NOT NULL,
    weight INT NOT NULL,
    PRIMARY KEY (class)
);

CREATE TABLE Cars (
    name VARCHAR(100) NOT NULL,
    class VARCHAR(100) NOT NULL,
    year INT NOT NULL,
    PRIMARY KEY (name),
    FOREIGN KEY (class) REFERENCES Classes(class)
);

CREATE TABLE Races (
    name VARCHAR(100) NOT NULL,
    date DATE NOT NULL,
    PRIMARY KEY (name)
);

CREATE TABLE Results (
    car VARCHAR(100) NOT NULL,
    race VARCHAR(100) NOT NULL,
    position INT NOT NULL,
    PRIMARY KEY (car, race),
    FOREIGN KEY (car) REFERENCES Cars(name),
    FOREIGN KEY (race) REFERENCES Races(name)
);

INSERT INTO Classes (class, type, country, numDoors, engineSize, weight) VALUES
('SportsCar', 'Racing', 'USA', 2, 3.5, 1500),
('Sedan', 'Street', 'Germany', 4, 2.0, 1200),
('SUV', 'Street', 'Japan', 4, 2.5, 1800),
('Hatchback', 'Street', 'France', 5, 1.6, 1100),
('Convertible', 'Racing', 'Italy', 2, 3.0, 1300),
('Coupe', 'Street', 'USA', 2, 2.5, 1400),
('Luxury Sedan', 'Street', 'Germany', 4, 3.0, 1600),
('Pickup', 'Street', 'USA', 2, 2.8, 2000);

INSERT INTO Cars (name, class, year) VALUES
('Ford Mustang', 'SportsCar', 2020),
('BMW 3 Series', 'Sedan', 2019),
('Toyota RAV4', 'SUV', 2021),
('Renault Clio', 'Hatchback', 2020),
('Ferrari 488', 'Convertible', 2019),
('Chevrolet Camaro', 'Coupe', 2021),
('Mercedes-Benz S-Class', 'Luxury Sedan', 2022),
('Ford F-150', 'Pickup', 2021),
('Audi A4', 'Sedan', 2018),
('Nissan Rogue', 'SUV', 2020);

INSERT INTO Races (name, date) VALUES
('Indy 500', '2023-05-28'),
('Le Mans', '2023-06-10'),
('Monaco Grand Prix', '2023-05-28'),
('Daytona 500', '2023-02-19'),
('Spa 24 Hours', '2023-07-29'),
('Bathurst 1000', '2023-10-08'),
('Nürburgring 24 Hours', '2023-06-17'),
('Pikes Peak International Hill Climb', '2023-06-25');

INSERT INTO Results (car, race, position) VALUES
('Ford Mustang', 'Indy 500', 1),
('BMW 3 Series', 'Le Mans', 3),
('Toyota RAV4', 'Monaco Grand Prix', 2),
('Renault Clio', 'Daytona 500', 5),
('Ferrari 488', 'Le Mans', 1),
('Chevrolet Camaro', 'Monaco Grand Prix', 4),
('Mercedes-Benz S-Class', 'Spa 24 Hours', 2),
('Ford F-150', 'Bathurst 1000', 6),
('Audi A4', 'Nürburgring 24 Hours', 8),
('Nissan Rogue', 'Pikes Peak International Hill Climb', 3);

-- Задача 1. Сначала считаем среднюю позицию каждой машины, потом выбираем лучших внутри класса.
WITH car_stats AS (
    SELECT c.name AS car_name, c.class AS car_class,
           AVG(r.position)::DECIMAL(10, 4) AS average_position, COUNT(*) AS race_count
    FROM Cars AS c
    JOIN Results AS r ON r.car = c.name
    GROUP BY c.name, c.class
),
best_by_class AS (
    SELECT car_class, MIN(average_position) AS best_average_position
    FROM car_stats
    GROUP BY car_class
)
SELECT cs.car_name, cs.car_class, cs.average_position, cs.race_count
FROM car_stats AS cs
JOIN best_by_class AS b ON b.car_class = cs.car_class
                    AND b.best_average_position = cs.average_position
ORDER BY cs.average_position;

-- Задача 2. Лучший автомобиль среди всех; при ничьей побеждает алфавит.
WITH car_stats AS (
    SELECT c.name AS car_name, c.class AS car_class, AVG(r.position)::DECIMAL(10, 4) AS average_position, COUNT(*) AS race_count
    FROM Cars AS c
    JOIN Results AS r ON r.car = c.name
    GROUP BY c.name, c.class
)
SELECT cs.car_name, cs.car_class, cs.average_position, cs.race_count, cl.country AS car_country
FROM car_stats AS cs
JOIN Classes AS cl ON cl.class = cs.car_class
ORDER BY cs.average_position, cs.car_name
LIMIT 1;

-- Задача 3. Ищем классы с лучшей средней позицией и показываем машины из этих классов.
WITH car_stats AS (
    SELECT c.name AS car_name, c.class AS car_class, AVG(r.position)::DECIMAL(10, 4) AS average_position, COUNT(*) AS race_count
    FROM Cars AS c
    JOIN Results AS r ON r.car = c.name
    GROUP BY c.name, c.class
),
class_stats AS (
    SELECT
        car_class,
        SUM(average_position * race_count) / SUM(race_count) AS class_average_position,
        SUM(race_count) AS total_races
    FROM car_stats
    GROUP BY car_class
),
best_classes AS (
    SELECT car_class
    FROM class_stats
    WHERE class_average_position = (SELECT MIN(class_average_position) FROM class_stats)
)
SELECT cs.car_name, cs.car_class, cs.average_position, cs.race_count, cl.country AS car_country, cls.total_races
FROM car_stats AS cs
JOIN best_classes AS bc ON bc.car_class = cs.car_class
JOIN class_stats AS cls ON cls.car_class = cs.car_class
JOIN Classes AS cl ON cl.class = cs.car_class
ORDER BY cs.average_position, cs.car_name;

-- Задача 4. Оставляем только классы с минимум двумя машинами и машины лучше среднего по своему классу.
WITH car_stats AS (
    SELECT c.name AS car_name, c.class AS car_class, AVG(r.position)::DECIMAL(10, 4) AS average_position, COUNT(*) AS race_count
    FROM Cars AS c
    JOIN Results AS r ON r.car = c.name
    GROUP BY c.name, c.class
),
class_stats AS (
    SELECT car_class, AVG(average_position) AS class_average_position, COUNT(*) AS cars_in_class
    FROM car_stats
    GROUP BY car_class
)
SELECT cs.car_name, cs.car_class, cs.average_position, cs.race_count, cl.country AS car_country
FROM car_stats AS cs
JOIN class_stats AS cls ON cls.car_class = cs.car_class
JOIN Classes AS cl ON cl.class = cs.car_class
WHERE cls.cars_in_class >= 2
  AND cs.average_position < cls.class_average_position
ORDER BY LOWER(cs.car_class), cs.average_position;

-- Задача 5. В ожидаемом выводе low_position_count считается как размер класса,
-- а строки показываются только для машин со средней позицией хуже 3.0.
WITH car_stats AS (
    SELECT c.name AS car_name, c.class AS car_class, AVG(r.position)::DECIMAL(10, 4) AS average_position, COUNT(*) AS race_count
    FROM Cars AS c
    JOIN Results AS r ON r.car = c.name
    GROUP BY c.name, c.class
),
class_bad_stats AS (
    SELECT car_class, SUM(race_count) AS total_races, COUNT(*) AS low_position_count
    FROM car_stats
    GROUP BY car_class
    HAVING SUM(CASE WHEN average_position > 3.0 THEN 1 ELSE 0 END) > 0
)
SELECT cs.car_name, cs.car_class, cs.average_position, cs.race_count, cl.country AS car_country,
       cbs.total_races, cbs.low_position_count
FROM car_stats AS cs
JOIN class_bad_stats AS cbs ON cbs.car_class = cs.car_class
JOIN Classes AS cl ON cl.class = cs.car_class
WHERE cs.average_position > 3.0
ORDER BY cbs.low_position_count DESC, cs.car_class, cs.car_name;
