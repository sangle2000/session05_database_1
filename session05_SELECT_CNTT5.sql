CREATE DATABASE IF NOT EXISTS telephone_directory_db;

USE telephone_directory_db;

CREATE TABLE contacts (
	id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    phone_number VARCHAR(14) UNIQUE NOT NULL,
    nickname VARCHAR(50),
    note TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT ck_phone_number CHECK (phone_number LIKE "0%" OR phone_number LIKE "+84%")
);

INSERT INTO contacts (name, phone_number, nickname, note) VALUES
('Nguyen Van A', '0912345601', 'A', 'Bạn học cấp 3'),
('Tran Thi B', '0912345602', 'Bé B', 'Đồng nghiệp'),
('Le Van C', '0912345603', NULL, 'Khách hàng'),
('Pham Thi D', '0912345604', 'Dâu', NULL),
('Hoang Van E', '0912345605', 'Eo', 'Bạn thân'),
('Vo Thi F', '0912345606', NULL, NULL),
('Dang Van G', '0912345607', 'Gấu', 'Anh họ'),
('Bui Thi H', '0912345608', 'Hana', NULL),
('Do Van I', '0912345609', NULL, 'Bạn đại học'),
('Ngo Thi K', '0912345610', 'Kiki', 'Hàng xóm'),

('Nguyen Van L', '+84912345611', NULL, NULL),
('Tran Thi M', '+84912345612', 'Mít', 'Bạn làm chung'),
('Le Van N', '+84912345613', NULL, NULL),
('Pham Thi O', '+84912345614', 'Ốc', 'Chị họ'),
('Hoang Van P', '+84912345615', NULL, NULL),
('Vo Thi Q', '+84912345616', 'Quỳnh', NULL),
('Dang Van R', '+84912345617', NULL, 'Khách VIP'),
('Bui Thi S', '+84912345618', 'Su', NULL),
('Do Van T', '+84912345619', NULL, NULL),
('Ngo Thi U', '+84912345620', 'Umi', 'Bạn thân'),

('Nguyen Van V', '0912345621', NULL, NULL),
('Tran Thi W', '0912345622', 'Win', NULL),
('Le Van X', '0912345623', NULL, 'Bạn gym'),
('Pham Thi Y', '0912345624', 'Yen', NULL),
('Hoang Van Z', '0912345625', NULL, NULL),
('Vo Thi AA', '0912345626', 'An', 'Đồng nghiệp cũ'),
('Dang Van AB', '0912345627', NULL, NULL),
('Bui Thi AC', '0912345628', 'Cici', NULL),
('Do Van AD', '0912345629', NULL, 'Bạn cấp 2'),
('Ngo Thi AE', '0912345630', 'Eli', NULL),

('Nguyen Van AF', '+84912345631', NULL, NULL),
('Tran Thi AG', '+84912345632', 'Gấu', NULL),
('Le Van AH', '+84912345633', NULL, 'Khách hàng'),
('Pham Thi AI', '+84912345634', 'Ai', NULL),
('Hoang Van AJ', '+84912345635', NULL, NULL),
('Vo Thi AK', '+84912345636', 'Kẹo', 'Bạn thân'),
('Dang Van AL', '+84912345637', NULL, NULL),
('Bui Thi AM', '+84912345638', 'Mimi', NULL),
('Do Van AN', '+84912345639', NULL, 'Đối tác'),
('Ngo Thi AO', '+84912345640', 'Oanh', NULL),

('Nguyen Van AP', '0912345641', NULL, NULL),
('Tran Thi AQ', '0912345642', 'Quyên', NULL),
('Le Van AR', '0912345643', NULL, 'Bạn cũ'),
('Pham Thi AS', '0912345644', 'Suri', NULL),
('Hoang Van AT', '0912345645', NULL, NULL),
('Vo Thi AU', '0912345646', 'Uyên', NULL),
('Dang Van AV', '0912345647', NULL, 'Anh em họ'),
('Bui Thi AW', '0912345648', 'Wen', NULL),
('Do Van AX', '0912345649', NULL, NULL),
('Ngo Thi AY', '0912345650', 'Yaya', 'Bạn thân');

-- Thêm cột số lần gọi
ALTER TABLE contacts
ADD COLUMN contact_count INT DEFAULT 0;

ALTER TABLE contacts
ADD CONSTRAINT ck_contact_count CHECK (contact_count >= 0);

-- Lấy giá trị liên hệ trong khoảng 20 - 40
SELECT * FROM contacts WHERE contact_count BETWEEN 20 AND 40;

SELECT * FROM contacts WHERE contact_count >= 20 AND contact_count <= 40;

-- Lấy giá trị liên hệ khác 0
SELECT * FROM contacts WHERE contact_count != 0;

SELECT * FROM contacts WHERE contact_count <> 0;

-- Lấy giá trị người thân (Chị họ, Anh em họ, Anh họ)
SELECT * FROM contacts WHERE note IN ('Chị họ', 'anh em họ', 'anh họ');

ALTER TABLE contacts CONVERT TO CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_bin;

SHOW FULL COLUMNS FROM contacts;

-- Lấy giá trị cuộc gọi bắt đầu bằng 1
SELECT * FROM contacts WHERE contact_count BETWEEN 10 AND 19;

-- Lấy danh bạ trong trang 5, mỗi trang có 6 người
SELECT * FROM contacts LIMIT 6 OFFSET 24;

SELECT * FROM contacts WHERE contact_count * 5 > 20;

-- Nếu liên hệ lớn hơn 50, hiển thị Thân thiết
-- Nếu liên hệ lớn hơn 20, hiển thị Quen biết
-- Nếu liên hệ lớn hơn 0, hiển thị Xã giao
-- Nếu liên hệ = 0, hiển thị Người lạ ơi

SELECT name, phone_number, contact_count,
CASE
	WHEN contact_count > 50 THEN 'Thân thiết'
    WHEN contact_count > 20 THEN 'Quen biết'
    WHEN contact_count > 0 THEN 'Xã giao'
	ELSE 'Người lạ ơi'
END as 'relationship_status'
FROM contacts
ORDER BY contact_count ASC;