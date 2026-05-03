CREATE DATABASE IF NOT EXISTS cine_magic;
USE cine_magic;


CREATE TABLE movies (
	mo_id INT PRIMARY KEY AUTO_INCREMENT,
    mo_title VARCHAR(150) NOT NULL,
    mo_duration_minutes INT  NOT NULL CHECK(mo_duration_minutes>=0),
    mo_age_restriction INT DEFAULT 0 CHECK(mo_age_restriction IN (0,13,16,18))
);



CREATE TABLE rooms (
	ro_id INT PRIMARY KEY AUTO_INCREMENT,
    ro_name VARCHAR(150) NOT NULL,
    ro_max_seats INT NOT NULL CHECK(ro_max_seats >= 0),
    ro_status ENUM('active', 'maintenance') DEFAULT 'active'
);


CREATE TABLE showtimes (
	sh_id INT PRIMARY KEY AUTO_INCREMENT,
    mo_id INT,
    ro_id INT,
    show_time DATETIME NOT NULL ,
    ticket_price DECIMAL(15,2) NOT NULL CHECK(ticket_price>=0),
    
    CONSTRAINT FOREIGN KEY (mo_id) REFERENCES movies(mo_id),
    CONSTRAINT FOREIGN KEY (ro_id) REFERENCES rooms(ro_id)
);


CREATE TABLE bookings (
	bo_id INT PRIMARY KEY AUTO_INCREMENT,
    sh_id INT,
    customer_name VARCHAR(150) NOT NULL,
    phone VARCHAR(20) NOT NULL UNIQUE,
    booking_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT FOREIGN KEY (sh_id) REFERENCES showtimes(sh_id)
);



INSERT INTO movies (mo_title, mo_duration_minutes, mo_age_restriction)
VALUES 
('Lật Mặt 7: Một Điều Ước', 138, 0),    
('Gấu Béo Kung Fu 4', 94, 0),           
('Hành Tinh Khỉ: Vương Quốc Mới', 145, 13), 
('Ma Da', 95, 18);


INSERT INTO rooms (ro_name, ro_max_seats, ro_status) 
VALUES 
('Phòng chiếu 03', 150, 'active'),
('Phòng chiếu 04', 100, 'maintenance'),
('Phòng chiếu 05', 200, 'active');

SELECT ro_id, ro_name, ro_status FROM rooms WHERE ro_status = 'active';
INSERT INTO showtimes (mo_id, ro_id, show_time, ticket_price) 
VALUES 
(1, 3, '2026-05-02 08:00:00', 80000),  
(2, 1, '2026-05-02 10:30:00', 70000),  
(3, 3, '2026-05-02 14:00:00', 90000),  
(4, 1, '2026-05-02 19:00:00', 110000),
(3, 3, '2026-05-02 22:30:00', 85000);

INSERT INTO bookings (sh_id, customer_name, phone) 
VALUES 
(1, 'Van Tai', '0901234567'),
(1, 'Nguyễn Văn A', '0912345678'),
(2, 'Trần Thị B', '0923456789'),
(2, 'Lê Văn C', '0934567890'),
(3, 'Phạm Minh D', '0945678901'),
(3, 'Hoàng Anh E', '0956789012'),
(4, 'Đỗ Mỹ F', '0967890123'),
(4, 'Bùi Tiến G', '0978901234'),
(5, 'Ngô Thanh H', '0989012345'),
(5, 'Lý Gia K', '0990123456');


SELECT * FROM movies 
WHERE mo_duration_minutes BETWEEN 90 AND 120;

SELECT * FROM bookings 
WHERE sh_id = 2 
ORDER BY booking_date DESC;

SELECT * FROM movies 
WHERE mo_age_restriction = 18 
   OR mo_duration_minutes > 150;
   
   SELECT * FROM showtimes 
WHERE ticket_price > 100000 
  AND MONTH(show_time) = MONTH(CURDATE())
  AND YEAR(show_time) = YEAR(CURDATE());