-- Используем базу данных
USE autopartsdocs;

-- ============================================
-- 1. ДОБАВЛЯЕМ АВТОМОБИЛЬ SEAT IBIZA 2015
-- ============================================

-- Проверяем, есть ли уже такой автомобиль
INSERT IGNORE INTO cars (vin, brand, model, year, engine, transmission) VALUES
('VSSZZZ6JZFR000034', 'Seat', 'Ibiza', 2015, '1.0 TSI', '5-speed Manual'),
('VSSZZZ6JZFR000035', 'Seat', 'Ibiza', 2015, '1.2 TSI', '6-speed Manual'),
('VSSZZZ6JZFR000036', 'Seat', 'Ibiza', 2015, '1.4 TDI', '5-speed Manual'),
('VSSZZZ6JZFR000037', 'Seat', 'Ibiza', 2015, '1.4 TSI', '7-speed DSG'),
('VSSZZZ6JZFR000038', 'Seat', 'Ibiza', 2015, '1.6 TDI', '6-speed Manual');

-- Получаем ID автомобиля (возьмём первый)
SET @car_id = (SELECT id FROM cars WHERE brand = 'Seat' AND model = 'Ibiza' AND year = 2015 LIMIT 1);

-- ============================================
-- 2. ДОБАВЛЯЕМ КОМПЛЕКТАЦИИ
-- ============================================

INSERT IGNORE INTO configurations (car_id, name, country) VALUES
(@car_id, 'Reference', 'Spain'),
(@car_id, 'Style', 'Spain'),
(@car_id, 'FR', 'Spain'),
(@car_id, 'Cupra', 'Spain'),
(@car_id, 'Xcellence', 'Spain');

-- Получаем ID комплектации FR
SET @config_id = (SELECT id FROM configurations WHERE car_id = @car_id AND name = 'FR' LIMIT 1);

-- ============================================
-- 3. ПОЛУЧАЕМ ID ГРУППЫ СИСТЕМ "Двигатель"
-- ============================================

SET @engine_group_id = (SELECT id FROM system_groups WHERE code = 'engine' LIMIT 1);

-- ============================================
-- 4. ДОБАВЛЯЕМ СХЕМУ ДВИГАТЕЛЯ
-- ============================================

INSERT IGNORE INTO schemes (config_id, system_group_id, title, image_url, description, hotspot_data) VALUES
(@config_id, @engine_group_id, 'Двигатель 1.0 TSI EA211', '/images/schemes/Seat/Ibiza/2015/FR/engine.png', 'Полная схема двигателя 1.0 TSI EA211 для Seat Ibiza 2015', '{"version": "1.0", "positions": [16,17,15,24,25,26,23,9,8,5,2,0,-6,14,13,10,3,12,11,21,22,19,18,20]}');

-- Получаем ID схемы
SET @scheme_id = (SELECT id FROM schemes WHERE config_id = @config_id AND system_group_id = @engine_group_id LIMIT 1);

-- ============================================
-- 5. ДОБАВЛЯЕМ ДЕТАЛИ ПО ПОЗИЦИЯМ (на основе вашей схемы)
-- ============================================

-- Очищаем старые детали для этой схемы (если есть)
DELETE FROM parts WHERE scheme_id = @scheme_id;

-- Добавляем детали
INSERT INTO parts (oem_number, name, scheme_id, position_number, quantity, description, position_x, position_y) VALUES
('6R0129601B', 'Воздушный фильтр', @scheme_id, 16, 1, 'Корпус воздушного фильтра с фильтрующим элементом', 120, 80),
('04E103464A', 'Клапан PCV', @scheme_id, 17, 1, 'Клапан вентиляции картерных газов', 200, 75),
('04E133201B', 'Впускной коллектор', @scheme_id, 15, 1, 'Впускной коллектор с заслонками', 320, 90),
('04E121600A', 'Водяной насос', @scheme_id, 24, 1, 'Водяной насос охлаждения', 450, 100),
('04E145701H', 'Турбокомпрессор', @scheme_id, 25, 1, 'Турбокомпрессор IHI', 520, 120),
('04E253031G', 'Выпускной коллектор', @scheme_id, 26, 1, 'Выпускной коллектор интегрированный', 600, 140),
('04E115561A', 'Масляный фильтр', @scheme_id, 23, 1, 'Масляный фильтр с клапаном', 380, 180),
('04E103351B', 'Головка блока', @scheme_id, 9, 1, 'Головка блока цилиндров DOHC', 280, 250),
('04E109101A', 'Распредвал', @scheme_id, 8, 2, 'Распределительный вал впускной/выпускной', 350, 280),
('04E107701', 'Поршень', @scheme_id, 5, 3, 'Поршень с кольцами (1.0 TSI 3-цилиндровый)', 440, 310),
('04E105313', 'Шатун', @scheme_id, 2, 3, 'Шатун двигателя', 530, 290),
('04E105021', 'Коленвал', @scheme_id, 0, 1, 'Коленчатый вал', 610, 270),
('04E103085', 'Масляный поддон', @scheme_id, -6, 1, 'Поддон картера двигателя', 680, 250),
('04E903016', 'Генератор', @scheme_id, 14, 1, 'Генератор 14V 140A', 150, 350),
('04E911023', 'Стартер', @scheme_id, 13, 1, 'Стартер 1.1kW', 250, 380),
('04E127025', 'Топливная рампа', @scheme_id, 10, 1, 'Топливная рампа высокого давления', 350, 400),
('04E906036', 'Форсунка', @scheme_id, 3, 3, 'Форсунка топливная GDI', 460, 420),
('04E905601', 'Свеча зажигания', @scheme_id, 12, 3, 'Свеча зажигания NGK', 560, 400),
('04E905110', 'Катушка зажигания', @scheme_id, 11, 3, 'Катушка зажигания', 640, 380),
('6R0121233', 'Расширительный бачок', @scheme_id, 21, 1, 'Бачок расширительный охлаждающей жидкости', 180, 480),
('6R0959655', 'Вентилятор охлаждения', @scheme_id, 22, 2, 'Вентилятор системы охлаждения', 300, 500),
('6R0121273', 'Радиатор', @scheme_id, 19, 1, 'Радиатор охлаждения', 420, 470),
('6R0121283', 'Интеркулер', @scheme_id, 18, 1, 'Промежуточный охладитель наддувочного воздуха', 550, 490),
('6R0959655A', 'Вентилятор радиатора', @scheme_id, 20, 2, 'Вентилятор радиатора охлаждения', 680, 510);

-- ============================================
-- 6. ДОБАВЛЯЕМ ТАКИЕ ЖЕ СХЕМЫ ДЛЯ ДРУГИХ КОМПЛЕКТАЦИЙ
-- ============================================

-- Для комплектации Reference
SET @config_ref = (SELECT id FROM configurations WHERE car_id = @car_id AND name = 'Reference' LIMIT 1);
INSERT IGNORE INTO schemes (config_id, system_group_id, title, image_url, description, hotspot_data) VALUES
(@config_ref, @engine_group_id, 'Двигатель 1.0 TSI EA211', '/images/schemes/Seat/Ibiza/2015/Reference/engine.png', 'Полная схема двигателя 1.0 TSI EA211 для Seat Ibiza 2015', '{"version": "1.0", "positions": [16,17,15,24,25,26,23,9,8,5,2,0,-6,14,13,10,3,12,11,21,22,19,18,20]}');

-- Для комплектации Style
SET @config_style = (SELECT id FROM configurations WHERE car_id = @car_id AND name = 'Style' LIMIT 1);
INSERT IGNORE INTO schemes (config_id, system_group_id, title, image_url, description, hotspot_data) VALUES
(@config_style, @engine_group_id, 'Двигатель 1.0 TSI EA211', '/images/schemes/Seat/Ibiza/2015/Style/engine.png', 'Полная схема двигателя 1.0 TSI EA211 для Seat Ibiza 2015', '{"version": "1.0", "positions": [16,17,15,24,25,26,23,9,8,5,2,0,-6,14,13,10,3,12,11,21,22,19,18,20]}');

-- Для комплектации Cupra
SET @config_cupra = (SELECT id FROM configurations WHERE car_id = @car_id AND name = 'Cupra' LIMIT 1);
INSERT IGNORE INTO schemes (config_id, system_group_id, title, image_url, description, hotspot_data) VALUES
(@config_cupra, @engine_group_id, 'Двигатель 1.4 TSI', '/images/schemes/Seat/Ibiza/2015/Cupra/engine.png', 'Полная схема двигателя 1.4 TSI для Seat Ibiza Cupra 2015', '{"version": "1.0", "positions": [16,17,15,24,25,26,23,9,8,5,2,0,-6,14,13,10,3,12,11,21,22,19,18,20]}');

-- Для комплектации Xcellence
SET @config_xcellence = (SELECT id FROM configurations WHERE car_id = @car_id AND name = 'Xcellence' LIMIT 1);
INSERT IGNORE INTO schemes (config_id, system_group_id, title, image_url, description, hotspot_data) VALUES
(@config_xcellence, @engine_group_id, 'Двигатель 1.0 TSI EA211', '/images/schemes/Seat/Ibiza/2015/Xcellence/engine.png', 'Полная схема двигателя 1.0 TSI EA211 для Seat Ibiza 2015', '{"version": "1.0", "positions": [16,17,15,24,25,26,23,9,8,5,2,0,-6,14,13,10,3,12,11,21,22,19,18,20]}');

-- ============================================
-- 7. ДОБАВЛЯЕМ ТЕСТОВЫЕ ПРЕДЛОЖЕНИЯ ОТ ПРОДАВЦОВ
-- ============================================

-- Получаем ID продавца
SET @seller_id = (SELECT id FROM users WHERE role = 'seller' LIMIT 1);

-- Добавляем предложения для некоторых деталей
INSERT INTO seller_offers (seller_id, part_id, price, condition, stock, delivery_days, contact_phone, contact_email, is_active) VALUES
(@seller_id, (SELECT id FROM parts WHERE oem_number = '04E145701H' LIMIT 1), 25000.00, 'new', 5, 3, '+7 (999) 123-45-67', 'seller@test.com', TRUE),
(@seller_id, (SELECT id FROM parts WHERE oem_number = '04E115561A' LIMIT 1), 850.00, 'new', 20, 2, '+7 (999) 123-45-67', 'seller@test.com', TRUE),
(@seller_id, (SELECT id FROM parts WHERE oem_number = '04E905601' LIMIT 1), 450.00, 'new', 50, 1, '+7 (999) 123-45-67', 'seller@test.com', TRUE);

-- Добавляем предложения б/у деталей
INSERT INTO seller_offers (seller_id, part_id, price, condition, stock, delivery_days, contact_phone, contact_email, is_active) VALUES
(@seller_id, (SELECT id FROM parts WHERE oem_number = '04E145701H' LIMIT 1), 15000.00, 'used', 2, 5, '+7 (999) 123-45-67', 'seller@test.com', TRUE),
(@seller_id, (SELECT id FROM parts WHERE oem_number = '04E103351B' LIMIT 1), 8000.00, 'used', 1, 7, '+7 (999) 123-45-67', 'seller@test.com', TRUE);

-- Выводим результат
SELECT '✅ Seat Ibiza 2015 успешно добавлен в базу данных!' AS Status;
SELECT COUNT(*) AS 'Количество добавленных деталей' FROM parts WHERE scheme_id = @scheme_id;
EOFcat > seat_ibiza_2015.sql << 'EOF'
-- Используем базу данных
USE autopartsdocs;

-- ============================================
-- 1. ДОБАВЛЯЕМ АВТОМОБИЛЬ SEAT IBIZA 2015
-- ============================================

-- Проверяем, есть ли уже такой автомобиль
INSERT IGNORE INTO cars (vin, brand, model, year, engine, transmission) VALUES
('VSSZZZ6JZFR000034', 'Seat', 'Ibiza', 2015, '1.0 TSI', '5-speed Manual'),
('VSSZZZ6JZFR000035', 'Seat', 'Ibiza', 2015, '1.2 TSI', '6-speed Manual'),
('VSSZZZ6JZFR000036', 'Seat', 'Ibiza', 2015, '1.4 TDI', '5-speed Manual'),
('VSSZZZ6JZFR000037', 'Seat', 'Ibiza', 2015, '1.4 TSI', '7-speed DSG'),
('VSSZZZ6JZFR000038', 'Seat', 'Ibiza', 2015, '1.6 TDI', '6-speed Manual');

-- Получаем ID автомобиля (возьмём первый)
SET @car_id = (SELECT id FROM cars WHERE brand = 'Seat' AND model = 'Ibiza' AND year = 2015 LIMIT 1);

-- ============================================
-- 2. ДОБАВЛЯЕМ КОМПЛЕКТАЦИИ
-- ============================================

INSERT IGNORE INTO configurations (car_id, name, country) VALUES
(@car_id, 'Reference', 'Spain'),
(@car_id, 'Style', 'Spain'),
(@car_id, 'FR', 'Spain'),
(@car_id, 'Cupra', 'Spain'),
(@car_id, 'Xcellence', 'Spain');

-- Получаем ID комплектации FR
SET @config_id = (SELECT id FROM configurations WHERE car_id = @car_id AND name = 'FR' LIMIT 1);

-- ============================================
-- 3. ПОЛУЧАЕМ ID ГРУППЫ СИСТЕМ "Двигатель"
-- ============================================

SET @engine_group_id = (SELECT id FROM system_groups WHERE code = 'engine' LIMIT 1);

-- ============================================
-- 4. ДОБАВЛЯЕМ СХЕМУ ДВИГАТЕЛЯ
-- ============================================

INSERT IGNORE INTO schemes (config_id, system_group_id, title, image_url, description, hotspot_data) VALUES
(@config_id, @engine_group_id, 'Двигатель 1.0 TSI EA211', '/images/schemes/Seat/Ibiza/2015/FR/engine.png', 'Полная схема двигателя 1.0 TSI EA211 для Seat Ibiza 2015', '{"version": "1.0", "positions": [16,17,15,24,25,26,23,9,8,5,2,0,-6,14,13,10,3,12,11,21,22,19,18,20]}');

-- Получаем ID схемы
SET @scheme_id = (SELECT id FROM schemes WHERE config_id = @config_id AND system_group_id = @engine_group_id LIMIT 1);

-- ============================================
-- 5. ДОБАВЛЯЕМ ДЕТАЛИ ПО ПОЗИЦИЯМ (на основе вашей схемы)
-- ============================================

-- Очищаем старые детали для этой схемы (если есть)
DELETE FROM parts WHERE scheme_id = @scheme_id;

-- Добавляем детали
INSERT INTO parts (oem_number, name, scheme_id, position_number, quantity, description, position_x, position_y) VALUES
('6R0129601B', 'Воздушный фильтр', @scheme_id, 16, 1, 'Корпус воздушного фильтра с фильтрующим элементом', 120, 80),
('04E103464A', 'Клапан PCV', @scheme_id, 17, 1, 'Клапан вентиляции картерных газов', 200, 75),
('04E133201B', 'Впускной коллектор', @scheme_id, 15, 1, 'Впускной коллектор с заслонками', 320, 90),
('04E121600A', 'Водяной насос', @scheme_id, 24, 1, 'Водяной насос охлаждения', 450, 100),
('04E145701H', 'Турбокомпрессор', @scheme_id, 25, 1, 'Турбокомпрессор IHI', 520, 120),
('04E253031G', 'Выпускной коллектор', @scheme_id, 26, 1, 'Выпускной коллектор интегрированный', 600, 140),
('04E115561A', 'Масляный фильтр', @scheme_id, 23, 1, 'Масляный фильтр с клапаном', 380, 180),
('04E103351B', 'Головка блока', @scheme_id, 9, 1, 'Головка блока цилиндров DOHC', 280, 250),
('04E109101A', 'Распредвал', @scheme_id, 8, 2, 'Распределительный вал впускной/выпускной', 350, 280),
('04E107701', 'Поршень', @scheme_id, 5, 3, 'Поршень с кольцами (1.0 TSI 3-цилиндровый)', 440, 310),
('04E105313', 'Шатун', @scheme_id, 2, 3, 'Шатун двигателя', 530, 290),
('04E105021', 'Коленвал', @scheme_id, 0, 1, 'Коленчатый вал', 610, 270),
('04E103085', 'Масляный поддон', @scheme_id, -6, 1, 'Поддон картера двигателя', 680, 250),
('04E903016', 'Генератор', @scheme_id, 14, 1, 'Генератор 14V 140A', 150, 350),
('04E911023', 'Стартер', @scheme_id, 13, 1, 'Стартер 1.1kW', 250, 380),
('04E127025', 'Топливная рампа', @scheme_id, 10, 1, 'Топливная рампа высокого давления', 350, 400),
('04E906036', 'Форсунка', @scheme_id, 3, 3, 'Форсунка топливная GDI', 460, 420),
('04E905601', 'Свеча зажигания', @scheme_id, 12, 3, 'Свеча зажигания NGK', 560, 400),
('04E905110', 'Катушка зажигания', @scheme_id, 11, 3, 'Катушка зажигания', 640, 380),
('6R0121233', 'Расширительный бачок', @scheme_id, 21, 1, 'Бачок расширительный охлаждающей жидкости', 180, 480),
('6R0959655', 'Вентилятор охлаждения', @scheme_id, 22, 2, 'Вентилятор системы охлаждения', 300, 500),
('6R0121273', 'Радиатор', @scheme_id, 19, 1, 'Радиатор охлаждения', 420, 470),
('6R0121283', 'Интеркулер', @scheme_id, 18, 1, 'Промежуточный охладитель наддувочного воздуха', 550, 490),
('6R0959655A', 'Вентилятор радиатора', @scheme_id, 20, 2, 'Вентилятор радиатора охлаждения', 680, 510);

-- ============================================
-- 6. ДОБАВЛЯЕМ ТАКИЕ ЖЕ СХЕМЫ ДЛЯ ДРУГИХ КОМПЛЕКТАЦИЙ
-- ============================================

-- Для комплектации Reference
SET @config_ref = (SELECT id FROM configurations WHERE car_id = @car_id AND name = 'Reference' LIMIT 1);
INSERT IGNORE INTO schemes (config_id, system_group_id, title, image_url, description, hotspot_data) VALUES
(@config_ref, @engine_group_id, 'Двигатель 1.0 TSI EA211', '/images/schemes/Seat/Ibiza/2015/Reference/engine.png', 'Полная схема двигателя 1.0 TSI EA211 для Seat Ibiza 2015', '{"version": "1.0", "positions": [16,17,15,24,25,26,23,9,8,5,2,0,-6,14,13,10,3,12,11,21,22,19,18,20]}');

-- Для комплектации Style
SET @config_style = (SELECT id FROM configurations WHERE car_id = @car_id AND name = 'Style' LIMIT 1);
INSERT IGNORE INTO schemes (config_id, system_group_id, title, image_url, description, hotspot_data) VALUES
(@config_style, @engine_group_id, 'Двигатель 1.0 TSI EA211', '/images/schemes/Seat/Ibiza/2015/Style/engine.png', 'Полная схема двигателя 1.0 TSI EA211 для Seat Ibiza 2015', '{"version": "1.0", "positions": [16,17,15,24,25,26,23,9,8,5,2,0,-6,14,13,10,3,12,11,21,22,19,18,20]}');

-- Для комплектации Cupra
SET @config_cupra = (SELECT id FROM configurations WHERE car_id = @car_id AND name = 'Cupra' LIMIT 1);
INSERT IGNORE INTO schemes (config_id, system_group_id, title, image_url, description, hotspot_data) VALUES
(@config_cupra, @engine_group_id, 'Двигатель 1.4 TSI', '/images/schemes/Seat/Ibiza/2015/Cupra/engine.png', 'Полная схема двигателя 1.4 TSI для Seat Ibiza Cupra 2015', '{"version": "1.0", "positions": [16,17,15,24,25,26,23,9,8,5,2,0,-6,14,13,10,3,12,11,21,22,19,18,20]}');

-- Для комплектации Xcellence
SET @config_xcellence = (SELECT id FROM configurations WHERE car_id = @car_id AND name = 'Xcellence' LIMIT 1);
INSERT IGNORE INTO schemes (config_id, system_group_id, title, image_url, description, hotspot_data) VALUES
(@config_xcellence, @engine_group_id, 'Двигатель 1.0 TSI EA211', '/images/schemes/Seat/Ibiza/2015/Xcellence/engine.png', 'Полная схема двигателя 1.0 TSI EA211 для Seat Ibiza 2015', '{"version": "1.0", "positions": [16,17,15,24,25,26,23,9,8,5,2,0,-6,14,13,10,3,12,11,21,22,19,18,20]}');

-- ============================================
-- 7. ДОБАВЛЯЕМ ТЕСТОВЫЕ ПРЕДЛОЖЕНИЯ ОТ ПРОДАВЦОВ
-- ============================================

-- Получаем ID продавца
SET @seller_id = (SELECT id FROM users WHERE role = 'seller' LIMIT 1);

-- Добавляем предложения для некоторых деталей
INSERT INTO seller_offers (seller_id, part_id, price, condition, stock, delivery_days, contact_phone, contact_email, is_active) VALUES
(@seller_id, (SELECT id FROM parts WHERE oem_number = '04E145701H' LIMIT 1), 25000.00, 'new', 5, 3, '+7 (999) 123-45-67', 'seller@test.com', TRUE),
(@seller_id, (SELECT id FROM parts WHERE oem_number = '04E115561A' LIMIT 1), 850.00, 'new', 20, 2, '+7 (999) 123-45-67', 'seller@test.com', TRUE),
(@seller_id, (SELECT id FROM parts WHERE oem_number = '04E905601' LIMIT 1), 450.00, 'new', 50, 1, '+7 (999) 123-45-67', 'seller@test.com', TRUE);

-- Добавляем предложения б/у деталей
INSERT INTO seller_offers (seller_id, part_id, price, condition, stock, delivery_days, contact_phone, contact_email, is_active) VALUES
(@seller_id, (SELECT id FROM parts WHERE oem_number = '04E145701H' LIMIT 1), 15000.00, 'used', 2, 5, '+7 (999) 123-45-67', 'seller@test.com', TRUE),
(@seller_id, (SELECT id FROM parts WHERE oem_number = '04E103351B' LIMIT 1), 8000.00, 'used', 1, 7, '+7 (999) 123-45-67', 'seller@test.com', TRUE);

-- Выводим результат
SELECT '✅ Seat Ibiza 2015 успешно добавлен в базу данных!' AS Status;
SELECT COUNT(*) AS 'Количество добавленных деталей' FROM parts WHERE scheme_id = @scheme_id;
