CREATE DATABASE Cine_magic;
USE Cine_magic;
CREATE TABLE movies (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    duration_minutes INT NOT NULL,
    age_restriction INT DEFAULT 0 CHECK (age_restriction IN (0, 13, 16, 18))
);

CREATE TABLE rooms (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    max_seats INT NOT NULL CHECK (max_seats > 0),
    status VARCHAR(20) DEFAULT 'active' CHECK (status IN ('active', 'maintenance'))
);

CREATE TABLE showtimes (
    id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT NOT NULL,
    room_id INT NOT NULL,
    show_time DATETIME NOT NULL,
    ticket_price DECIMAL(10,2) NOT NULL CHECK (ticket_price >= 0),
    FOREIGN KEY (movie_id) REFERENCES movies(id),
    FOREIGN KEY (room_id) REFERENCES rooms(id)
);

CREATE TABLE bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    showtime_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    booking_date DATETIME NOT NULL,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id)
);

INSERT INTO movies (title, duration_minutes, age_restriction) 
VALUES
('Avengers: Secret Wars', 150, 0),
('Inside Out 2', 110, 0),
('Dune: Part Two', 165, 0),
('Joker: Folie à Deux', 135, 18);

INSERT INTO rooms (name, max_seats, status) 
VALUES
('Phòng 1 VIP', 120, 'active'),
('Phòng 2 3D', 150, 'active'),
('Phòng 3 IMAX', 200, 'maintenance');

INSERT INTO showtimes (movie_id, room_id, show_time, ticket_price) 
VALUES
(1, 1, '2026-05-02 19:00:00', 120000),
(2, 2, '2026-05-02 15:00:00', 90000),
(3, 1, '2026-05-03 20:30:00', 130000),
(4, 2, '2026-05-03 21:00:00', 150000),
(1, 1, '2026-05-04 17:00:00', 120000);

INSERT INTO bookings (showtime_id, customer_name, phone, booking_date)
VALUES
(1, 'Nguyễn Văn A', '0869174084', '2025-07-05 18:00:24'),
(1, 'Trần Thị B', '0869298084', '2025-08-05 13:00:36'),
(2, 'Phạm Đình C', '0456174084', '2025-07-13 18:45:24'),
(2, 'Hương Thị D', '0862374084', '2025-07-25 07:00:24'),
(3, 'Nguyễn Thanh S', '0868974084', '2025-07-18 10:00:24'),
(3, 'Lưu Xuân Hoàng N', '0869174084', '2025-01-03 20:00:23'),
(4, 'Nguyễn Ngọc Tuyết N', '0869784084', '2025-09-24 14:00:24'),
(4, 'Nguyễn Bá Đ', '0869644084', '2025-07-24 19:00:24'),
(5, 'Nguyễn Văn F', '0869254084', '2025-07-15 18:00:24'),
(5, 'Nguyễn Văn Json', '0864894084', '2025-07-24 18:00:24');

UPDATE rooms
SET status = 'maintenance'
WHERE id = 1;
UPDATE showtime 
SET room_id = 2
WHERE room_id = 1;
DELETE FROM bookings
WHERE phone = '0987654321';
DELETE FROM bookings
WHERE showtime_id 
IN (
SELECT showtime_id 
FROM showtime
WHERE movie_id =3
);
DELETE FROM showtimes 
WHERE movie_id = 3;
DELETE FROM movie
WHERE id = 3;
-- còn 1 cách là dùng tùy chọn ON DELETE CASCADE phía sau khóa ngoại 
-- thì khi xóa một bản ghi ở bảng cha, các bản ghi liên quan ở bảng con sẽ tự động bị xóa.
-- sau đó chỉ cần xóa movie có id = 3; 
-- Ccahs này tối ưu hơn nhưng thầy chưa cho sài nên con hong sài tại trên lớp chưa học
