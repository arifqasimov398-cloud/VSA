CREATE TABLE brands (
    brand_id INT PRIMARY KEY,
    brand_name NVARCHAR(50),
    country NVARCHAR(50)
);

CREATE TABLE sellers (
    seller_id INT PRIMARY KEY,
    seller_name NVARCHAR(50),
    city NVARCHAR(50),
    phone NVARCHAR(20)
);

CREATE TABLE cars (
    car_id INT PRIMARY KEY,
    brand_id INT,
    model NVARCHAR(50),
    year INT,
    price DECIMAL(10,2),
    mileage INT,
    fuel_type NVARCHAR(20),
    city NVARCHAR(50),
    seller_id INT,
    listing_date DATE,
    is_sold BIT,

    FOREIGN KEY (brand_id) REFERENCES brands(brand_id),
    FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

INSERT INTO brands (brand_id, brand_name, country) VALUES
(1, N'Toyota', N'Yaponiya'),
(2, N'Mercedes-Benz', N'Almaniya'),
(3, N'BMW', N'Almaniya'),
(4, N'Hyundai', N'Cənubi Koreya'),
(5, N'Kia', N'Cənubi Koreya'),
(6, N'Nissan', N'Yaponiya'),
(7, N'Mazda', N'Yaponiya'),
(8, N'Chevrolet', N'ABŞ'),
(9, N'Lexus', N'Yaponiya'),
(10, N'Volkswagen', N'Almaniya');
INSERT INTO sellers (seller_id, seller_name, city, phone) VALUES
(1, N'Elvin Məmmədov', N'Bakı', N'0501112233'),
(2, N'Rəşad Hüseynov', N'Gəncə', N'0552223344'),
(3, N'Vüsal Əliyev', N'Sumqayıt', N'0703334455'),
(4, N'Tural Quliyev', N'Bakı', N'0554445566'),
(5, N'Samir Rzayev', N'Mingəçevir', N'0505556677'),
(6, N'Orxan İsmayılov', N'Bakı', N'0776667788'),
(7, N'Kamran Nəsirov', N'Şəki', N'0557778899'),
(8, N'Anar Abbasov', N'Gəncə', N'0509998877'),
(9, N'Nicat Fərzəliyev', N'Bakı', N'0558887766'),
(10, N'Rövşən Cəfərov', N'Sumqayıt', N'0707776655'),
(11, N'Elnur Babayev', N'Lənkəran', N'0551234567');
INSERT INTO cars
(car_id, brand_id, model, year, price, mileage, fuel_type, city, seller_id, listing_date, is_sold)
VALUES
(1, 1, N'Camry', 2019, 32000.00, 85000, N'Benzin', N'Bakı', 1, '2025-01-10', 0),
(2, 1, N'Corolla', 2021, 27500.00, 42000, N'Benzin', N'Bakı', 2, '2025-01-15', 1),
(3, 2, N'E200', 2018, 41000.00, 95000, N'Dizel', N'Bakı', 3, '2025-02-02', 0),
(4, 2, N'C180', 2020, 38500.00, 60000, N'Benzin', N'Gəncə', 4, '2025-02-08', 0),
(5, 3, N'X5', 2017, 55000.00, 110000, N'Dizel', N'Bakı', 5, '2025-01-20', 1),
(6, 3, N'320i', 2022, 48000.00, 25000, N'Benzin', N'Sumqayıt', 6, '2025-03-01', 0),
(7, 4, N'Sonata', 2020, 23000.00, 55000, N'Benzin', N'Bakı', 7, '2025-01-28', 0),
(8, 4, N'Elantra', 2019, 19500.00, 70000, N'Benzin', N'Gəncə', 8, '2025-02-14', 1),
(9, 5, N'Rio', 2021, 17800.00, 30000, N'Benzin', N'Bakı', 9, '2025-02-20', 0),
(10, 5, N'Sportage', 2020, 29500.00, 48000, N'Dizel', N'Mingəçevir', 10, '2025-03-05', 0),
(11, 6, N'Qashqai', 2018, 24500.00, 88000, N'Benzin', N'Bakı', 1, '2025-01-05', 1),
(12, 6, N'X-Trail', 2021, 33500.00, 35000, N'Benzin', N'Şəki', 2, '2025-03-10', 0),
(13, 7, N'CX-5', 2019, 28000.00, 65000, N'Benzin', N'Bakı', 3, '2025-02-25', 0),
(14, 7, N'Mazda 6', 2017, 21000.00, 102000, N'Benzin', N'Gəncə', 4, '2025-01-18', 1),
(15, 8, N'Malibu', 2018, 20500.00, 90000, N'Benzin', N'Bakı', 5, '2025-02-11', 0),
(16, 8, N'Cruze', 2016, 14500.00, 120000, N'Benzin', N'Sumqayıt', 6, '2025-01-22', 1),
(17, 9, N'ES300', 2021, 47000.00, 20000, N'Hibrid', N'Bakı', 7, '2025-03-15', 0),
(18, 9, N'RX350', 2019, 52000.00, 58000, N'Benzin', N'Bakı', 8, '2025-02-28', 0),
(19, 10, N'Passat', 2018, 25500.00, 78000, N'Dizel', N'Gəncə', 9, '2025-01-12', 1),
(20, 10, N'Tiguan', 2020, 34000.00, 40000, N'Benzin', N'Bakı', 10, '2025-03-08', 0),
(21, 1, N'RAV4', 2022, 39000.00, 15000, N'Hibrid', N'Bakı', 1, '2025-03-20', 0),
(22, 2, N'GLE350', 2020, 62000.00, 50000, N'Dizel', N'Bakı', 2, '2025-02-05', 0),
(23, 3, N'X3', 2019, 44000.00, 72000, N'Benzin', N'Mingəçevir', 3, '2025-01-30', 1),
(24, 4, N'Tucson', 2021, 31000.00, 28000, N'Benzin', N'Gəncə', 4, '2025-03-12', 0),
(25, 5, N'Seltos', 2022, 26500.00, 18000, N'Benzin', N'Bakı', 5, '2025-03-18', 0),
(26, 6, N'Altima', 2018, 19000.00, 95000, N'Benzin', N'Şəki', 6, '2025-01-08', 1),
(27, 7, N'Mazda 3', 2020, 20500.00, 45000, N'Benzin', N'Bakı', 7, '2025-02-18', 0),
(28, 8, N'Spark', 2017, 9500.00, 80000, N'Benzin', N'Sumqayıt', 8, '2025-01-25', 1),
(29, 9, N'NX200', 2021, 43000.00, 22000, N'Benzin', N'Bakı', 9, '2025-03-22', 0),
(30, 10, N'Jetta', 2019, 22500.00, 62000, N'Benzin', N'Gəncə', 10, '2025-02-22', 0);
SELECT COUNT(*) AS total_elanlar
FROM cars;
SELECT model, price
FROM cars
WHERE price BETWEEN 20000 AND 40000
ORDER BY price;
SELECT model
FROM cars
WHERE model LIKE N'%X%';
SELECT model, city, price
FROM cars
WHERE city IN (N'Bakı', N'Gəncə', N'Sumqayıt')
ORDER BY city;
SELECT DISTINCT city
FROM cars
ORDER BY city;
SELECT TOP 5 model, price
FROM cars
ORDER BY price DESC;
SELECT model, price
FROM cars
ORDER BY price DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;
SELECT b.brand_name, c.model, c.price
FROM cars c
INNER JOIN brands b
    ON c.brand_id = b.brand_id
ORDER BY b.brand_name;

SELECT s.seller_name, s.city, c.model, c.price
FROM sellers s
LEFT JOIN cars c
    ON s.seller_id = c.seller_id
ORDER BY s.seller_name;

SELECT s.seller_name, c.model, c.price
FROM cars c
RIGHT JOIN sellers s
    ON c.seller_id = s.seller_id
ORDER BY s.seller_name;

SELECT s.seller_name, c.model
FROM sellers s
FULL OUTER JOIN cars c
    ON s.seller_id = c.seller_id;

SELECT
    b.brand_name,
    c.model,
    c.price,
    s.seller_name,
    s.city
FROM cars c
INNER JOIN brands b
    ON c.brand_id = b.brand_id
INNER JOIN sellers s
    ON c.seller_id = s.seller_id
ORDER BY b.brand_name, c.price DESC;

SELECT
    b.brand_name,
    COUNT(c.car_id) AS elan_sayi,
    AVG(c.price) AS orta_qiymet
FROM cars c
JOIN brands b
    ON c.brand_id = b.brand_id
GROUP BY b.brand_name
ORDER BY elan_sayi DESC;

SELECT
    b.brand_name,
    COUNT(c.car_id) AS elan_sayi
FROM cars c
JOIN brands b
    ON c.brand_id = b.brand_id
GROUP BY b.brand_name
HAVING COUNT(c.car_id) > 2
ORDER BY elan_sayi DESC;

SELECT
    fuel_type,
    AVG(price) AS orta_qiymet,
    AVG(mileage) AS orta_yurus
FROM cars
GROUP BY fuel_type
HAVING AVG(price) > 25000;

SELECT
    b.country,
    MIN(c.price) AS en_ucuz,
    MAX(c.price) AS en_baha
FROM cars c
JOIN brands b
    ON c.brand_id = b.brand_id
GROUP BY b.country
ORDER BY en_baha DESC;

SELECT
    city,
    SUM(CASE WHEN is_sold = 1 THEN 1 ELSE 0 END) AS satilib,
    SUM(CASE WHEN is_sold = 0 THEN 1 ELSE 0 END) AS satilmayib
FROM cars
GROUP BY city
ORDER BY city;

SELECT model, price
FROM cars
WHERE price > (
    SELECT AVG(price)
    FROM cars
)
ORDER BY price DESC;
SELECT DISTINCT
    s.seller_name,
    s.city
FROM sellers s
JOIN cars c
    ON s.seller_id = c.seller_id
WHERE c.price > (
    SELECT AVG(price)
    FROM cars
);

ALTER TABLE cars
ADD description NVARCHAR(100);

UPDATE cars
SET description = CONCAT(model, N' - ', year, N' il')
WHERE description IS NULL;

ALTER TABLE cars
ALTER COLUMN description NVARCHAR(150);

ALTER TABLE cars
DROP COLUMN description;

CREATE TABLE demo_logs (
    log_id INT PRIMARY KEY,
    log_mesaji NVARCHAR(100)
);

INSERT INTO demo_logs (log_id, log_mesaji)
VALUES
(1, N'Sistem işə salındı'),
(2, N'Test məlumatı əlavə olundu');

TRUNCATE TABLE demo_logs;

DROP TABLE demo_logs;

UPDATE cars
SET price = price * 0.95
WHERE city = N'Bakı'
AND is_sold = 0;
UPDATE cars
SET is_sold = 1
WHERE car_id = 9;
DELETE FROM cars
WHERE price < 10000;
IF NOT EXISTS (
    SELECT 1
    FROM sys.database_principals
    WHERE name = N'telebe'
)
BEGIN
    CREATE USER [telebe] WITHOUT LOGIN;
END;
GRANT SELECT, INSERT
ON SCHEMA::dbo
TO [telebe];
REVOKE INSERT
ON SCHEMA::dbo
FROM [telebe];
SELECT *
FROM brands;
SELECT *
FROM sellers
SELECT *
FROM cars;
SELECT
    c.car_id,
    b.brand_name,
    c.model,
    c.year,
    c.price,
    c.mileage,
    c.fuel_type,
    c.city,
    s.seller_name,
    c.listing_date,
    c.is_sold
FROM cars c
JOIN brands b
    ON c.brand_id = b.brand_id
JOIN sellers s
    ON c.seller_id = s.seller_id
ORDER BY c.car_id;
