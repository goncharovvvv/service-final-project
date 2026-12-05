
/* 1. Проверяем INSERT, UPDATE и DELETE через ROLLBACK */

BEGIN;

-- Смотрим клиента до изменений
SELECT * FROM clients WHERE id = 1;

-- Добавляем тестового клиента
INSERT INTO clients (first_name, last_name, phone, email)
VALUES ('Тест', 'Тестов', '+77019999999', 'test@mail.com');

-- Изменяем существующего клиента
UPDATE clients
SET last_name = 'Проверка'
WHERE id = 1;

-- Удаляем тестовую оплату
DELETE FROM payments
WHERE id = 1;

-- Проверяем изменения внутри транзакции
SELECT * FROM clients WHERE id = 1;
SELECT * FROM clients WHERE phone = '+77019999999';
SELECT * FROM payments WHERE id = 1;

-- Отменяем все изменения
ROLLBACK;


/* 2. Проверяем, что изменения отменились */

SELECT * FROM clients WHERE id = 1;
SELECT * FROM clients WHERE phone = '+77019999999';
SELECT * FROM payments WHERE id = 1;


/* 3. Проверяем постоянное сохранение через COMMIT */

BEGIN;

INSERT INTO clients (first_name, last_name, phone, email)
VALUES ('Тестовый', 'Клиент', '+77019999998', 'commit@mail.com');

COMMIT;

-- Проверяем сохранённую запись
SELECT *
FROM clients
WHERE phone = '+77019999998';


/* 4. Проверяем ограничение CHECK */

/* Следующий запрос должен выдать ошибку:
INSERT INTO repairs (device_id, problem_description, repair_cost)
VALUES (1, 'Тест отрицательной цены', -100);
*/


/* 5. Проверяем ограничение FOREIGN KEY */

/* Следующий запрос должен выдать ошибку:
INSERT INTO repairs (device_id, problem_description)
VALUES (9999, 'Тест несуществующего устройства');
*/
