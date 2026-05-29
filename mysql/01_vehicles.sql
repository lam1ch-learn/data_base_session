-- MySQL-версия решений. Схему и тестовые INSERT можно взять из текста задания без изменений.

-- Задача 1.
SELECT
    v.maker,
    m.model
FROM Motorcycle AS m
JOIN Vehicle AS v ON v.model = m.model
WHERE m.horsepower > 150
  AND m.price < 20000
  AND m.type = 'Sport'
ORDER BY m.horsepower DESC;

-- Задача 2.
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

    SELECT v.maker, b.model, NULL AS horsepower, NULL AS engine_capacity, 'Bicycle' AS vehicle_type
    FROM Bicycle AS b
    JOIN Vehicle AS v ON v.model = b.model
    WHERE b.gear_count > 18
      AND b.price < 4000
) AS all_vehicles
ORDER BY horsepower IS NULL, horsepower DESC;
