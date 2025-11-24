drop database AirlineManagement;
create database AirlineManagement;
use AirlineManagement;

-- TẠO BẢNG: Passengers
CREATE TABLE Passengers (
    PassengerId VARCHAR(10) PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    PassportNumber VARCHAR(20) UNIQUE,
    Nationality VARCHAR(50) DEFAULT 'Viet Nam'
);

-- TẠO BẢNG Flights
CREATE TABLE Flights (
    FlightId VARCHAR(10) PRIMARY KEY,
    DepartureCity VARCHAR(50) NOT NULL,
    ArrivalCity VARCHAR(50) NOT NULL,
    FlightDate DATE,
    FlightTime TIME
);

-- TẠO BẢNG Tickets 
CREATE TABLE Tickets (
    PassengerId VARCHAR(10),
    FlightId VARCHAR(10),
    Class ENUM('PhoThong', 'ThuongGia') DEFAULT 'PhoThong',
    Price DECIMAL(15,2),
    PRIMARY KEY (PassengerId, FlightId),
    FOREIGN KEY (PassengerId) REFERENCES Passengers(PassengerId),
    FOREIGN KEY (FlightId) REFERENCES Flights(FlightId)
);

-- THÊM DỮ LIỆU VÀO Passengers
INSERT INTO Passengers VALUES
('HK01', 'Nguyen Van Hung', 'B1234567', 'Viet Nam'),
('HK02', 'John Smith', 'C9876543', 'USA'),
('HK03', 'Tran Thi Mai', 'B2345678', 'Viet Nam'),
('HK04', 'Lee Min Ho', 'K1122334', 'Korea'),
('HK05', 'Pham Van Tuan', 'B3456789', 'Viet Nam');

-- THÊM DỮ LIỆU VÀO Flights
INSERT INTO  Flights VALUES
('VN100', 'Ha Noi', 'Da Nang', '2023-10-20', '08:00:00'),
('VN200', 'Ho Chi Minh', 'Ha Noi', '2023-10-21', '14:30:00'),
('VJ300', 'Ha Noi', 'Tokyo', '2023-10-22', '23:00:00');

-- THÊM DỮ LIỆU VÀO Tickets
INSERT INTO Tickets VAlues 
 ('HK01', 'VN100', 'PhoThong', 1500000),
 ('HK01', 'VN200', 'ThuongGia', 3000000),
 ('HK02', 'VN100', 'PhoThong', 1500000),
 ('HK03', 'VN200', 'PhoThong', 1200000),
 ('HK03', 'VJ300', 'PhoThong', 5000000),
 ('HK04', 'VJ300', 'ThuongGia', 10000000),
 ('HK05', 'VN100', 'PhoThong', 1400000);
 -- CẬP NHẬT GIỜ BAY  (FlightTime) CỦA CHUYẾN BAY 'VN100' THÀNH  '09:00:00'.
UPDATE Flights
SET FlightTime = '09:00:00'
WHERE FlightId = 'VN100';

-- TĂNG GIÁ VÉ 'HK04' trên 'VJ300' THÊM 500000
UPDATE Tickets
SET Price = Price + 500000
WHERE PassengerId = 'HK04' AND FlightId = 'VJ300';

-- HUỶ VÉ MÁY BAY CỦA HÀNH KHÁCH  ' HK02' TRÊN CHUYẾN BAY 'Vn100'
DELETE FROM Tickets
WHERE PassengerId = 'HK02' AND FlightId = 'VN100';

-- 1.HÀNH KHÁCH CÓ QUỐC TỊCH VIỆT NAM
SELECT PassengerId, FullName
FROM Passengers
WHERE Nationality = 'Viet Nam';

-- 2.DANH SÁCH VÉ MÁY BAY VỀ HÀ NỘI
SELECT FlightId, ArrivalCity
FROM Flights
WHERE ArrivalCity = 'Ha Noi';

-- 3. DANH SÁCH VÉ HẠNG THƯƠNG GIA
SELECT PassengerId, FlightId, Price
FROM Tickets
WHERE Class = 'ThuongGia';

-- 4. CÁC CHUYẾN BAY CÓ NGÀY BAY TRƯỚC NGÀY '2023-10-22'.
SELECT *
FROM Flights
WHERE FlightDate < '2023-10-22';

-- 5. DANH SÁCH VÉ MÁY BAY GIẢM DẦN
SELECT *
FROM Tickets
ORDER BY Price DESC;

-- 6. THÔNG TIN CỦA 2 HÀNH KHÁCH ĐẦU TIÊN
SELECT *
FROM Passengers
LIMIT 2;

-- 1.TỔNG SỐ TIỀN BÁN VÉ THU ĐƯỢC 
SELECT FlightId, SUM(Price) AS TotalRevenue
FROM Tickets
GROUP BY FlightId;

-- 2. ĐẾM SỐ VÉ THEO TỪNG HẠNG
SELECT Class, COUNT(*) AS Amount
FROM Tickets
GROUP BY Class;

-- 3. CHUYẾN BAY CÓ ÍT NHẤT 3 HÀNH KHÁCH ĐẶT VÉ
SELECT FlightId
FROM Tickets
GROUP BY FlightId
HAVING COUNT(PassengerId) >= 3;










