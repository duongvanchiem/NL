CREATE DATABASE KhaoSat02_[02].sql
USE KhaoSat02_[02].sql

CREATE TABLE Movies (
	movie_id VARCHAR(5) INT PRIMARY KEY AUTO_INCREMENT,
	title VARCHAR(150) UNIQUE,
	genre VARCHAR(50) NOT NULL,
	duration INT,
    ticket_price DECIMAL(10,2),
	status VARCHAR(20)
);

CREATE TABLE Customers (
	customer_id VARCHAR(5) PRIMARY KEY AUTO_INCREMENT,
	full_name VARCHAR(100) NOT NULL,
	email VARCHAR(100) UNIQUE,
	phone VARCHAR(15),
	customer_type VARCHAR(50)
);

CREATE TABLE Bookings (
	booking_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id VARCHAR(5) NOT NULL,
	customer_id VARCHAR(5),
	booking_date DATE,
	seat_number VARCHAR(10)
);

CREATE TABLE Payments (
	payment_id INT PRIMARY KEY AUTO_INCREMENT,
	booking_id INT,
	amount DECIMAL(10,2),
    payment_method VARCHAR(50)
);

ALTER TABLE Movies
ADD CONSTRAINT duration CHECK (thoi_luong > 0);

ALTER TABLE Movies
ADD CONSTRAINT status CHECK  ('Coming Soon');

ALTER TABLE  Movies
ADD COLUMN release_year (INT);

INSERT INTO Movies (id, movie_name, category, ticket_price, still, release_year)
VALUES
('V01', 'Lật Mặt 7', 'Gia đình', 138, 100000.00, 'Showing', 2024),
('V02', 'Dune 2', 'Hành động', 166, 120000.00, 'Ended', 2024),
('V03', 'Conan 27', 'Hoạt hình', 110, 90000.00, 'Showing', 2024),
('V04', 'Mai', 'Tâm lý', 131, 100000.00, 'Ended', 2024),
('V05', 'Joker 2', 'Tâm lý', 138, 150000.00, 'Showing', 2024);

INSERT INTO Customers (id_Customers, full_name, email, phone_number, customer_type)
VALUES 
('C01', 'Phạm Minh Tuấn', 'tuan.pm@gmail.com', '0912223344', 'VIP'),
('C02', 'Nguyễn Thu Thủy', 'thuy.nt@gmail.com', '0987778899', 'Standard'),
('C03', 'Trần Trung Kiên', 'kien.tt@gmail.com', '0944556677', 'Student'),
('C04', 'Hoàng Bảo Yến', 'yen.hb@gmail.com', '0966112233', 'Standard'),
('C05', 'Ngô Quang Huy', 'huy.nq@gmail.com', '0977889900', 'VIP');

INSERT INTO Bookings (book_id, Customers_name, seat_number, release_date, manager)
VALUES
(1, 'V01', 'C01', '2025-11-10', 'A12'),
(2, 'V03', 'C03', '2025-11-12', 'B05'),
(3, 'V05', 'C05', '2025-11-15', 'F01'),
(4, 'V01', 'C02', '2025-12-01', 'A13'),
(5, 'V03', 'C01', '2025-12-05', 'C10'),
(6, 'V05', 'C04', '2025-12-10', 'G08');

INSERT INTO Payments (id , number, value, card)
VALUES 
(1, 1, 100000.00, 'Ví điện tử'),
(2, 2, 90000.00, 'Tiền mặt'),
(3, 3, 150000.00, 'Thẻ') ;

UPDATE Customers 
SET customer_type = 'VIP'
WHERE id_Customers = 'C02';

UPDATE Movies
SET ticket_price = '5%'
WHERE category = 'Tâm lý';

DELETE FROM Payments
WHERE value = '100,000';

UPDATE Movies
SET year = '2024'
WHERE status = 'Ended';

UPDATE Bookings
SET seat_number = 'S00'
WHERE Customers_name = 'C01';

SELECT*
FROM Movies 
WHERE ticket_price = '80,000-120,000';

SELECT*
FROM Customers
WHERE full_name = 'Nguyễn';

SELECT*
FROM Movies
JOIN title, genre 
ORDER BY duration DESC;

SELECT*
FROM Movies
WHERE release_year = '2024';

SELECT*
FROM Bookings
WHERE release_date = '11/2025';

SELECT*
FROM Movies
WHERE movie_name =  'L-i';

SELECT*
FROM Bookings.c
JOIN seat_number.c ON release_date.C = '2025-11-01'-'2025-12-15';

SELECT*
FROM Customers
JOIN  full_name.c ON id_Customers.c = full_name;












 







