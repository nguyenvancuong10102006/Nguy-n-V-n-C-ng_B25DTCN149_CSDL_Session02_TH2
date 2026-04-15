/* =============================================================
   1. KHỞI TẠO CƠ SỞ DỮ LIỆU
   ============================================================= */
CREATE DATABASE IF NOT EXISTS MyProject;
USE MyProject;

-- Xóa bảng cũ (Lưu ý: Phải xóa bảng con hobbies trước bảng cha Persons)
DROP TABLE IF EXISTS hobbies;
DROP TABLE IF EXISTS Persons;

/* =============================================================
   2. TẠO CẤU TRÚC BẢNG BAN ĐẦU (DDL - CREATE)
   ============================================================= */
-- Tạo bảng Persons (Bảng Cha)
CREATE TABLE Persons (
    personId INT NOT NULL,
    lastName VARCHAR(255) NOT NULL,
    firstName VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE,
    address VARCHAR(255),
    city VARCHAR(255),
    PRIMARY KEY (personId)
);

-- Tạo bảng hobbies (Bảng Con)
CREATE TABLE hobbies (
    id INT NOT NULL,
    name VARCHAR(100),
    personId INT,
    PRIMARY KEY (id),
    CONSTRAINT CHK_HobbyName CHECK (CHAR_LENGTH(name) > 4),
    CONSTRAINT FK_PersonHobby FOREIGN KEY (personId) REFERENCES Persons(personId)
);

/* =============================================================
   3. HIỆU CHỈNH CẤU TRÚC BẢNG (DDL - ALTER)
   ============================================================= */
-- Thêm cột phone vào bảng Persons
ALTER TABLE Persons 
ADD COLUMN phone VARCHAR(20);

-- Xóa cột city khỏi bảng Persons
ALTER TABLE Persons 
DROP COLUMN city;

/* =============================================================
   4. LỆNH KIỂM TRA (VERIFICATION)
   ============================================================= */
-- Kiểm tra cấu trúc bảng Persons (Xác nhận có phone, mất city)
DESCRIBE Persons;

-- Kiểm tra cấu trúc bảng hobbies (Xác nhận các ràng buộc)
DESCRIBE hobbies;