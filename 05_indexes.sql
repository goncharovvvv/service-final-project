
/* 1. Удаляем старую тестовую таблицу, если она есть */

DROP TABLE IF EXISTS repairs_test;


/* 2. Создаём копию данных с 10 000 строками */

CREATE TABLE repairs_test AS
SELECT
    r.device_id,
    r.technician_id,
    r.problem_description,
    r.repair_status,
    r.repair_cost,
    r.created_at,
    r.completed_at
FROM repairs r
CROSS JOIN generate_series(1, 500);


/* 3. Проверяем количество записей */

SELECT COUNT(*) AS total_rows
FROM repairs_test;


/* 4. Анализируем таблицу */

ANALYZE repairs_test;


/* 5. Проверяем скорость ДО создания индекса */

EXPLAIN ANALYZE
SELECT *
FROM repairs_test
WHERE repair_cost = 6500;


/* 6. Создаём два B-tree индекса */

CREATE INDEX idx_repairs_test_cost
ON repairs_test USING BTREE (repair_cost);

CREATE INDEX idx_repairs_test_status
ON repairs_test USING BTREE (repair_status);


/* 7. Повторно анализируем таблицу */

ANALYZE repairs_test;


/* 8. Проверяем скорость ПОСЛЕ создания индекса */

EXPLAIN ANALYZE
SELECT *
FROM repairs_test
WHERE repair_cost = 6500;


/* 9. Проверяем второй индекс */

EXPLAIN ANALYZE
SELECT *
FROM repairs_test
WHERE repair_status = 'completed';

