DROP TABLE IF EXISTS Tasks;
DROP TABLE IF EXISTS Projects;
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Roles;
DROP TABLE IF EXISTS Departments;

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY,
    DepartmentName VARCHAR(100) NOT NULL
);

CREATE TABLE Roles (
    RoleID INT PRIMARY KEY,
    RoleName VARCHAR(100) NOT NULL
);

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Position VARCHAR(100),
    ManagerID INT,
    DepartmentID INT,
    RoleID INT,
    FOREIGN KEY (ManagerID) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID),
    FOREIGN KEY (RoleID) REFERENCES Roles(RoleID)
);

CREATE TABLE Projects (
    ProjectID INT PRIMARY KEY,
    ProjectName VARCHAR(100) NOT NULL,
    StartDate DATE,
    EndDate DATE,
    DepartmentID INT,
    FOREIGN KEY (DepartmentID) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Tasks (
    TaskID INT PRIMARY KEY,
    TaskName VARCHAR(100) NOT NULL,
    AssignedTo INT,
    ProjectID INT,
    FOREIGN KEY (AssignedTo) REFERENCES Employees(EmployeeID),
    FOREIGN KEY (ProjectID) REFERENCES Projects(ProjectID)
);

INSERT INTO Departments (DepartmentID, DepartmentName) VALUES
(1, 'Отдел продаж'),
(2, 'Отдел маркетинга'),
(3, 'IT-отдел'),
(4, 'Отдел разработки'),
(5, 'Отдел поддержки');

INSERT INTO Roles (RoleID, RoleName) VALUES
(1, 'Менеджер'),
(2, 'Директор'),
(3, 'Генеральный директор'),
(4, 'Разработчик'),
(5, 'Специалист по поддержке'),
(6, 'Маркетолог');

INSERT INTO Employees (EmployeeID, Name, Position, ManagerID, DepartmentID, RoleID) VALUES
(1, 'Иван Иванов', 'Генеральный директор', NULL, 1, 3),
(2, 'Петр Петров', 'Директор по продажам', 1, 1, 2),
(3, 'Светлана Светлова', 'Директор по маркетингу', 1, 2, 2),
(4, 'Алексей Алексеев', 'Менеджер по продажам', 2, 1, 1),
(5, 'Мария Мариева', 'Менеджер по маркетингу', 3, 2, 1),
(6, 'Андрей Андреев', 'Разработчик', 1, 4, 4),
(7, 'Елена Еленова', 'Специалист по поддержке', 1, 5, 5),
(8, 'Олег Олегов', 'Менеджер по продукту', 2, 1, 1),
(9, 'Татьяна Татеева', 'Маркетолог', 3, 2, 6),
(10, 'Николай Николаев', 'Разработчик', 6, 4, 4),
(11, 'Ирина Иринина', 'Разработчик', 6, 4, 4),
(12, 'Сергей Сергеев', 'Специалист по поддержке', 7, 5, 5),
(13, 'Кристина Кристинина', 'Менеджер по продажам', 4, 1, 1),
(14, 'Дмитрий Дмитриев', 'Маркетолог', 3, 2, 6),
(15, 'Виктор Викторов', 'Менеджер по продажам', 4, 1, 1),
(16, 'Анастасия Анастасиева', 'Специалист по поддержке', 7, 5, 5),
(17, 'Максим Максимов', 'Разработчик', 6, 4, 4),
(18, 'Людмила Людмилова', 'Специалист по маркетингу', 3, 2, 6),
(19, 'Наталья Натальева', 'Менеджер по продажам', 4, 1, 1),
(20, 'Александр Александров', 'Менеджер по маркетингу', 3, 2, 1),
(21, 'Галина Галина', 'Специалист по поддержке', 7, 5, 5),
(22, 'Павел Павлов', 'Разработчик', 6, 4, 4),
(23, 'Марина Маринина', 'Специалист по маркетингу', 3, 2, 6),
(24, 'Станислав Станиславов', 'Менеджер по продажам', 4, 1, 1),
(25, 'Екатерина Екатеринина', 'Специалист по поддержке', 7, 5, 5),
(26, 'Денис Денисов', 'Разработчик', 6, 4, 4),
(27, 'Ольга Ольгина', 'Маркетолог', 3, 2, 6),
(28, 'Игорь Игорев', 'Менеджер по продукту', 2, 1, 1),
(29, 'Анастасия Анастасиевна', 'Специалист по поддержке', 7, 5, 5),
(30, 'Валентин Валентинов', 'Разработчик', 6, 4, 4);

INSERT INTO Projects (ProjectID, ProjectName, StartDate, EndDate, DepartmentID) VALUES
(1, 'Проект A', '2025-01-01', '2025-12-31', 1),
(2, 'Проект B', '2025-02-01', '2025-11-30', 2),
(3, 'Проект C', '2025-03-01', '2025-10-31', 4),
(4, 'Проект D', '2025-04-01', '2025-09-30', 5),
(5, 'Проект E', '2025-05-01', '2025-08-31', 3);

INSERT INTO Tasks (TaskID, TaskName, AssignedTo, ProjectID) VALUES
(1, 'Задача 1: Подготовка отчета по продажам', 4, 1),
(2, 'Задача 2: Анализ рынка', 9, 2),
(3, 'Задача 3: Разработка нового функционала', 10, 3),
(4, 'Задача 4: Поддержка клиентов', 12, 4),
(5, 'Задача 5: Создание рекламной кампании', 5, 2),
(6, 'Задача 6: Обновление документации', 6, 3),
(7, 'Задача 7: Проведение тренинга для сотрудников', 8, 1),
(8, 'Задача 8: Тестирование нового продукта', 11, 3),
(9, 'Задача 9: Ответы на запросы клиентов', 12, 4),
(10, 'Задача 10: Подготовка маркетинговых материалов', 9, 2),
(11, 'Задача 11: Интеграция с новым API', 10, 3),
(12, 'Задача 12: Настройка системы поддержки', 7, 5),
(13, 'Задача 13: Проведение анализа конкурентов', 9, 2),
(14, 'Задача 14: Создание презентации для клиентов', 4, 1),
(15, 'Задача 15: Обновление сайта', 6, 3);

-- Задача 1. Рекурсией берем всю ветку Ивана Иванова, дальше подтягиваем справочники и агрегаты.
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
    SELECT e.EmployeeID, STRING_AGG(DISTINCT p.ProjectName, ', ' ORDER BY p.ProjectName) AS ProjectNames
    FROM Employees AS e
    JOIN Projects AS p ON p.DepartmentID = e.DepartmentID
    GROUP BY e.EmployeeID
),
task_names AS (
    SELECT AssignedTo AS EmployeeID, STRING_AGG(TaskName, ', ' ORDER BY TaskName) AS TaskNames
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
ORDER BY et.Name;

-- Задача 2. К первому запросу добавляем количество задач и прямых подчиненных.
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
    SELECT e.EmployeeID, STRING_AGG(DISTINCT p.ProjectName, ', ' ORDER BY p.ProjectName) AS ProjectNames
    FROM Employees AS e
    JOIN Projects AS p ON p.DepartmentID = e.DepartmentID
    GROUP BY e.EmployeeID
),
task_stats AS (
    SELECT AssignedTo AS EmployeeID, STRING_AGG(TaskName, ', ' ORDER BY TaskName) AS TaskNames, COUNT(*) AS TotalTasks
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
ORDER BY et.Name;

-- Задача 3. Нужны менеджеры, у которых есть вся цепочка подчиненных, не только первый уровень.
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
    SELECT e.EmployeeID, STRING_AGG(DISTINCT p.ProjectName, ', ' ORDER BY p.ProjectName) AS ProjectNames
    FROM Employees AS e
    JOIN Projects AS p ON p.DepartmentID = e.DepartmentID
    GROUP BY e.EmployeeID
),
task_names AS (
    SELECT AssignedTo AS EmployeeID, STRING_AGG(TaskName, ', ' ORDER BY TaskName) AS TaskNames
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
