-- MySQL-версия решений. Схему и тестовые INSERT можно взять из текста задания без изменений.

-- Задача 1.
WITH RECURSIVE employee_tree AS (
    SELECT EmployeeID, Name, ManagerID, DepartmentID, RoleID
    FROM Employees
    WHERE EmployeeID = 1

    UNION ALL

    SELECT e.EmployeeID, e.Name, e.ManagerID, e.DepartmentID, e.RoleID
    FROM Employees AS e
    JOIN employee_tree AS et ON e.ManagerID = et.EmployeeID
),
project_names AS (
    SELECT e.EmployeeID, GROUP_CONCAT(DISTINCT p.ProjectName ORDER BY p.ProjectName SEPARATOR ', ') AS ProjectNames
    FROM Employees AS e
    JOIN Projects AS p ON p.DepartmentID = e.DepartmentID
    GROUP BY e.EmployeeID
),
task_names AS (
    SELECT AssignedTo AS EmployeeID,
           GROUP_CONCAT(TaskName ORDER BY CONVERT(TaskName USING utf8mb4) COLLATE utf8mb4_bin SEPARATOR ', ') AS TaskNames
    FROM Tasks
    GROUP BY AssignedTo
)
SELECT
    et.EmployeeID,
    et.Name AS EmployeeName,
    et.ManagerID,
    d.DepartmentName,
    r.RoleName,
    pn.ProjectNames,
    tn.TaskNames
FROM employee_tree AS et
JOIN Departments AS d ON d.DepartmentID = et.DepartmentID
JOIN Roles AS r ON r.RoleID = et.RoleID
LEFT JOIN project_names AS pn ON pn.EmployeeID = et.EmployeeID
LEFT JOIN task_names AS tn ON tn.EmployeeID = et.EmployeeID
ORDER BY et.Name COLLATE utf8mb4_ru_0900_ai_ci;

-- Задача 2.
WITH RECURSIVE employee_tree AS (
    SELECT EmployeeID, Name, ManagerID, DepartmentID, RoleID
    FROM Employees
    WHERE EmployeeID = 1

    UNION ALL

    SELECT e.EmployeeID, e.Name, e.ManagerID, e.DepartmentID, e.RoleID
    FROM Employees AS e
    JOIN employee_tree AS et ON e.ManagerID = et.EmployeeID
),
project_names AS (
    SELECT e.EmployeeID, GROUP_CONCAT(DISTINCT p.ProjectName ORDER BY p.ProjectName SEPARATOR ', ') AS ProjectNames
    FROM Employees AS e
    JOIN Projects AS p ON p.DepartmentID = e.DepartmentID
    GROUP BY e.EmployeeID
),
task_stats AS (
    SELECT AssignedTo AS EmployeeID,
           GROUP_CONCAT(TaskName ORDER BY CONVERT(TaskName USING utf8mb4) COLLATE utf8mb4_bin SEPARATOR ', ') AS TaskNames,
           COUNT(*) AS TotalTasks
    FROM Tasks
    GROUP BY AssignedTo
),
direct_subordinates AS (
    SELECT ManagerID AS EmployeeID, COUNT(*) AS TotalSubordinates
    FROM Employees
    WHERE ManagerID IS NOT NULL
    GROUP BY ManagerID
)
SELECT
    et.EmployeeID,
    et.Name AS EmployeeName,
    et.ManagerID,
    d.DepartmentName,
    r.RoleName,
    pn.ProjectNames,
    ts.TaskNames,
    COALESCE(ts.TotalTasks, 0) AS TotalTasks,
    COALESCE(ds.TotalSubordinates, 0) AS TotalSubordinates
FROM employee_tree AS et
JOIN Departments AS d ON d.DepartmentID = et.DepartmentID
JOIN Roles AS r ON r.RoleID = et.RoleID
LEFT JOIN project_names AS pn ON pn.EmployeeID = et.EmployeeID
LEFT JOIN task_stats AS ts ON ts.EmployeeID = et.EmployeeID
LEFT JOIN direct_subordinates AS ds ON ds.EmployeeID = et.EmployeeID
ORDER BY et.Name COLLATE utf8mb4_ru_0900_ai_ci;

-- Задача 3.
WITH RECURSIVE subordinate_tree AS (
    SELECT ManagerID AS manager_id, EmployeeID AS subordinate_id
    FROM Employees
    WHERE ManagerID IS NOT NULL

    UNION ALL

    SELECT st.manager_id, e.EmployeeID
    FROM subordinate_tree AS st
    JOIN Employees AS e ON e.ManagerID = st.subordinate_id
),
subordinate_counts AS (
    SELECT manager_id AS EmployeeID, COUNT(*) AS TotalSubordinates
    FROM subordinate_tree
    GROUP BY manager_id
),
project_names AS (
    SELECT e.EmployeeID, GROUP_CONCAT(DISTINCT p.ProjectName ORDER BY p.ProjectName SEPARATOR ', ') AS ProjectNames
    FROM Employees AS e
    JOIN Projects AS p ON p.DepartmentID = e.DepartmentID
    GROUP BY e.EmployeeID
),
task_names AS (
    SELECT AssignedTo AS EmployeeID,
           GROUP_CONCAT(TaskName ORDER BY CONVERT(TaskName USING utf8mb4) COLLATE utf8mb4_bin SEPARATOR ', ') AS TaskNames
    FROM Tasks
    GROUP BY AssignedTo
)
SELECT
    e.EmployeeID,
    e.Name AS EmployeeName,
    e.ManagerID,
    d.DepartmentName,
    r.RoleName,
    pn.ProjectNames,
    tn.TaskNames,
    sc.TotalSubordinates
FROM Employees AS e
JOIN Roles AS r ON r.RoleID = e.RoleID
JOIN Departments AS d ON d.DepartmentID = e.DepartmentID
JOIN subordinate_counts AS sc ON sc.EmployeeID = e.EmployeeID
LEFT JOIN project_names AS pn ON pn.EmployeeID = e.EmployeeID
LEFT JOIN task_names AS tn ON tn.EmployeeID = e.EmployeeID
WHERE r.RoleName = 'Менеджер'
  AND sc.TotalSubordinates > 0
ORDER BY e.EmployeeID;
