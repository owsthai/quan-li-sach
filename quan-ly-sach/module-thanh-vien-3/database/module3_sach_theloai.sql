-- ============================================================================
-- MODULE THÀNH VIÊN 3: QUẢN LÝ SÁCH & THỂ LOẠI
-- Công nghệ: MySQL 8.0+ | Tích hợp với CSDL chung của Thành viên 1
-- ============================================================================

CREATE DATABASE IF NOT EXISTS quan_ly_thu_vien
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE quan_ly_thu_vien;

-- 1. Bảng Thể loại sách
CREATE TABLE IF NOT EXISTS the_loai (
    ma_the_loai INT AUTO_INCREMENT PRIMARY KEY,
    ten_the_loai VARCHAR(120) NOT NULL UNIQUE,
    mo_ta VARCHAR(500) DEFAULT '',
    trang_thai TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1: Đang sử dụng, 0: Ngừng sử dụng',
    ngay_tao TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. Bảng Sách
CREATE TABLE IF NOT EXISTS sach (
    ma_sach INT AUTO_INCREMENT PRIMARY KEY,
    isbn VARCHAR(20) NOT NULL UNIQUE,
    ten_sach VARCHAR(255) NOT NULL,
    tac_gia VARCHAR(150) NOT NULL,
    ma_the_loai INT NOT NULL,
    nha_xuat_ban VARCHAR(150) DEFAULT '',
    nam_xuat_ban INT NOT NULL,
    so_luong_tong INT NOT NULL DEFAULT 1,
    so_luong_con INT NOT NULL DEFAULT 1,
    vi_tri_ke VARCHAR(50) DEFAULT '',
    mo_ta TEXT,
    trang_thai TINYINT(1) NOT NULL DEFAULT 1 COMMENT '1: Đang sử dụng, 0: Ngừng sử dụng',
    ngay_cap_nhat TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_sach_the_loai
        FOREIGN KEY (ma_the_loai) REFERENCES the_loai(ma_the_loai)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_so_luong CHECK (so_luong_tong >= 0 AND so_luong_con >= 0 AND so_luong_con <= so_luong_tong)
) ENGINE=InnoDB;

CREATE INDEX idx_sach_ten ON sach(ten_sach);
CREATE INDEX idx_sach_tac_gia ON sach(tac_gia);
CREATE INDEX idx_sach_trang_thai ON sach(trang_thai);

-- 3. Dữ liệu mẫu ban đầu
INSERT INTO the_loai (ten_the_loai, mo_ta, trang_thai) VALUES
('Công nghệ thông tin', 'Giáo trình lập trình Java, cơ sở dữ liệu và kỹ thuật phần mềm.', 1),
('Kinh tế & Quản trị', 'Sách kinh tế học, quản trị kinh doanh và khởi nghiệp.', 1),
('Văn học Việt Nam', 'Tiểu thuyết, truyện ngắn của tác giả trong nước.', 1),
('Khoa học & Toán học', 'Giải tích, đại số tuyến tính và xác suất thống kê.', 1);

INSERT INTO sach (isbn, ten_sach, tac_gia, ma_the_loai, nha_xuat_ban, nam_xuat_ban, so_luong_tong, so_luong_con, vi_tri_ke, mo_ta, trang_thai) VALUES
('978-0-13-516630-7', 'Core Java Volume I: Fundamentals', 'Cay S. Horstmann', 1, 'Pearson', 2022, 18, 12, 'A1-01', 'Tài liệu nền tảng Java 21 và JavaFX.', 1),
('978-0-13-235088-4', 'Clean Code', 'Robert C. Martin', 1, 'Prentice Hall', 2008, 14, 3, 'A1-04', 'Nguyên tắc viết mã nguồn sạch.', 1),
('978-604-1-19382-6', 'Mắt Biếc', 'Nguyễn Nhật Ánh', 3, 'NXB Trẻ', 2021, 25, 19, 'C1-08', 'Tiểu thuyết văn học Việt Nam.', 1);
