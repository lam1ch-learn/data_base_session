-- MySQL-версия решений. Схему и тестовые INSERT можно взять из текста задания без изменений.

-- Задача 1.
WITH car_stats AS (
    SELECT c.name AS car_name, c.class AS car_class,
           CAST(AVG(r.position) AS DECIMAL(10, 4)) AS average_position, COUNT(*) AS race_count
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

-- Задача 2.
WITH car_stats AS (
    SELECT c.name AS car_name, c.class AS car_class, CAST(AVG(r.position) AS DECIMAL(10, 4)) AS average_position, COUNT(*) AS race_count
    FROM Cars AS c
    JOIN Results AS r ON r.car = c.name
    GROUP BY c.name, c.class
)
SELECT cs.car_name, cs.car_class, cs.average_position, cs.race_count, cl.country AS car_country
FROM car_stats AS cs
JOIN Classes AS cl ON cl.class = cs.car_class
ORDER BY cs.average_position, cs.car_name
LIMIT 1;

-- Задача 3.
WITH car_stats AS (
    SELECT c.name AS car_name, c.class AS car_class, CAST(AVG(r.position) AS DECIMAL(10, 4)) AS average_position, COUNT(*) AS race_count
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

-- Задача 4.
WITH car_stats AS (
    SELECT c.name AS car_name, c.class AS car_class, CAST(AVG(r.position) AS DECIMAL(10, 4)) AS average_position, COUNT(*) AS race_count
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
    SELECT c.name AS car_name, c.class AS car_class, CAST(AVG(r.position) AS DECIMAL(10, 4)) AS average_position, COUNT(*) AS race_count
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
