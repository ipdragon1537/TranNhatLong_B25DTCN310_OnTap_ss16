create database CarRentalManager;
use CarRentalManager;
-- Phần 1:Tạo bảng 
CREATE TABLE Vehicles (
    vehicle_id VARCHAR(10) PRIMARY KEY,
    vehicle_name VARCHAR(255) NOT NULL,
    vehicle_type VARCHAR(255) NOT NULL,
    daily_rate DECIMAL(10 , 2 ) NOT NULL CHECK (daily_rate > 0),
    status VARCHAR(20) NOT NULL DEFAULT 'Available'
); 
CREATE TABLE Clients (
    client_id varchar(5) primary key,
	full_name varchar(20) not null,
	citizen_id varchar(20) not null unique,
	phone_number varchar(20) not null,
	register_date date default (current_date)
); 
CREATE TABLE Rentals (
    rental_id varchar(5) primary key,
	client_id varchar(5) not null,
    foreign key (client_id) references Clients(client_id),
	vehicle_id varchar(5) not null,
    foreign key (vehicle_id) references Vehicles(vehicle_id),
	start_date date not null,
	expected_return_date date not null,
    total_amount decimal(10,2) not null check (total_amount >=0),
    status varchar(20) not null check (status in ('Active', 'Completed', 'Cancelled')) default 'Active'
);
CREATE TABLE Payments (
    payment_id VARCHAR(5) PRIMARY KEY,
    rental_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (rental_id)
        REFERENCES Rentals (rental_id),
    payment_date DATE NOT NULL,
    amount DECIMAL(10 , 2 ) NOT NULL CHECK (amount > 0),
    method VARCHAR(10) NOT NULL
);
CREATE TABLE Maintenance_Logs (
    log_id INT PRIMARY KEY AUTO_INCREMENT,
    vehicle_id VARCHAR(5) NOT NULL,
    FOREIGN KEY (vehicle_id)
        REFERENCES Vehicles (vehicle_id),
    description VARCHAR(20) NOT NULL,
    maintenance_date DATE NOT NULL,
    cost DECIMAL(10 , 2 ) NOT NULL CHECK (cost >= 0)
); 
-- Chèn dữ liệu bảng Vehicles
INSERT INTO Vehicles (vehicle_id, vehicle_name, vehicle_type, daily_rate, status) VALUES
('V001', 'Toyota Vios', 'Sedan', 700000, 'Available'),
('V002', 'Hyundai Tucson', 'SUV', 1200000, 'Rented'),
('V003', 'Ford Transit', 'Van', 1800000, 'Available'),
('V004', 'Mazda CX5', 'SUV', 1300000, 'Maintenance'),
('V005', 'Kia Morning', 'Hatchback', 500000, 'Available');

-- Chèn dữ liệu bảng Clients
INSERT INTO Clients (client_id, full_name, citizen_id, phone_number, register_date) VALUES
('C001', 'Nguyen Van An', '001199900001', '0901112223', '2024-01-15'),
('C002', 'Tran Thi Bich', '001198800002', '0988877766', '2024-06-20'),
('C003', 'Le Hoang Nam', '001200000003', '0903334445', '2025-03-10'),
('C004', 'Nguyen Minh Duc', '001199500004', '0355556667', '2023-12-05'),
('C005', 'Pham Thu Ha', '001200100005', '0779998881', '2026-01-01');

-- Chèn dữ liệu bảng Rentals
INSERT INTO Rentals (rental_id, client_id, vehicle_id, start_date, expected_return_date, total_amount, status) VALUES
('R001', 'C001', 'V002', '2025-01-10', '2025-01-15', 6000000, 'Active'),
('R002', 'C002', 'V001', '2025-02-05', '2025-02-08', 2100000, 'Completed'),
('R003', 'C003', 'V003', '2025-03-12', '2025-03-15', 5400000, 'Completed'),
('R004', 'C004', 'V005', '2024-12-20', '2024-12-22', 1000000, 'Completed'),
('R005', 'C005', 'V004', '2026-01-05', '2026-01-10', 6500000, 'Cancelled');

-- Chèn dữ liệu bảng Payments
INSERT INTO Payments (payment_id, rental_id, payment_date, amount, method) VALUES
('P001', 'R002', '2025-02-08', 2100000, 'Cash'),
('P002', 'R003', '2025-03-15', 5400000, 'Transfer'),
('P003', 'R004', '2024-12-22', 1000000, 'Card'),
('P004', 'R001', '2025-01-10', 3000000, 'Transfer'),
('P005', 'R005', '2026-01-05', 2000000, 'Cash');

-- Chèn dữ liệu bảng Maintenance_Logs
INSERT INTO Maintenance_Logs (log_id, vehicle_id, description, maintenance_date, cost) VALUES
(1, 'V004', 'Bao duong dong co', '2025-12-01', 1500000),
(2, 'V001', 'Thay dau may', '2023-11-15', 300000),
(3, 'V003', 'Kiem tra phanh', '2024-05-20', 700000),
(4, 'V005', 'Ve sinh noi that', '2023-10-10', 200000),
(5, 'V002', 'Sua dieu hoa', '2025-01-05', 900000);
set sql_safe_updates = 0;
UPDATE Vehicles 
SET 
    daily_rate = daily_rate * 1.1
WHERE
    vehicle_type = 'SUV';
DELETE FROM maintenance_logs 
WHERE
    cost < 500000
    AND maintenance_date < '2024-01-01';
 -- Phần 2: 
 -- Câu 1
-- Liệt kê danh sách các đơn thuê có ngày thuê trong quý 1 năm 2025.
-- Gợi ý: quý 1 năm 2025 tính từ '2025-01-01' đến '2025-03-31'.

SELECT 
    *
FROM
    Rentals
WHERE
    start_date BETWEEN '2025-01-01' AND '2025-03-31';
/*
  Câu 2: 
  Lấy thông tin khách hàng gồm:
	Họ tên
	Số điện thoại
Điều kiện:
	Tên bắt đầu bằng chữ 'Nguyen'.
	Ngày đăng ký trước năm 2025.
*/

SELECT 
    full_name, phone_number
FROM
    clients
WHERE
    full_name LIKE 'Nguyen%'
        AND YEAR(register_date) < 2025;
--  Câu 3
-- Sắp xếp danh sách hóa đơn Payments theo số tiền giảm dần, bỏ qua 2 bản ghi đầu tiên và lấy 4 bản ghi tiếp theo.

SELECT 
    *
FROM
    Payments
ORDER BY amount DESC
LIMIT 4 OFFSET 2;
 -- Phần 3:
--  Câu 1
-- Sử dụng LEFT JOIN hiển thị danh sách tất cả các xe và thông tin đơn thuê nếu có:
-- •	Tên xe
-- •	Loại xe
-- •	Ngày thuê
-- •	Tổng tiền
-- Yêu cầu: vẫn hiển thị cả những xe chưa từng được thuê.

SELECT 
    v.vehicle_name, v.vehicle_type, r.start_date, r.total_amount
FROM
    vehicles v
        LEFT JOIN
    rentals r ON r.vehicle_id = v.vehicle_id;
-- Câu 2
-- Thống kê tổng số tiền đã thanh toán cho từng khách hàng.
-- Chỉ hiển thị những khách hàng có tổng chi trả > 20000000 VNĐ.

SELECT 
    c.client_id, 
    c.full_name, 
    SUM(p.amount) AS total_paid
FROM Clients c
INNER JOIN Rentals r ON c.client_id = r.client_id
INNER JOIN Payments p ON r.rental_id = p.rental_id
GROUP BY c.client_id, c.full_name
HAVING SUM(p.amount) > 20000000;
-- Câu 3
-- Tìm loại xe được khách hàng thuê nhiều nhất.
-- Kết quả gồm:
-- •	Loại xe
-- •	Số lượt thuê
SELECT 
    v.vehicle_type, 
    COUNT(r.rental_id) AS total_rentals
FROM Vehicles v
INNER JOIN Rentals r ON v.vehicle_id = r.vehicle_id
GROUP BY v.vehicle_type
ORDER BY total_rentals DESC
LIMIT 1;
-- Phần 4:
-- Câu 1
-- Tạo Composite Index tên idx_rental_dates trên bảng Rentals cho hai cột:
-- •	start_date
-- •	expected_return_date

CREATE INDEX idx_rental_dates on Rentals(start_date,expected_return_date);
-- Câu 2
-- Tạo View tên vw_vehicle_status_summary hiển thị:
-- •	Tên xe
-- •	Loại xe
-- •	Tổng số lần đã được thuê
-- •	Tổng doanh thu mà xe đó mang lại
-- Yêu cầu: sử dụng LEFT JOIN để hiển thị cả xe chưa từng được thuê.

CREATE VIEW vw_vehicle_status_summary AS
SELECT 
    v.vehicle_name, 
    v.vehicle_type, 
    COUNT(r.rental_id) AS total_rentals,
    SUM(r.total_amount) AS total_revenue
FROM Vehicles v
LEFT JOIN Rentals r ON v.vehicle_id = r.vehicle_id
GROUP BY v.vehicle_id, v.vehicle_name, v.vehicle_type;
-- Phần 5:
-- Câu 1:Viết Trigger trg_after_payment_insert.
-- Khi một bản ghi thanh toán mới được thêm vào bảng Payments, tự động:
-- •	Cập nhật trạng thái đơn thuê tương ứng trong bảng Rentals thành 'Completed'.
-- •	Cập nhật trạng thái xe tương ứng trong bảng Vehicles thành 'Available'.
DELIMITER //

CREATE TRIGGER trg_after_payment_insert
AFTER INSERT ON Payments
FOR EACH ROW
BEGIN
    UPDATE Rentals
    SET status = 'Completed'
    WHERE rental_id = NEW.rental_id;
    UPDATE Vehicles
    SET status = 'Available'
    WHERE vehicle_id = (
        SELECT vehicle_id 
        FROM Rentals 
        WHERE rental_id = NEW.rental_id
    );
END //

DELIMITER ;
-- Câu 2
-- Viết Trigger trg_prevent_delete_active_client.
-- Ngăn chặn việc xóa khách hàng nếu khách hàng đó đang có đơn thuê chưa hoàn tất.
-- Điều kiện chặn:
-- •	Khách hàng có đơn thuê Rentals.status = 'Active'.
-- Nếu vi phạm, dùng SIGNAL SQLSTATE '45000' với thông báo lỗi tùy ý.

DELIMITER //

CREATE TRIGGER trg_prevent_delete_active_client
BEFORE DELETE ON Clients
FOR EACH ROW
BEGIN
    DECLARE active_count INT;
    SELECT COUNT(*) INTO active_count
    FROM Rentals
    WHERE client_id = OLD.client_id AND status = 'Active';
    IF active_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Lỗi: Không thể xóa khách hàng vì đang có đơn thuê ở trạng thái Active!';
    END IF;
END //
DELIMITER ;


 
 


