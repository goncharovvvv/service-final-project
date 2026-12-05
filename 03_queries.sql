
/* 1. Поиск ремонтов по стоимости */

SELECT *
FROM repairs
WHERE repair_cost BETWEEN 10000 AND 30000
ORDER BY repair_cost DESC
LIMIT 10;


/* 2. Поиск устройств по бренду и модели */

SELECT DISTINCT brand, model
FROM devices
WHERE brand IN ('Apple', 'Samsung', 'ASUS')
AND model ILIKE '%iPhone%'
ORDER BY brand;


/* 3. Проверка NULL и CASE */

SELECT
    id,
    problem_description,
    technician_id,
    CASE
        WHEN technician_id IS NULL THEN 'Мастер не назначен'
        ELSE 'Мастер назначен'
    END AS technician_status
FROM repairs
WHERE completed_at IS NULL;


/* 4. INNER JOIN: клиенты, устройства, ремонты и мастера */

SELECT
    c.first_name,
    c.last_name,
    d.brand,
    d.model,
    r.problem_description,
    r.repair_status,
    t.first_name AS technician
FROM clients c
INNER JOIN devices d ON c.id = d.client_id
INNER JOIN repairs r ON d.id = r.device_id
INNER JOIN technicians t ON r.technician_id = t.id;


/* 5. LEFT JOIN: клиенты без ремонтов */

SELECT
    c.id,
    c.first_name,
    c.last_name
FROM clients c
LEFT JOIN devices d ON c.id = d.client_id
LEFT JOIN repairs r ON d.id = r.device_id
WHERE r.id IS NULL;


/* 6. GROUP BY: статистика по мастерам */

SELECT
    t.first_name,
    t.last_name,
    COUNT(r.id) AS repairs_count,
    SUM(r.repair_cost) AS total_cost,
    AVG(r.repair_cost) AS average_cost
FROM technicians t
LEFT JOIN repairs r ON t.id = r.technician_id
GROUP BY t.id, t.first_name, t.last_name;


/* 7. HAVING: мастера с двумя и более заявками */

SELECT
    t.first_name,
    t.last_name,
    COUNT(r.id) AS repairs_count
FROM technicians t
INNER JOIN repairs r ON t.id = r.technician_id
GROUP BY t.id, t.first_name, t.last_name
HAVING COUNT(r.id) >= 2;


/* 8. Подзапрос: ремонты дороже средней стоимости */

SELECT *
FROM repairs
WHERE repair_cost > (
    SELECT AVG(repair_cost)
    FROM repairs
);


/* 9. CTE: количество ремонтов по статусам */

WITH repair_statistics AS (
    SELECT
        repair_status,
        COUNT(*) AS total_repairs
    FROM repairs
    GROUP BY repair_status
)
SELECT *
FROM repair_statistics
ORDER BY total_repairs DESC;


/* 10. ROW_NUMBER: нумерация ремонтов каждого мастера */

SELECT
    technician_id,
    id AS repair_id,
    repair_status,
    repair_cost,
    ROW_NUMBER() OVER (
        PARTITION BY technician_id
        ORDER BY id
    ) AS repair_number
FROM repairs;
