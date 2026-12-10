CREATE DATABASE QL_BENHNHAN
GO
-- Câu 1:
USE QL_BENHNHAN
GO

CREATE TABLE BENHNHAN
(
	MaBN Nvarchar (10) not null,
	HoTenBN Nvarchar (50),
	NgaySinh Date,
	GioiTinh Nvarchar (5),
	Constraint PK_BENHNHAN Primary Key (MaBN)
)

CREATE TABLE BACSI
(
	MaBS Nvarchar (10) not null,
	HoTenBS Nvarchar (50),
	ChuyenKhoa Nvarchar (40)
	Constraint PK_BACSI Primary Key (MaBS)
)

CREATE TABLE HOSOBENH
(
	MaHS Nvarchar (10) not null,
	NgayLap Date,
	MaBN Nvarchar (10),
	MaBS Nvarchar (10),
	CONSTRAINT PK_HOSOBENH PRIMARY KEY (MaHS),
	CONSTRAINT FK_HSB_BN FOREIGN KEY (MaBN) REFERENCES BENHNHAN (MaBN),
	CONSTRAINT FK_HSB_BS FOREIGN KEY (MaBS) REFERENCES BACSI (MaBS)
)

CREATE TABLE CHITIETKHAM
(
	MaHS Nvarchar (10),
	CONSTRAINT PK_CTK PRIMARY KEY (MaHS,ChanDoan),
	CONSTRAINT FK_CTK_HS FOREIGN KEY (MaHS) REFERENCES HOSOBENH (MaHS),
	ChanDoan Nvarchar (50),
	TienKham Money
)
-- Câu 2:

-- 1. Nhập dữ liệu bảng BENHNHAN 
INSERT INTO BENHNHAN (MaBN, HotenBN, NgaySinh, GioiTinh)
VALUES 
    ('BN01', N'Nguyễn Văn An', '1995-05-12', N'Nam'),
    ('BN02', N'Trần Thị Bình', '2000-11-20', N'Nữ'),
    ('BN03', N'Lê Hoàng Cường', '1988-02-08', N'Nam');

-- 2. Nhập dữ liệu bảng BACSI 
SELECT * FROM BACSI;
INSERT INTO BACSI (MaBS, HotenBS, ChuyenKhoa)
VALUES 
    ('BS01', N'Phạm Minh Tuấn', N'Nội tổng hợp'),
    ('BS02', N'Vũ Thị Lan', N'Tai Mũi Họng'),
    ('BS03', N'Đặng Quốc Bảo', N'Da liễu'),
    ('BS04', N'Nguyễn Văn Thanh', N'Tim mạch');
-- 3. Nhập dữ liệu bảng HOSOBENH 
INSERT INTO HOSOBENH (MaHS, NgayLap, MaBN, MaBS)
VALUES 
    ('HS04', '2026-12-06', 'BN01', 'BS01'),
    ('HS05', '2026-12-06', 'BN02', 'BS01'),
    ('HS06', '2026-12-06', 'BN03', 'BS01'),
    ('HS07', '2026-12-07', 'BN01', 'BS01'),
    ('HS08', '2026-12-07', 'BN02', 'BS01'),
    ('HS09', '2026-12-07', 'BN03', 'BS01'),
    ('HS10', '2026-12-08', 'BN01', 'BS01'),
    ('HS11', '2026-12-08', 'BN02', 'BS01'),
    ('HS12', '2026-12-08', 'BN03', 'BS01'),
    ('HS13', '2026-12-09', 'BN01', 'BS01'),
    ('HS14', '2026-12-09', 'BN02', 'BS01'),
    ('HS15', '2026-12-09', 'BN03', 'BS01'),
    ('HS16', '2026-12-10', 'BN01', 'BS01'),
    ('HS17', '2026-12-10', 'BN02', 'BS01'),
    ('HS18', '2026-12-10', 'BN03', 'BS01'),
    ('HS19', '2026-12-11', 'BN01', 'BS01'),
    ('HS20', '2026-12-11', 'BN02', 'BS01'),
    ('HS21', '2026-12-11', 'BN03', 'BS01'),
    ('HS22', '2026-12-12', 'BN01', 'BS01'),
    ('HS23', '2026-12-12', 'BN02', 'BS01');
INSERT INTO HOSOBENH (MaHS, NgayLap, MaBN, MaBS)
VALUES ('HS25', '2026-12-15', 'BN01', 'BS01');
-- 4. Nhập dữ liệu bảng CHITIETKHAM 
ALTER TABLE CHITIETKHAM CHECK CONSTRAINT FK_CTK_HS;
INSERT INTO CHITIETKHAM (MaHS, ChanDoan, TienKham)
VALUES 
    ('HS01', N'Rối loạn tiêu hóa', 150000),
    ('HS01', N'Viêm dạ dày nhẹ', 200000),
    ('HS02', N'Viêm họng cấp', 180000),
    ('HS03', N'Cao huyết áp', 250000);
-- Câu 3:
--3a.
SELECT BENHNHAN.* 
FROM BENHNHAN
WHERE GioiTinh = N'Nữ' AND YEAR(NGAYSINH) > 1990;
--3b. 
SELECT DISTINCT HS.MaHS, HS.NgayLap
FROM HOSOBENH HS, CHITIETKHAM CTK, BACSI BS
WHERE HS.MaHS = CTK.MaHS AND HS.MaBS = BS.MaBS
	AND CTK.ChanDoan LIKE N'%Viêm%' 
	AND BS.ChuyenKhoa = N'Nội tổng hợp';
--3c.
SELECT BS.MaBS, BS.HoTenBS, COUNT (HS.MaHS) AS 'SL HO SO BENH'
FROM BACSI BS, HOSOBENH HS
WHERE BS.MaBS = HS.MaBS
GROUP BY BS.MaBS, BS.HoTenBS
HAVING COUNT (HS.MaHS) > 20;
--Câu 4:
DROP VIEW DS_HSBN;

CREATE VIEW DS_HSBN
AS
SELECT 
    HS.MaHS, 
    HS.NgayLap, 
    BN.HoTenBN, 
    BS.HoTenBS, 
    BS.ChuyenKhoa, 
    CTK.ChanDoan, 
    CTK.TienKham
FROM HOSOBENH HS
INNER JOIN BENHNHAN BN ON HS.MaBN = BN.MaBN
INNER JOIN BACSI BS ON HS.MaBS = BS.MaBS
INNER JOIN CHITIETKHAM CTK ON HS.MaHS = CTK.MaHS
WHERE MONTH(HS.NgayLap) = 11 
  AND YEAR(HS.NgayLap) = 2025;
SELECT * FROM DS_HSBN;
--Câu 5:
ALTER TABLE BENHNHAN ADD DiaChi Nvarchar (50);
--
UPDATE BENHNHAN
SET NgaySinh = '1997-08-20'
WHERE MaBN = 'BN03';
--
SELECT * FROM BACSI;
DELETE FROM BACSI
WHERE HoTenBS = N'Nguyễn Văn Thanh';

