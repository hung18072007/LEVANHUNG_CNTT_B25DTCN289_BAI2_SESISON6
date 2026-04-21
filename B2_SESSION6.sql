CREATE DATABASE IF NOT EXISTS db_hotel_test;
USE db_hotel_test;

CREATE TABLE Rooms (
    room_id INT PRIMARY KEY AUTO_INCREMENT,
    hotel_id INT,
    room_name VARCHAR(50),
    price_per_night DECIMAL(15, 2)
);

-- Thêm dữ liệu: Mỗi khách sạn có nhiều loại phòng với giá khác nhau
INSERT INTO Rooms (hotel_id, room_name, price_per_night) VALUES
(1, 'Standard Room', 500000),
(1, 'Deluxe Room', 800000),
(1, 'President Suite', 5000000),
(2, 'Single Bed', 300000),
(2, 'Double Bed', 550000),
(3, 'Ocean View', 1200000),
(3, 'Garden View', 900000);
SELECT hotel_id, hotle_name, MIN(price_per_night)
From rooms
GROUP by hotel_id, hotel_name
-- theo đề bài thì ở phần group by đg lỗi vì ở phần select có hotel_id 
-- và hotel_name nhưng ở phần group by thì chỉ có mỗi hotel_id nên bị lỗi 
-- Cách sữa là thêm hotel_name ở group by 