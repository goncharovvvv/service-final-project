
/* 1. КЛИЕНТЫ */

INSERT INTO clients (first_name, last_name, phone, email)
VALUES
('Максим Евгеньевич', 'Егорин', '+77010000001', 'egorin@mail.com'),
('Глеб Алексеевич', 'Карабцов', '+77010000002', 'karabtsov@mail.com'),
('Сергей Юрьевич', 'Ким', '+77010000003', 'kim@mail.com'),
('Наиль Есенгазиевич', 'Кудайбергенов', '+77010000004', 'kudaibergenov@mail.com'),
('Максим Анатольевич', 'Любимов', '+77010000005', 'lyubimov@mail.com'),
('Ақжол Арманұлы', 'Мейрбек', '+77010000006', 'meirbek@mail.com'),
('Тимур Канатович', 'Муратханов', '+77010000007', 'muratkhanov@mail.com'),
('Анастасия Евгеньевна', 'Мушинская', '+77010000008', 'mushinskaya@mail.com'),
('Олег Вячеславович', 'Окульский', '+77010000009', 'okulsky@mail.com'),
('Салих Шерьязович', 'Тлемисов', '+77010000010', 'tlemisov@mail.com'),
('Бахтияр Тахирович', 'Хасанов', '+77010000011', 'khasanov@mail.com'),
('Вадим Станиславович', 'Чернышов', '+77010000012', 'chernyshov@mail.com'),
('Руслан Талгатович', 'Шалбаев', '+77010000013', 'shalbaev@mail.com'),
('Вадим Сергеевич', 'Швецов', '+77010000014', 'shvetsov@mail.com');


/* 2. УСТРОЙСТВА */

INSERT INTO devices
(client_id, device_type, brand, model, serial_number)
VALUES
(1, 'Laptop', 'ASUS', 'TUF Gaming', 'ASUS001'),
(2, 'Phone', 'Apple', 'iPhone 14', 'APPLE001'),
(3, 'Laptop', 'Lenovo', 'IdeaPad 3', 'LENOVO001'),
(4, 'Phone', 'Samsung', 'Galaxy S23', 'SAMSUNG001'),
(5, 'Laptop', 'HP', 'Pavilion', 'HP001'),
(6, 'Phone', 'Xiaomi', 'Redmi Note 12', 'XIAOMI001'),
(7, 'Laptop', 'Acer', 'Nitro 5', 'ACER001'),
(8, 'Phone', 'Apple', 'iPhone 13', 'APPLE002'),
(9, 'Laptop', 'Dell', 'Inspiron', NULL),
(10, 'Phone', 'Samsung', 'Galaxy A54', 'SAMSUNG002'),
(11, 'Laptop', 'MSI', 'Katana', 'MSI001'),
(12, 'Phone', 'Google', 'Pixel 8', 'GOOGLE001'),
(13, 'Laptop', 'ASUS', 'ROG Strix', 'ASUS002'),
(14, 'Phone', 'Xiaomi', 'Poco X5', 'XIAOMI002');



/* 3. МАСТЕРА */

INSERT INTO technicians
(first_name, last_name, specialization, phone, experience_years)
VALUES
('Исмаил Бахтиярович', 'Азизов', 'Laptop repair', '+77020000001', 5),
('Никита Витальевич', 'Вяткин', 'Phone repair', '+77020000002', 3),
('Александр Сергеевич', 'Гладышев', 'Electronics', '+77020000003', 7),
('Степан Николаевич', 'Гончаров', 'Hardware repair', '+77020000004', 2),
('Владислав Владимирович', 'Гуров', 'Software repair', '+77020000005', 4);


/* 4. ЗАЯВКИ НА РЕМОНТ */

INSERT INTO repairs
(device_id, technician_id, problem_description,
 repair_status, repair_cost, completed_at)
SELECT
    ((n - 1) % 14) + 1,
    CASE
        WHEN n = 20 THEN NULL
        ELSE ((n - 1) % 4) + 1
    END,
    'Ремонт устройства №' || n,
    CASE
        WHEN n % 4 = 0 THEN 'completed'
        WHEN n % 4 = 1 THEN 'in_progress'
        WHEN n % 4 = 2 THEN 'new'
        ELSE 'cancelled'
    END,
    5000 + n * 1500,
    CASE
        WHEN n % 4 = 0 THEN CURRENT_TIMESTAMP
        ELSE NULL
    END
FROM generate_series(1, 20) AS n;


/* 5. ОПЛАТЫ */

INSERT INTO payments (repair_id, amount, payment_method)
SELECT
    id,
    repair_cost,
    CASE
        WHEN id % 2 = 0 THEN 'card'
        ELSE 'cash'
    END
FROM repairs
WHERE repair_status = 'completed';
