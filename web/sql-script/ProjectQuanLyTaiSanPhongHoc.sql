USE master;
GO

-- 1. NGẮT KẾT NỐI VÀ XÓA DATABASE ProjectQuanLyTaiSanPhongHoc CŨ
IF EXISTS (SELECT * FROM sys.databases WHERE name = 'ProjectQuanLyTaiSanPhongHoc')
BEGIN
    ALTER DATABASE ProjectQuanLyTaiSanPhongHoc SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ProjectQuanLyTaiSanPhongHoc;
END
GO

-- 2. TẠO DATABASE ProjectQuanLyTaiSanPhongHoc
CREATE DATABASE ProjectQuanLyTaiSanPhongHoc;
GO

USE ProjectQuanLyTaiSanPhongHoc;
GO

/* 3. VAI TRÒ */
CREATE TABLE VaiTro (id INT PRIMARY KEY IDENTITY(1,1), ten_vai_tro NVARCHAR(50) UNIQUE NOT NULL);
INSERT INTO VaiTro (ten_vai_tro) VALUES (N'ADMIN'), (N'STAFF'), (N'TEACHER'), (N'STUDENT');

/* 4. NGƯỜI DÙNG */
CREATE TABLE NguoiDung (
    id INT PRIMARY KEY IDENTITY(1,1), ten_dang_nhap VARCHAR(50) UNIQUE NOT NULL, mat_khau VARCHAR(255) NOT NULL,
    ho_ten NVARCHAR(100) NOT NULL, email VARCHAR(100) UNIQUE, vai_tro_id INT NOT NULL, trang_thai BIT DEFAULT 1, ngay_tao DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (vai_tro_id) REFERENCES VaiTro(id)
);
INSERT INTO NguoiDung (ten_dang_nhap, mat_khau, ho_ten, email, vai_tro_id) VALUES
('admin','123456',N'Hệ thống Admin','admin@mail.com',1),
('staff1','123456',N'Nhân viên Kỹ thuật 1','staff1@mail.com',2),
('teacher1','123456',N'Giảng viên Nguyễn Văn A','teacher1@mail.com',3),
('student1','123456',N'Sinh viên Trần Van B','sv1@mail.com',4);

/* 5. SINH VIÊN */
CREATE TABLE SinhVien (
    nguoi_dung_id INT PRIMARY KEY, ma_sinh_vien NVARCHAR(20) UNIQUE NOT NULL, lop NVARCHAR(50), khoa NVARCHAR(100),
    FOREIGN KEY (nguoi_dung_id) REFERENCES NguoiDung(id) ON DELETE CASCADE
);
INSERT INTO SinhVien (nguoi_dung_id, ma_sinh_vien, lop, khoa) VALUES (4, N'HE190000', N'SE1801', N'Software Engineering');

/* 6. LOẠI PHÒNG */
CREATE TABLE LoaiPhong (id INT PRIMARY KEY IDENTITY(1,1), ten_loai NVARCHAR(50) UNIQUE NOT NULL);
INSERT INTO LoaiPhong (ten_loai) VALUES (N'Phòng lý thuyết'), (N'Phòng máy tính'), (N'Phòng Lab');

/* 7. PHÒNG HỌC (THÊM ĐỦ 13 PHÒNG) */
CREATE TABLE PhongHoc (
    id INT PRIMARY KEY IDENTITY(1,1), ma_phong VARCHAR(20) UNIQUE NOT NULL, ten_phong NVARCHAR(100) NOT NULL,
    tang INT CHECK (tang >= 0), loai_phong_id INT NOT NULL, suc_chua INT CHECK (suc_chua > 0), mo_ta NVARCHAR(255), da_xoa BIT DEFAULT 0,
    FOREIGN KEY (loai_phong_id) REFERENCES LoaiPhong(id)
);
INSERT INTO PhongHoc(ma_phong, ten_phong, tang, loai_phong_id, suc_chua) VALUES 
('A101',N'Phòng 101',1,1,40), ('A102',N'Phòng 102',1,1,40), ('A103',N'Phòng 103',1,2,30), ('A104',N'Phòng 104',1,2,30), ('A105',N'Phòng 105',1,3,25),
('A201',N'Phòng 201',2,1,40), ('A202',N'Phòng 202',2,1,40), ('A203',N'Phòng 203',2,2,30), ('A204',N'Phòng 204',2,2,30), ('A205',N'Phòng 205',2,3,25),
('A301',N'Phòng 301',3,1,40), ('A302',N'Phòng 302',3,1,40), ('A303',N'Phòng 303',3,2,30);

/* 8. LOẠI TÀI SẢN & TRẠNG THÁI */
CREATE TABLE LoaiTaiSan (id INT PRIMARY KEY IDENTITY(1,1), ten_loai NVARCHAR(100) UNIQUE NOT NULL);
INSERT INTO LoaiTaiSan (ten_loai) VALUES (N'Máy chiếu'), (N'Máy tính'), (N'Điều hòa'), (N'Loa'), (N'Bàn ghế');

CREATE TABLE TrangThaiTaiSan (id INT PRIMARY KEY IDENTITY(1,1), ten_trang_thai NVARCHAR(50) UNIQUE NOT NULL);
INSERT INTO TrangThaiTaiSan (ten_trang_thai) VALUES (N'SẴN SÀNG'), (N'ĐANG SỬ DỤNG'), (N'HỎNG'), (N'BẢO TRÌ');

/* 9. TÀI SẢN (ĐÃ ĐA DẠNG HÓA TÊN THIẾT BỊ) */
CREATE TABLE TaiSan (
    id INT PRIMARY KEY IDENTITY(1,1), ma_tai_san VARCHAR(50) UNIQUE NOT NULL, ten_tai_san NVARCHAR(150) NOT NULL,
    loai_tai_san_id INT NOT NULL, hang_san_xuat NVARCHAR(100), nam_mua INT CHECK (nam_mua >= 2000), trang_thai_id INT NOT NULL,
    mo_ta NVARCHAR(255), da_xoa BIT DEFAULT 0, ngay_tao DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (loai_tai_san_id) REFERENCES LoaiTaiSan(id),
    FOREIGN KEY (trang_thai_id) REFERENCES TrangThaiTaiSan(id)
);

-- Máy chiếu (Vùng ID 1-16)
INSERT INTO TaiSan (ma_tai_san, ten_tai_san, loai_tai_san_id, hang_san_xuat, nam_mua, trang_thai_id, mo_ta) VALUES 
('MC001',N'Epson EB-E01',1,'Epson',2022,2,N'Tốt'), ('MC002',N'Epson EB-X06',1,'Epson',2022,2,N'Tốt'), ('MC003',N'Sony VPL-DX221',1,'Sony',2021,2,N'Tốt'), ('MC004',N'Sony VPL-DX241',1,'Sony',2022,2,N'Tốt'), ('MC005',N'Panasonic PT-LB305',1,'Panasonic',2023,2,N'Bền bỉ'),
('MC006',N'Panasonic PT-LB385',1,'Panasonic',2023,2,N'Bền bỉ'), ('MC007',N'ViewSonic PA503W',1,'ViewSonic',2022,2,N'Độ sáng cao'), ('MC008',N'Optoma X400LVe',1,'Optoma',2022,2,N'OK'), ('MC009',N'Casio XJ-V1',1,'Casio',2022,2,N'Laser Hybrid'), ('MC010',N'BenQ MS550',1,'BenQ',2022,2,N'Tương phản tốt'),
('MC011',N'InFocus IN112AA',1,'InFocus',2023,2,N'Giá rẻ'), ('MC012',N'Acer X1123HP',1,'Acer',2022,2,N'OK'), ('MC013',N'Vivitek DX273',1,'Vivitek',2022,2,N'OK'),
('MC014',N'Epson EB-FH52 Spare',1,'Epson',2024,1,N'Kho A'), ('MC015',N'Sony VPL-EX435 Spare',1,'Sony',2023,1,N'Kho B'), ('MC016',N'Panasonic PT-VW360',1,'Panasonic',2024,1,N'Kho B');

-- Điều hòa (Vùng ID 17-32)
INSERT INTO TaiSan (ma_tai_san, ten_tai_san, loai_tai_san_id, hang_san_xuat, nam_mua, trang_thai_id, mo_ta) VALUES 
('DH001',N'Panasonic Nanoe-G 1.5HP',3,'Panasonic',2021,2,N'Lọc không khí'), ('DH002',N'Panasonic Inverter 2.0HP',3,'Panasonic',2021,2,N'Phòng lớn'), ('DH003',N'Daikin Inverter 1.0HP',3,'Daikin',2022,2,N'Êm ái'), ('DH004',N'Daikin FTKF Series',3,'Daikin',2022,2,N'Tiết kiệm điện'), ('DH005',N'LG Dual Inverter 1.5HP',3,'LG',2023,2,N'Làm lạnh nhanh'),
('DH006',N'LG V13WIN',3,'LG',2023,2,N'Tốt'), ('DH007',N'Casper Sê-ri G',3,'Casper',2022,2,N'Bền bỉ'), ('DH008',N'Casper Eco 1HP',3,'Casper',2022,2,N'Máy êm'), ('DH009',N'Mitsubishi Heavy 1.5HP',3,'Mitsubishi',2022,2,N'Lạnh sâu'), ('DH010',N'Toshiba Inverter 1HP',3,'Toshiba',2022,2,N'Dùng ổn'),
('DH011',N'Samsung Wind-Free',3,'Samsung',2022,2,N'Không gió buốt'), ('DH012',N'Sharp J-Tech Inverter',3,'Sharp',2022,2,N'Tốt'), ('DH013',N'Aqua Inverter 1.5HP',3,'Aqua',2022,2,N'OK'),
('DH014',N'Daikin Spare Unit',3,'Daikin',2024,1,N'Kho Vật tư'), ('DH015',N'Pana Spare Unit',3,'Panasonic',2024,1,N'Kho Vật tư'), ('DH016',N'LG Spare Unit',3,'LG',2023,1,N'Kho Vật tư');

-- Máy tính (Vùng ID 33-57)
INSERT INTO TaiSan (ma_tai_san, ten_tai_san, loai_tai_san_id, hang_san_xuat, nam_mua, trang_thai_id, mo_ta) VALUES 
('PC001',N'Dell Optiplex 7080 SFF',2,'Dell',2023,2,N'i7 Gen 10'),('PC002',N'Dell Optiplex 3050 Micro',2,'Dell',2023,2,N'i5 Gen 7'),('PC003',N'Dell Vostro 3888',2,'Dell',2023,2,N'i5 Gen 10'),('PC004',N'Dell Precision 3640',2,'Dell',2023,2,N'Workstation'),('PC005',N'Dell Inspiron 3910',2,'Dell',2023,2,N'Mới'),
('PC006',N'HP ProDesk 400 G7',2,'HP',2022,2,N'i5 Gen 10'),('PC007',N'HP EliteDesk 800 G6',2,'HP',2022,2,N'i7 Gen 10'),('PC008',N'HP Pavilion TP01',2,'HP',2022,2,N'Dùng tốt'),('PC009',N'HP Slim S01',2,'HP',2022,2,N'Nhỏ gọn'),('PC010',N'HP Workstation Z2',2,'HP',2022,2,N'Đồ họa'),
('PC011',N'Acer Veriton M200',2,'Acer',2023,2,N'i3 Gen 12'),('PC012',N'Acer Aspire XC',2,'Acer',2023,2,N'Văn phòng'),('PC013',N'Lenovo ThinkCentre M70s',2,'Lenovo',2023,2,N'i5 Gen 12'),('PC014',N'Lenovo IdeaCentre 3',2,'Lenovo',2023,2,N'Tốt'),('PC015',N'Lenovo Legion Tower',2,'Lenovo',2023,2,N'Hiệu năng cao'),
('PC016',N'ASUS ExpertCenter D5',2,'ASUS',2022,2,N'Độ bền cao'),('PC017',N'ASUS ROG Strix GA',2,'ASUS',2022,2,N'Máy mạnh'),('PC018',N'Mac Mini M1',2,'Apple',2022,2,N'Lab iOS'),('PC019',N'Mac Mini M2',2,'Apple',2022,2,N'Lab iOS'),('PC020',N'iMac 24-inch M1',2,'Apple',2022,2,N'Lab Design'),
('PC021',N'Dell Optiplex Spare',2,'Dell',2024,1,N'Kho IT'), ('PC022',N'HP ProDesk Spare',2,'HP',2024,1,N'Kho IT'), ('PC023',N'ThinkCentre Spare',2,'Lenovo',2023,1,N'Kho IT'), ('PC024',N'ExpertCenter Spare',2,'ASUS',2024,1,N'Kho IT'), ('PC025',N'Mac Mini M2 Spare',2,'Apple',2023,1,N'Kho IT');

-- Thiết bị khác (Vùng ID 58-61)
INSERT INTO TaiSan (ma_tai_san, ten_tai_san, loai_tai_san_id, hang_san_xuat, nam_mua, trang_thai_id, mo_ta) VALUES 
('LO001', N'Dàn loa Sony V73D', 4, 'Sony', 2023, 1, N'Loa hội trường'), ('LO002', N'Hệ thống âm trần Bosch', 4, 'Bosch', 2024, 1, N'Chờ lắp'),
('BG001', N'Bộ bàn ghế GV Gỗ tự nhiên', 5, N'Hòa Phát', 2024, 1, N'Mẫu 2024'), ('BG002', N'Bàn SV chân sắt sơn tĩnh điện', 5, N'Xuân Hòa', 2024, 1, N'Kho B');

/* 10. GÁN TÀI SẢN VAO PHÒNG (Khớp thứ tự ID ở trên) */
CREATE TABLE Phong_TaiSan (
    id INT PRIMARY KEY IDENTITY(1,1), phong_id INT NOT NULL, tai_san_id INT NOT NULL,
    so_luong INT DEFAULT 1 CHECK (so_luong > 0), nguoi_gan INT NOT NULL, ghi_chu NVARCHAR(255), ngay_gan DATETIME DEFAULT GETDATE(),
    CONSTRAINT UQ_PhongTaiSan UNIQUE(phong_id, tai_san_id),
    FOREIGN KEY (phong_id) REFERENCES PhongHoc(id) ON DELETE CASCADE,
    FOREIGN KEY (tai_san_id) REFERENCES TaiSan(id) ON DELETE CASCADE,
    FOREIGN KEY (nguoi_gan) REFERENCES NguoiDung(id)
);

-- Gán Máy chiếu (Tài sản ID 1 -> 13)
INSERT INTO Phong_TaiSan (phong_id, tai_san_id, nguoi_gan, ghi_chu) VALUES 
(1,1,1,N'Treo trần'), (2,2,1,N'Treo trần'), (3,3,1,N'P.Máy A103'), (4,4,1,N'P.Máy A104'), (5,5,1,N'Lab 105'), (6,6,1,N'Treo trần'), (7,7,1,N'Treo trần'), (8,8,1,N'P.Máy A203'), (9,9,1,N'P.Máy A204'), (10,10,1,N'Lab 205'), (11,11,1,N'Treo trần'), (12,12,1,N'Treo trần'), (13,13,1,N'Bàn GV A303');

-- Gán Điều hòa (Tài sản ID 17 -> 29)
INSERT INTO Phong_TaiSan (phong_id, tai_san_id, nguoi_gan, ghi_chu) VALUES 
(1,17,1,N'Trung tâm'), (2,18,1,N'Trung tâm'), (3,19,1,N'Dưới loa'), (4,20,1,N'Dưới loa'), (5,21,1,N'Dãy A'), (6,22,1,N'Bên trái'), (7,23,1,N'Bên trái'), (8,24,1,N'Phòng máy'), (9,25,1,N'Phòng máy'), (10,26,1,N'Phòng Lab'), (11,27,1,N'Góc cửa'), (12,28,1,N'Góc cửa'), (13,29,1,N'Dãy B');

-- Gán Máy tính (Tài sản ID 33 -> 52)
INSERT INTO Phong_TaiSan (phong_id, tai_san_id, nguoi_gan, ghi_chu) VALUES 
(3,33,1,N'M1'), (3,34,1,N'M2'), (3,35,1,N'M3'), (3,36,1,N'M4'), (3,37,1,N'M5'),
(4,38,1,N'M6'), (4,39,1,N'M7'), (4,40,1,N'M8'), (4,41,1,N'M9'), (4,42,1,N'M10'),
(8,43,1,N'M11'), (8,44,1,N'M12'), (8,45,1,N'M13'), (8,46,1,N'M14'), (8,47,1,N'M15'),
(9,48,1,N'M16'), (9,49,1,N'M17'), (9,50,1,N'M18'), (9,51,1,N'M19'), (9,52,1,N'M20');

/* 11. CÁC BẢNG LỊCH SỬ & SỬA CHỮA */
CREATE TABLE LichSuTaiSan (
    id INT PRIMARY KEY IDENTITY(1,1), han_dong NVARCHAR(20) NOT NULL, tai_san_id INT NULL, phong_id INT NULL, nguoi_dung_id INT NULL,
    gia_tri_cu NVARCHAR(500), gia_tri_moi NVARCHAR(500), thoi_gian DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (tai_san_id) REFERENCES TaiSan(id), FOREIGN KEY (phong_id) REFERENCES PhongHoc(id), FOREIGN KEY (nguoi_dung_id) REFERENCES NguoiDung(id)
);

CREATE TABLE YeuCauSuaChua (
    id INT IDENTITY(1,1) PRIMARY KEY, tai_san_id INT NOT NULL FOREIGN KEY REFERENCES TaiSan(id),
    admin_tao_id INT NOT NULL FOREIGN KEY REFERENCES NguoiDung(id), staff_nhan_id INT NOT NULL FOREIGN KEY REFERENCES NguoiDung(id),
    mo_ta_loi NVARCHAR(MAX), trang_thai INT DEFAULT 0, ngay_tao DATETIME DEFAULT GETDATE(), ngay_cap_nhat DATETIME DEFAULT GETDATE()
);

PRINT 'COMPLETE! DATABASE: Project1 (67 Assets, High Variety)';
