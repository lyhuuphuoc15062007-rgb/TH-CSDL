CREATE DATABASE QL_LINHKIEN2;
GO

USE QL_LINHKIEN2;
GO

CREATE TABLE LOAILK
(
	MALOAI NVARCHAR(10) PRIMARY KEY,
	TENLOAI NVARCHAR(50)
)

CREATE TABLE LINHKIEN
(
	MALK NVARCHAR (10) PRIMARY KEY,
	TENLK NVARCHAR (50),
	NGAYSX DATE,
	TGBH INT,
	MALOAI NVARCHAR (10),
	NSX NVARCHAR (50),
	DVT NVARCHAR (10),
)
ALTER TABLE LINHKIEN ADD CONSTRAINT FK_LK_LLK FOREIGN KEY (MALOAI) REFERENCES LOAILK(MALOAI);

CREATE TABLE KHACHHANG
(
	MAKH NVARCHAR (10) PRIMARY KEY,
	TENKH NVARCHAR (50),
	DCHI NVARCHAR (50),
	DTHOAI NVARCHAR (13)
)

CREATE TABLE HOADON
(
	MAHD NVARCHAR (10) PRIMARY KEY,
	NGAYHD DATE,
	MAKH NVARCHAR (10),
	CONSTRAINT FK_HD_KH FOREIGN KEY (MAKH) REFERENCES KHACHHANG(MAKH),
	TONGTIEN MONEY
)

CREATE TABLE CHITIETHD
(
	MAHD NVARCHAR (10),
	CONSTRAINT FK_CTHD_HD FOREIGN KEY (MAHD) REFERENCES HOADON(MAHD),
	MALK NVARCHAR (10),
	CONSTRAINT FK_CTHD_LK FOREIGN KEY (MALK) REFERENCES LINHKIEN(MALK),
	SOLUONG INT,
	DONGIA MONEY,
)

------------------------------------------------------
SELECT * FROM LOAILK;
INSERT INTO LOAILK (MALOAI, TENLOAI) VALUES 
    ('MOU', N'Chuột'),
    ('LAP', N'Máy tính xách tay'),
    ('CPU', N'Bộ xử lý'),
    ('PCX', N'Máy tính để bàn'),
    ('MAI', N'Mainboard');
------------------------------------------------------
SELECT * FROM LINHKIEN;
INSERT INTO LINHKIEN (MALK, TENLK, NGAYSX, TGBH, MALOAI, NSX, DVT)
VALUES 
    ('MOU001', N'Chuột quang có dây', '2014-01-01', 12, 'MOU', N'Genius', N'Cái'),
    ('MOU002', N'Chuột quang không dây', '2015-02-04', 12, 'MOU', N'Mitsumi', N'Cái'),
    ('MOU003', N'Chuột không dây', '2014-04-02', 24, 'MOU', N'Abroad', N'Cái'),
    ('CPU001', N'CPU ADM', '2015-04-05', 24, 'CPU', N'Abroad', N'Cái'),
    ('CPU002', N'CPU INTEL', '2016-02-07', 36, 'CPU', N'Mitsumi', N'Cái'),
    ('CPU003', N'CPU ASUS', '2015-12-08', 36, 'CPU', N'Abroad', N'Cái'),
    ('MAI001', N'Mainboard ASUS', '2015-12-04', 36, 'MAI', N'Mitsumi', N'Cái'),
    ('MAI002', N'Mainboard ATXX', '2016-03-03', 12, 'MAI', N'Mitsumi', N'Cái'),
    ('MAI003', N'Mainboard ACER', '2015-04-14', 12, 'MAI', N'Genius', N'Cái'),
    ('PCX001', N'Acer 20144', '2015-10-19', 12, 'PCX', N'Acer', N'Bộ');
------------------------------------------------------
SELECT * FROM KHACHHANG;
INSERT INTO KHACHHANG (MAKH, TENKH, DCHI, DTHOAI)
VALUES 
    ('KH001', N'Nguyễn Thu Tâm', N'Tây Ninh', '0989751723'),
    ('KH002', N'Đinh Bảo Lộc', N'Lâm Đồng', '0918234654'),
    ('KH003', N'Trần Thanh Diệu', N'TP. HCM', '0978123765'),
    ('KH004', N'Hồ Tuấn Thành', N'Hà Nội', '0909456768'),
    ('KH005', N'Huỳnh Kim Ánh', N'Khánh Hòa', '0932987567');
------------------------------------------------------
SELECT * FROM HOADON;
INSERT INTO HOADON (MAHD, NGAYHD, MAKH, TONGTIEN)
VALUES 
    ('HD001', '2015-04-01', 'KH001', NULL),
    ('HD002', '2016-05-15', 'KH005', NULL),
    ('HD003', '2016-06-14', 'KH004', NULL),
    ('HD004', '2016-06-03', 'KH005', NULL),
    ('HD005', '2016-06-05', 'KH001', NULL),
    ('HD006', '2016-07-07', 'KH003', NULL),
    ('HD007', '2016-08-12', 'KH002', NULL),
    ('HD008', '2016-09-25', 'KH003', NULL);
------------------------------------------------------
SELECT * FROM CHITIETHD;
INSERT INTO CHITIETHD (MAHD, MALK, SOLUONG, DONGIA)
VALUES 
    ('HD001', 'MOU001', 2, 1000000),
    ('HD002', 'MOU002', 1, 2000000),
    ('HD003', 'MOU003', 6, 3000000),
    ('HD004', 'CPU001', 5, 500000),
    ('HD005', 'CPU002', 6, 560000),
    ('HD006', 'CPU003', 3, 400000),
    ('HD006', 'MAI001', 1, 200000),
    ('HD007', 'MAI002', 1, 150000),
    ('HD007', 'MAI003', 2, 160000),
    ('HD007', 'MOU001', 1, 1000000),
    ('HD008', 'CPU001', 2, 500000);
------------------------------------------------------
-- =========================================================================
-- BÀI 3: CƠ SỞ DỮ LIỆU QL_LINHKIEN
-- =========================================================================

-- Câu 1: Cập nhật tổng tiền cho mỗi hóa đơn theo công thức: TONGTIEN = Σ (SOLUONG * DONGIA)
UPDATE HOADON
SET TONGTIEN = (SELECT SUM(CT.SOLUONG * CT.DONGIA)
                FROM CHITIETHD CT
                WHERE CT.MAHD = HOADON.MAHD)
-- Câu 2: Cho biết tên những linh kiện được sản xuất bởi nhà sản xuất Genius và có đơn vị tính là Cái.
SELECT LINHKIEN.*
FROM LINHKIEN
WHERE NSX = N'Genius'  AND DVT = N'Cái'; 
-- Câu 3: Cho biết thông tin những linh kiện có thời gian bảo hành là 24 tháng.
SELECT LINHKIEN.*
FROM LINHKIEN
WHERE TGBH = 24;
-- Câu 4: Hoá đơn nào được lập trong tháng 06/2016?
SELECT HOADON.*
FROM HOADON
WHERE NGAYHD LIKE '%2016-06%';
--Cách 2:
SELECT *
FROM HOADON
WHERE NGAYHD >= '2016-06-01'
AND NGAYHD < '2016-07-01';
-- Câu 5: Tên và đơn vị tính của các linh kiện có đơn giá lớn hơn 1.000.000 VND.
SELECT LK.TENLK, LK.DVT, FORMAT(CT.DONGIA, 'N0') AS 'DON GIA'
FROM LINHKIEN LK, CHITIETHD CT
WHERE LK.MALK = CT.MALK AND CT.DONGIA > 1000000;
-- Câu 6: Thông tin những linh kiện (MALK, TENLK, NSX, DVT) được bán ra trước ngày 31/05/2015.
SELECT LK.MALK, LK.TENLK, LK.NSX, LK.DVT, HD.NGAYHD
FROM LINHKIEN LK
INNER JOIN CHITIETHD CT ON LK.MALK = CT.MALK
INNER JOIN HOADON HD ON CT.MAHD = HD.MAHD
WHERE HD.NGAYHD < '2015-05-31';
-- Câu 7: Cho biết danh sách những khách hàng mua linh kiện trong tháng 06/2016 có địa chỉ ở TP. HCM.
SELECT KH.*
FROM KHACHHANG KH, HOADON HD
WHERE KH.MAKH = HD.MAKH AND (HD.NGAYHD >= '2016-06-01' AND HD.NGAYHD < '2016-07-01') AND KH.DCHI = N'TP. HCM';
-- Câu 8: Cho biết tổng số lượng linh kiện trong hoá đơn HD007.
 SELECT HD.MAHD, SUM (CT.SOLUONG) AS 'TONG SO LINH KIEN'
 FROM HOADON HD, CHITIETHD CT
 WHERE HD.MAHD = CT.MAHD AND HD.MAHD = 'HD007'
 GROUP BY HD.MAHD;
-- Câu 9: Trong tháng 05/2016 có bao nhiêu khách hàng ở Tây Ninh đến mua hàng?
SELECT COUNT ( DISTINCT KH.MAKH) AS 'SO LUONG KHACH TN'
FROM KHACHHANG KH, HOADON HD
WHERE KH.MAKH = HD.MAKH AND KH.DCHI = N'Tây Ninh' AND (HD.NGAYHD >= '2016-05-01' AND HD.NGAYHD < '2016-06-01')
-- Câu 10: Cho biết số điện thoại và địa chỉ của khách hàng có mã KH001.
SELECT DTHOAI, DCHI
FROM KHACHHANG 
WHERE MAKH = 'KH001';
-- Câu 11: Trong tháng 05/2016 đã lập bao nhiêu đơn hàng?
SELECT COUNT(DISTINCT HD.MAHD) AS 'SO LUONG HD'
FROM HOADON HD
WHERE HD.NGAYHD >= '2016-05-01' AND HD.NGAYHD < '2016-06-01';
-- Câu 12: Tổng tiền của hoá đơn HD006 là bao nhiêu?
SELECT TONGTIEN
FROM HOADON
WHERE MAHD = 'HD006';
-- Câu 13: Tổng tiền của 2 hoá đơn HD005 và HD007 là bao nhiêu?
SELECT MAHD, SUM(TONGTIEN)
FROM HOADON
WHERE MAHD IN ('H005', 'HD007')
GROUP BY (MAHD);
-- Câu 14: Liệt kê mã hoá đơn và số linh kiện khác nhau trong từng hoá đơn.
SELECT CT.MAHD, COUNT (DISTINCT CT.MALK) AS 'SO LK KHAC NHAU'
FROM CHITIETHD CT
GROUP BY CT.MAHD;
-- Câu 15: Cho biết tên nhà sản xuất và số linh kiện đã bán của từng nhà sản xuất.
SELECT LK.NSX, SUM(CT.SOLUONG) AS 'SO LK DA BAN'
FROM LINHKIEN LK
INNER JOIN CHITIETHD CT ON LK.MALK = CT.MALK
GROUP BY LK.NSX;
-- Câu 16: Liệt kê mã hoá đơn và tổng tiền của từng hoá đơn.
SELECT MAHD, TONGTIEN
FROM HOADON HD;
-- Câu 17: Lập danh sách bao gồm tên khách hàng và mã hoá đơn có tổng tiền lớn hơn 10.000.000 VND.
SELECT KH.TENKH, HD.MAHD
FROM KHACHHANG KH
INNER JOIN HOADON HD ON KH.MAKH = HD.MAKH
WHERE HD.TONGTIEN > 10000000;
-- Câu 18: Mỗi loại linh kiện có bao nhiêu linh kiện.
SELECT LK.TENLK, COUNT(*) AS 'SO LUONG LK'
FROM LINHKIEN LK
GROUP BY LK.TENLK;
-- Câu 19: Những hoá đơn nào (MAHD) có số linh kiện lớn hơn 10?
SELECT CT.MAHD,SUM (CT.SOLUONG) AS 'SO LUONG LK'
FROM CHITIETHD CT
GROUP BY CT.MAHD
HAVING SUM (CT.SOLUONG) > 10;
-- Câu 20: Cho biết trị giá của những hoá đơn được lập ngày 07/07/2016.
SELECT TONGTIEN
FROM HOADON
WHERE NGAYHD = '2016-07-07';
-- Câu 21: Cho biết tên và số lượng của từng mặt hàng trong hoá đơn HD007.
SELECT LK.TENLK, SUM(CT.SOLUONG) AS 'SO LUONG'
FROM CHITIETHD CT
LEFT JOIN LINHKIEN LK ON CT.MALK = LK.MALK
WHERE MAHD = 'HD007'
GROUP BY LK.TENLK;