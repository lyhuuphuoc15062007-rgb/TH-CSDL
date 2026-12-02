CREATE DATABASE QL_NHANVIEN2
GO

USE QL_NHANVIEN2
GO

CREATE TABLE PHONG_BAN
(
	MAPB NVARCHAR (10) NOT NULL,
	TENPB NVARCHAR (50),
	DIADIEM NVARCHAR (50),
	PRIMARY KEY (MAPB)
)

CREATE TABLE NHANVIEN
(
	MANV NVARCHAR(10) NOT NULL,
	TENNV NVARCHAR(50),
	NGAYSINH DATE,
	DIACHI NVARCHAR (50),
	PHAI NVARCHAR (5),
	LUONG MONEY,
	MAPB NVARCHAR (10),
	PRIMARY KEY (MANV)
)
ALTER TABLE NHANVIEN ADD MANQL NVARCHAR (10);
ALTER TABLE NHANVIEN ADD CONSTRAINT FK_QL_NV FOREIGN KEY (MANQL) REFERENCES NHANVIEN(MANV);
ALTER TABLE NHANVIEN ADD CONSTRAINT FK_NV_PB FOREIGN KEY (MAPB) REFERENCES PHONG_BAN(MAPB);

CREATE TABLE DEAN
(
	MADA NVARCHAR(10) NOT NULL,
	TENDA NVARCHAR(50),
	DIADIEMDA NVARCHAR(50),
	NGAYBD DATE,
	PRIMARY KEY (MADA)
)

CREATE TABLE PHANCONG
(
	MADA NVARCHAR(10),
	MANV NVARCHAR(10),
	NGAYPC DATE
)
ALTER TABLE PHANCONG ADD CONSTRAINT FK_PC_DA FOREIGN KEY (MADA) REFERENCES DEAN (MADA);
ALTER TABLE PHANCONG ADD CONSTRAINT FK_PC_NV FOREIGN KEY (MANV) REFERENCES NHANVIEN (MANV);

CREATE TABLE THANHNHAN
(
	MANV NVARCHAR (10),
	TENTN NVARCHAR (50),
	PHAI_TN NVARCHAR (5),
	NGAYSINH_TN DATE,
	QUANHE NVARCHAR (15)
)
ALTER TABLE THANHNHAN ADD CONSTRAINT FK_TN_NV FOREIGN KEY (MANV) REFERENCES NHANVIEN(MANV);

CREATE TABLE THENHANVIEN
(
	MANV NVARCHAR (10),
	NGAYCAP DATE
)
ALTER TABLE THENHANVIEN ADD CONSTRAINT FK_TNV_NV FOREIGN KEY (MANV) REFERENCES NHANVIEN(MANV);


INSERT INTO PHONG_BAN(MAPB,TENPB,DIADIEM)
VALUES
	('PH001', N'Kế hoạch', N'Tầng 1 nhà A'),
    ('PH002', N'Quản trị', N'Tầng 1 nhà B'),
    ('PH003', N'Nhân sự', N'Tầng 2 nhà A'),
    ('PH004', N'Tài vụ', N'Tầng 3 nhà A'),
    ('PH005', N'Đầu tư', N'Tầng 2 nhà B'),
    ('PH006', N'Vật tư', N'Tầng 3 nhà B'),
    ('PH007', N'Tư vấn', N'Tầng 3 nhà B');


SELECT * FROM NHANVIEN
INSERT INTO NHANVIEN (MANV, TENNV, NGAYSINH, DIACHI, PHAI, LUONG, MANQL, MAPB)
VALUES 
    ('NV0001', N'Nguyễn Văn Nam', '1988-07-12', N'Tây Ninh', N'Nam', 15000000, 'NV0009', 'PH003'),
    ('NV0002', N'Nguyễn Kim Ánh', '1990-02-10', N'TP. HCM', N'Nữ', 8000000, 'NV0009', 'PH003'),
    ('NV0003', N'Nguyễn Thị Châu', '1979-10-12', N'Vũng Tàu', N'Nữ', 12000000, 'NV0006', 'PH003'),
    ('NV0004', N'Trần Văn Út', '1977-08-23', N'Hà Nội', N'Nam', 7000000, 'NV0005', 'PH002'),
    ('NV0005', N'Trần Lệ Quyên', '1987-12-22', N'Hà Nội', N'Nữ', 9000000, 'NV0005', 'PH002'),
    ('NV0006', N'Bùi Đức Chí', '1987-11-10', N'TP. HCM', N'Nam', 10000000, 'NV0008', 'PH003');
ALTER TABLE NHANVIEN NOCHECK CONSTRAINT FK_QL_NV;

SELECT * FROM DEAN;
INSERT INTO DEAN (MADA, TENDA, DIADIEMDA, NGAYBD)
VALUES 
    ('DA001', N'Đền bù giải toả', N'Phường 12, Q. Tân Bình', '2015-01-01'),
    ('DA002', N'Giải phóng mặt bằng', N'Phường 12, Q. Tân Bình', '2015-06-01'),
    ('DA003', N'Cải tạo mặt đường số 9', N'Phường Tây Thạnh, Q. Tân Phú', '2016-01-01'),
    ('DA004', N'Bắt đầu thi công', N'Phường 26, Q. Bình Thạnh', '2016-05-04'),
    ('DA005', N'Hoàn thiện mặt bằng', N'Phường Tân Quy, Quận 7', '2016-12-10');

SELECT * FROM PHANCONG;
INSERT INTO PHANCONG (MANV, MADA, NGAYPC)
VALUES 
    ('NV0001', 'DA001', '2015-02-05'),
    ('NV0001', 'DA003', '2016-03-17'),
    ('NV0003', 'DA003', '2016-01-01'),
    ('NV0005', 'DA004', '2016-05-10'),
    ('NV0007', 'DA005', '2016-12-20');
ALTER TABLE PHANCONG NOCHECK CONSTRAINT FK_PC_NV, FK_PC_DA;

SELECT * FROM THANHNHAN;
INSERT INTO THANHNHAN (MANV, TENTN, PHAI_TN, NGAYSINH_TN, QUANHE)
VALUES 
    ('NV0001', N'Nguyễn Văn Bình', N'Nam', '1983-05-22', N'Anh'),
    ('NV0002', N'Nguyễn Chính Nghĩa', N'Nam', '1998-03-07', N'Em'),
    ('NV0005', N'Lê Anh Hùng', N'Nam', '1978-04-05', N'Chồng'),
    ('NV0006', N'Bùi Đại An', N'Nam', '1976-12-03', N'Anh'),
    ('NV0008', N'Lê Thảo Nguyên', N'Nữ', '1985-06-12', N'Vợ'),
    ('NV0009', N'Trần Thanh Nhàn', N'Nữ', '1979-05-30', N'Chị');
ALTER TABLE THANHNHAN NOCHECK CONSTRAINT FK_TN_NV;

SELECT * FROM THENHANVIEN;
INSERT INTO THENHANVIEN (MANV, NGAYCAP)
VALUES 
    ('NV0001', '2018-03-05'),
    ('NV0002', '2019-03-17'),
    ('NV0003', '2020-01-01'),
    ('NV0004', '2020-05-10'),
    ('NV0005', '2021-12-20');
--1. Tạo bảng ảo hiển thị danh sách nhân viên (MANV, HOTEN), ngày cấp thẻ nhân viên tương ứng với từng nhân viên?
SELECT * FROM NV_DSNV;
GO
CREATE VIEW NV_DSNV
AS
SELECT NV.MANV, NV.TENNV, TNV.NGAYCAP
FROM NHANVIEN NV
JOIN THENHANVIEN TNV ON NV.MANV = TNV.MANV;
--2. Tìm những nhân viên (MANV, HOTEN, NGAYSINH, DIACHI, PHAI, LUONG, MANQL, MAPH) có lương trên 10.000.000 đồng
SELECT NV.*
FROM NHANVIEN NV
WHERE NV.LUONG > 10000000;
--3. Cho biết họ tên của những nhân viên nam ở TP. HCM hoặc nhân viên nữ ở Hà Nội.
SELECT NV.TENNV
FROM NHANVIEN NV
WHERE (NV.PHAI = N'Nam' AND NV.DIACHI = N'TP. HCM')
OR (NV.PHAI = N'Nữ' AND NV.DIACHI = N'Hà Nội');
--4. Cho biết mã người quản lý của nhân viên Nguyễn Kim Ánh.
SELECT MANQL
FROM NHANVIEN
WHERE TENNV = N'Nguyễn Kim Ánh';
--5. Tìm mã và họ tên những nhân viên thuộc phòng Quản trị.
SELECT MANV, TENNV
FROM NHANVIEN
INNER JOIN PHONG_BAN ON NHANVIEN.MAPB = PHONG_BAN.MAPB
WHERE PHONG_BAN.TENPB = N'Quản trị';
--6. Liệt kê danh sách gồm mã, họ tên và địa chỉ của những nhân viên thuộc phòng Nhân sự.   
SELECT NV.MANV, NV.TENNV, NV.DIACHI
FROM NHANVIEN NV
INNER JOIN PHONG_BAN PB ON NV.MAPB = PB.MAPB
WHERE PB.TENPB = N'Nhân sự';
--7. Cho biết ngày sinh, địa chỉ và tên phòng làm việc của nhân viên Trần Lệ Quyên.
SELECT NV.NGAYSINH, NV.DIACHI, PB.TENPB
FROM NHANVIEN NV
INNER JOIN PHONG_BAN PB ON NV.MAPB = PB.MAPB
WHERE NV.TENNV = N'Trần Lệ Quyên';
--8. Tìm những nhân viên có lương lớn hơn 15.000.000 đồng ở phòng Nhân sự hoặc lương lớn hơn 20.000.000 đồng ở phòng Quản trị. Thông tin bao gồm tất cả các cột trên bảng NHANVIEN.
SELECT NV.*
FROM NHANVIEN NV
INNER JOIN PHONG_BAN PB ON NV.MAPB = PB.MAPB
WHERE (NV.LUONG > 15000000 AND PB.TENPB = N'Nhân sự') OR (NV.LUONG > 20000000 AND PB.TENPB = N'Quản trị');
--9. Phòng Quản trị có bao nhiêu nhân viên?
SELECT COUNT (*) AS 'SO LUONG NV PHONG QUAN TRI'
FROM PHONG_BAN PB
INNER JOIN NHANVIEN NV ON PB.MAPB = NV.MAPB
WHERE PB.TENPB = N'Quản trị'
GROUP BY (PB.TENPB);
--10. Tìm tên những nữ nhân viên và tên người thân của họ.
SELECT NV.TENNV, TN.TENTN
FROM NHANVIEN NV
INNER JOIN THANHNHAN TN ON NV.MANV = TN.MANV
WHERE NV.PHAI = N'Nữ';
--11. Với mỗi phòng ban liệt kê tên phòng ban và lương trung bình của những nhân viên làm việc cho phòng ban đó.
SELECT PB.TENPB, AVG(NV.LUONG) AS 'LUONG TRUNG BINH'
FROM PHONG_BAN PB
JOIN NHANVIEN NV ON PB.MAPB = NV.MAPB
GROUP BY PB.MAPB, PB.TENPB;
-- 12. Cho biết danh sách nhân viên (MANV, HOTEN) không làm quản lý.
SELECT MANV, TENNV
FROM NHANVIEN
WHERE MANV NOT IN (SELECT MANQL
                   FROM NHANVIEN
                   WHERE MANQL IS NOT NULL);
--13. Cho biết danh sách những nhân viên làm quản lý (MANQL, HOTEN).
SELECT MANV, TENNV
FROM NHANVIEN
WHERE MANV IN (SELECT MANQL
               FROM NHANVIEN
               WHERE MANQL IS NOT NULL);
--14. Cho biết danh sách những nhân viên (MANV, HOTEN) không có thân nhân.
SELECT NV.MANV, NV.TENNV
FROM NHANVIEN NV
LEFT JOIN THANHNHAN TN ON NV.MANV = TN.MANV
WHERE TN.MANV IS  NULL;
--15. Cho biết mã và họ tên nhân viên có lương thấp nhất.
SELECT MANV, TENNV, FORMAT(LUONG, 'N0') AS LUONG_THAP_NHAT
FROM NHANVIEN NV
WHERE LUONG = (SELECT MIN (LUONG) FROM NHANVIEN);
--16. Cho biết mã và họ tên nhân viên có lương cao nhất phòng Nhân sự.
SELECT MANV, TENNV, FORMAT(LUONG, 'N0') AS LUONG_CAO_NHAT
FROM NHANVIEN
INNER JOIN PHONG_BAN ON NHANVIEN.MAPB = PHONG_BAN.MAPB
WHERE PHONG_BAN.TENPB = N'Nhân sự' AND NHANVIEN.LUONG = (SELECT MAX (LUONG) FROM NHANVIEN);
--17. Cho biết tên những đề án có ít nhất hai nhân viên tham gia.
SELECT DA.TENDA
FROM DEAN DA, PHANCONG PC
WHERE DA.MADA = PC.MADA
GROUP BY DA.MADA, DA.TENDA
HAVING COUNT(DISTINCT PC.MANV) >= 2;                       
--18. Những nhân viên nào (MANV, HOTEN) tham gia cả hai đề án DA003 và DA004?
SELECT NV.MANV, NV.TENNV
FROM NHANVIEN NV
INNER JOIN PHANCONG PC ON NV.MANV = PC.MANV
INNER JOIN DEAN DA ON PC.MADA = DA.MADA
WHERE PC.MADA = 'DA003' OR PC.MADA = 'DA004';
--19. Những nhân viên nào (HOTEN) có lương lớn hơn lương cao nhất của các nhân viên phòng Quản trị?
SELECT NV1.*, PB1.TENPB
FROM NHANVIEN NV1, PHONG_BAN PB1
WHERE NV1.MAPB = PB1.MAPB AND NV1.LUONG > (SELECT MAX(NV2.LUONG)
                   FROM NHANVIEN NV2, PHONG_BAN PB
                   WHERE NV2.MAPB = PB.MAPB AND PB.TENPB = N'Quản trị'
                   );

--20. Phòng ban nào có số nhân viên nhiều hơn số nhân viên của phòng Kế hoạch?
SELECT PB1.TENPB, COUNT (*) AS 'SO LUONG NV'
FROM PHONG_BAN PB1
INNER JOIN NHANVIEN NV1 ON PB1.MAPB = NV1.MAPB
GROUP BY PB1.TENPB
HAVING COUNT (*) > ( SELECT COUNT (*)
                    FROM PHONG_BAN PB2, NHANVIEN NV2
                    WHERE PB2.MAPB = NV2.MAPB AND PB2.TENPB =N'Kế hoạch');
--21. Liệt kê ba nhân viên (MANV, HOTEN) có mức lương cao nhất.     
SELECT TOP 3 NV.MANV , NV.TENNV
FROM NHANVIEN NV
ORDER BY NV.LUONG DESC;
--22. Cập nhật tăng 10% lương cho những nhân viên đã từng tham gia ít nhất hai đề án.
UPDATE NHANVIEN
SET LUONG = LUONG + (LUONG * 0.1)
WHERE MANV IN (
                SELECT MANV
                FROM PHANCONG
                GROUP BY MANV
                HAVING COUNT (DISTINCT MADA) >= 2)
--23. Cho biết mã và họ tên những nhân viên tham gia tất cả các đề án.
SELECT NV.MANV, NV.TENNV
FROM NHANVIEN NV
JOIN PHANCONG PC ON NV.MANV = PC.MANV
GROUP BY NV.MANV, NV.TENNV
HAVING COUNT(DISTINCT PC.MADA) = (
    SELECT COUNT(*)
    FROM DEAN
);
--24. Có bao nhiêu đề án bắt đầu từ ngày 01/01/2016?
SELECT COUNT (*) AS 'SO LUONG DE AN'
FROM DEAN DA
WHERE DA.NGAYBD = '2016-01-01';
--25. Tầng 1 nhà A có bao nhiêu phòng ban?
SELECT COUNT (*) AS 'SO LUONG PB O TANG 1 NHA A'
FROM PHONG_BAN 
WHERE DIADIEM = N'Tầng 1 nhà A';
--26. Cho biết danh sách những nhân viên làm quản lý (MANV, HOTEN) và số lượng nhân viên thuộc nhân viên đó quản lý.
SELECT NV1.MANV, NV1.TENNV, COUNT(NV2.MANV) AS SOLUONG
FROM NHANVIEN NV1, NHANVIEN NV2
WHERE NV1.MANV = NV2.MANQL
GROUP BY NV1.MANV, NV1.TENNV;
--27. Cho biết danh sách những nhân viên quản lý (MANV, HOTEN) quản lý từ 2 nhân viên trở lên.
SELECT NV1.MANV, NV1.TENNV, COUNT(NV2.MANV) AS SOLUONG
FROM NHANVIEN NV1, NHANVIEN NV2
WHERE NV1.MANV = NV2.MANQL
GROUP BY NV1.MANV, NV1.TENNV
HAVING COUNT (*) >= 2;