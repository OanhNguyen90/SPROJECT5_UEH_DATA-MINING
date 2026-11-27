---------------------------------------------------------------------------------------------------
-- Cập nhật: 23/03/2025
---------------------------------------------------------------------------------------------------
--  * Cơ sở dữ liệu KDHH_KDL dùng để minh họa cho các ngôn ngữ SQL-99 và MDX                     --
--  * Thêm bảng NHOM_HANG, đổi tên thuộc tính loaihh thành manh                                  --
--  * Các bảng tham chiếu cấp cao nhất sẽ giữ nguyên khóa là maXX                                --
--    Các bảng tham chiếu trực tiếp từ bảng dữ liệu sẽ có khóa là khoaXX                         --
--                                                                                               --
---------------------------------------------------------------------------------------------------
-- Các bảng tham chiếu cho DIMENSIONS:                                                           --
--                                                                                               --
--   NHOM_HANG(manh, tennh)                                                                      --
--   HANG_HOA(khoahh, mahh, tenhh, manh)                                                         --
--   KHU_VUC(makv, tentpho, tenmien, tenqgia, tenvung)                                            --
--   KHACH_HANG(khoakh, makh, tenkh, gioitinh, luatuoi, makv)                                    --
--   CUA_HANG(khoach, mach, tench, makv)                                                         --
--   THOI_GIAN(matg, ngay, thang, quy, nam)                                                      --
--                                                                                               --
-- Bảng dữ liệu phân tích:                                                                                 --
--   HOA_DON(sohd, mach, makh, ngayhd, ngaygh, cthd, mahh, soluong, dongia, thanhtien)           --
--                                                                                               --
---------------------------------------------------------------------------------------------------
-- Tạo cơ sở dữ liệu
IF EXISTS (
  SELECT
    *
  FROM
    sys.databases
  WHERE
    name = 'KDHH_KDL'
) BEGIN
USE master
DROP DATABASE KDHH_KDL END
GO
CREATE DATABASE KDHH_KDL
GO
USE KDHH_KDL
GO
-----------------------------------------------------------------------------------------------
-- Tạo các bảng tham chiếu cho DIMENSIONS
-----------------------------------------------------------------------------------------------
-- Bảng NHOM_HANG(manh, tennh)
CREATE TABLE NHOM_HANG (manh NVARCHAR(5) PRIMARY KEY, tennh NVARCHAR(30))
GO
INSERT INTO
  NHOM_HANG
VALUES
  ('BANHK', N'Bánh kẹo')
INSERT INTO
  NHOM_HANG
VALUES
  ('DAUAN', N'Dầu ăn')
INSERT INTO
  NHOM_HANG
VALUES
  ('NGK', N'Nước giải khát')
  -----------------------------------------------------------------------------------------------
  -- Bảng HANG_HOA(khoahh, mahh, tenhh, loaihh)                                                  
CREATE TABLE HANG_HOA (
  khoahh NUMERIC(5),
  mahh VARCHAR(13) PRIMARY KEY,
  tenhh NVARCHAR(30),
  manh NVARCHAR(5),
  FOREIGN KEY (manh) REFERENCES NHOM_HANG (manh)
)
GO
INSERT INTO
  HANG_HOA
VALUES
  (40001, 'HH000001', N'Trà xanh O2', 'NGK')
INSERT INTO
  HANG_HOA
VALUES
  (40002, 'HH000002', N'Coca cola', 'NGK')
INSERT INTO
  HANG_HOA
VALUES
  (40003, 'HH000003', N'Bánh ChocoPie', 'BANHK')
INSERT INTO
  HANG_HOA
VALUES
  (40004, 'HH000004', N'Dầu ăn Tường An', 'DAUAN')
INSERT INTO
  HANG_HOA
VALUES
  (40005, 'HH000005', N'Bánh AFC', 'BANHK')
INSERT INTO
  HANG_HOA
VALUES
  (40006, 'HH000006', N'Dầu ăn Neptune', 'DAUAN')
INSERT INTO
  HANG_HOA
VALUES
  (40007, 'HH000007', N'Bia Heineken', 'NGK')
INSERT INTO
  HANG_HOA
VALUES
  (40008, 'HH000008', N'Pepsi', 'NGK')
INSERT INTO
  HANG_HOA
VALUES
  (40009, 'HH000009', N'Cam ép Twister', 'NGK')
INSERT INTO
  HANG_HOA
VALUES
  (40010, 'HH000010', N'Sữa đậu nành Soya', 'NGK')
INSERT INTO
  HANG_HOA
VALUES
  (40011, 'HH000011', N'Bánh Hura', 'BANHK')
INSERT INTO
  HANG_HOA
VALUES
  (40012, 'HH000012', N'Bánh Oreo', 'BANHK')
INSERT INTO
  HANG_HOA
VALUES
  (40013, 'HH000013', N'Bánh Goute', 'BANHK')
INSERT INTO
  HANG_HOA
VALUES
  (40014, 'HH000014', N'Kẹo Alpenliebe', 'BANHK')
INSERT INTO
  HANG_HOA
VALUES
  (40015, 'HH000015', N'Kẹo Golia', 'BANHK')
  -----------------------------------------------------------------------------------------------
  -- Bảng KHU_VUC(makv, tentpho, tenmien, tenqgia, mavung)
CREATE TABLE KHU_VUC (
  makv NUMERIC(5) PRIMARY KEY,
  tentpho NVARCHAR(30),
  tenmien NVARCHAR(30),
  tenqgia NVARCHAR(30),
  mavung CHAR(5)
)
GO
INSERT INTO
  KHU_VUC
VALUES
  (10001, N'TPHCM', N'Miền Nam', N'Việt Nam', NULL)
INSERT INTO
  KHU_VUC
VALUES
  (10002, N'Cần Thơ', N'Miền Nam', N'Việt Nam', NULL)
INSERT INTO
  KHU_VUC
VALUES
  (
    10003,
    N'Đồng Nai',
    N'Miền Nam',
    N'Việt Nam',
    NULL
  )
INSERT INTO
  KHU_VUC
VALUES
  (
    10004,
    N'Bình Dương',
    N'Miền Nam',
    N'Việt Nam',
    NULL
  )
INSERT INTO
  KHU_VUC
VALUES
  (10005, N'Hà Nội', N'Miền Bắc', N'Việt Nam', NULL)
INSERT INTO
  KHU_VUC
VALUES
  (
    10006,
    N'Hải Phòng',
    N'Miền Bắc',
    N'Việt Nam',
    NULL
  )
INSERT INTO
  KHU_VUC
VALUES
  (
    10007,
    N'Nam Định',
    N'Miền Bắc',
    N'Việt Nam',
    NULL
  )
INSERT INTO
  KHU_VUC
VALUES
  (
    10008,
    N'Đà Nẵng',
    N'Miền Trung',
    N'Việt Nam',
    NULL
  )
INSERT INTO
  KHU_VUC
VALUES
  (10009, N'Huế', N'Miền Trung', N'Việt Nam', NULL)
INSERT INTO
  KHU_VUC
VALUES
  (
    10010,
    N'Quảng Ngãi',
    N'Miền Trung',
    N'Việt Nam',
    NULL
  )
INSERT INTO
  KHU_VUC
VALUES
  (10011, N'Oxford', N'Ohio', N'Hoa Kỳ', NULL)
INSERT INTO
  KHU_VUC
VALUES
  (
    10012,
    N'Baton Rouge',
    N'Louisiana',
    N'Hoa Kỳ',
    NULL
  )
INSERT INTO
  KHU_VUC
VALUES
  (
    10013,
    N'Milwaukee',
    N'Wisconsin',
    N'Hoa Kỳ',
    NULL
  )
INSERT INTO
  KHU_VUC
VALUES
  (
    10014,
    N'San Jose',
    N'California',
    N'Hoa Kỳ',
    NULL
  )
INSERT INTO
  KHU_VUC
VALUES
  (10015, N'Oxford', N'Mississippi', N'Hoa Kỳ', NULL)
INSERT INTO
  KHU_VUC
VALUES
  (
    10016,
    N'Oxford',
    N'Massachusetts',
    N'Hoa Kỳ',
    NULL
  )
  -----------------------------------------------------------------------------------------------
  -- Bảng CUA_HANG(khoach, mach, tench, makv)
CREATE TABLE CUA_HANG (
  khoach NUMERIC(5),
  mach VARCHAR(13) PRIMARY KEY,
  tench NVARCHAR(30),
  makv NUMERIC(5),
  FOREIGN KEY (makv) REFERENCES KHU_VUC (makv)
)
GO
INSERT INTO
  CUA_HANG
VALUES
  (30001, 'CH000001', N'Cửa hàng Q.5', 10001)
INSERT INTO
  CUA_HANG
VALUES
  (30002, 'CH000002', N'Cửa hàng Q.10', 10001)
INSERT INTO
  CUA_HANG
VALUES
  (30003, 'CH000003', N'Cửa hàng Cần Thơ', 10002)
INSERT INTO
  CUA_HANG
VALUES
  (30004, 'CH000004', N'Cửa hàng Long Thành', 10003)
INSERT INTO
  CUA_HANG
VALUES
  (30005, 'CH000005', N'Cửa hàng Thủ Dầu Một', 10004)
INSERT INTO
  CUA_HANG
VALUES
  (30006, 'CH000006', N'Cửa hàng Q.Hoàn Kiếm', 10005)
INSERT INTO
  CUA_HANG
VALUES
  (30007, 'CH000007', N'Cửa hàng Hải phòng', 10006)
INSERT INTO
  CUA_HANG
VALUES
  (30008, 'CH000008', N'Cửa hàng Nam Định', 10007)
INSERT INTO
  CUA_HANG
VALUES
  (30009, 'CH000009', N'Cửa hàng Đà Nẵng', 10008)
INSERT INTO
  CUA_HANG
VALUES
  (30010, 'CH000010', N'Cửa hàng Huế', 10009)
INSERT INTO
  CUA_HANG
VALUES
  (30011, 'CH000011', N'Royal Blue Grocery', 10011)
INSERT INTO
  CUA_HANG
VALUES
  (30012, 'CH000012', N'Orlando Grocery', 10012)
INSERT INTO
  CUA_HANG
VALUES
  (30013, 'CH000013', N'Foodie Store', 10013)
INSERT INTO
  CUA_HANG
VALUES
  (
    30014,
    'CH000014',
    N'Rainbow Grocery Store',
    10014
  )
INSERT INTO
  CUA_HANG
VALUES
  (30015, 'CH000015', N'Kosco - Baton Rouge', 10012)
INSERT INTO
  CUA_HANG
VALUES
  (30016, 'CH000016', N'Cửa hàng Tân Uyên', 10004)
  -----------------------------------------------------------------------------------------------
  -- Bảng KHACH_HANG(khoakh, makh, tenkh, gioitinh, luatuoi, makv)
CREATE TABLE KHACH_HANG (
  khoakh NUMERIC(5),
  makh VARCHAR(13) PRIMARY KEY,
  tenkh NVARCHAR(30),
  gioitinh VARCHAR(1),
  luatuoi VARCHAR(5),
  makv NUMERIC(5),
  FOREIGN KEY (makv) REFERENCES KHU_VUC (makv)
)
INSERT INTO
  KHACH_HANG
VALUES
  (
    20001,
    'KH000001',
    N'Lê Thanh Bình',
    'M',
    '25-40',
    10001
  )
INSERT INTO
  KHACH_HANG
VALUES
  (
    20002,
    'KH000002',
    N'Nguyễn Cao Cường',
    'M',
    '41-59',
    10002
  )
INSERT INTO
  KHACH_HANG
VALUES
  (
    20003,
    'KH000003',
    N'Phạm Thanh Sơn',
    'M',
    '25-40',
    10003
  )
INSERT INTO
  KHACH_HANG
VALUES
  (
    20004,
    'KH000004',
    N'Lê Thành Tài',
    'M',
    '41-59',
    10004
  )
INSERT INTO
  KHACH_HANG
VALUES
  (
    20005,
    'KH000005',
    N'Lê Mỹ Dung',
    'F',
    '41-59',
    10005
  )
INSERT INTO
  KHACH_HANG
VALUES
  (
    20006,
    'KH000006',
    N'Trần Thanh Tâm',
    'F',
    '25-40',
    10006
  )
INSERT INTO
  KHACH_HANG
VALUES
  (
    20007,
    'KH000007',
    N'Lê Như Quỳnh',
    'F',
    '41-59',
    10007
  )
INSERT INTO
  KHACH_HANG
VALUES
  (
    20008,
    'KH000008',
    N'Trần Bình Minh',
    'M',
    '25-40',
    10008
  )
INSERT INTO
  KHACH_HANG
VALUES
  (
    20009,
    'KH000009',
    N'Phan Ngọc Đức',
    'M',
    '41-59',
    10009
  )
INSERT INTO
  KHACH_HANG
VALUES
  (
    20010,
    'KH000010',
    N'Nguyễn Cẩm Tú',
    'F',
    '41-59',
    10010
  )
INSERT INTO
  KHACH_HANG
VALUES
  (20011, 'KH000011', N'John F', 'M', '25-40', 10011)
INSERT INTO
  KHACH_HANG
VALUES
  (
    20012,
    'KH000012',
    N'Katerine.L',
    'F',
    '41-59',
    10012
  )
INSERT INTO
  KHACH_HANG
VALUES
  (
    20013,
    'KH000013',
    N'Richard.S',
    'M',
    '25-40',
    10013
  )
INSERT INTO
  KHACH_HANG
VALUES
  (20014, 'KH000014', N'Mick.D', 'M', '25-40', 10014)
INSERT INTO
  KHACH_HANG
VALUES
  (
    20015,
    'KH000015',
    N'Nguyễn Thanh Hằng',
    'F',
    '60+',
    10001
  )
  -----------------------------------------------------------------------------------------------
  -- Bảng THOI_GIAN(matg, ngay, thang, quy, nam)
CREATE TABLE THOI_GIAN (
  matg NUMERIC(8) PRIMARY KEY,
  ngay DATE,
  thang NUMERIC(2),
  quy NUMERIC(1),
  nam NUMERIC(4)
)
GO
INSERT INTO
  THOI_GIAN
VALUES
  (20130101, '01-JAN-2013', 1, 1, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20130201, '01-FEB-2013', 2, 1, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20130301, '01-MAR-2013', 3, 1, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20130401, '01-APR-2013', 4, 2, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20130501, '01-MAY-2013', 5, 2, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20130601, '01-JUN-2013', 6, 2, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20130701, '01-JUL-2013', 7, 3, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20130801, '01-AUG-2013', 8, 3, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20130901, '01-SEP-2013', 9, 3, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20131001, '01-OCT-2013', 10, 4, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20131101, '01-NOV-2013', 11, 4, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20131201, '01-DEC-2013', 12, 4, 2013)
INSERT INTO
  THOI_GIAN
VALUES
  (20140101, '01-JAN-2014', 1, 1, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20140201, '01-FEB-2014', 2, 1, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20140301, '01-MAR-2014', 3, 1, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20140401, '01-APR-2014', 4, 2, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20140501, '01-MAY-2014', 5, 2, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20140601, '01-JUN-2014', 6, 2, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20140701, '01-JUL-2014', 7, 3, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20140801, '01-AUG-2014', 8, 3, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20140901, '01-SEP-2014', 9, 3, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20141001, '01-OCT-2014', 10, 4, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20141101, '01-NOV-2014', 11, 4, 2014)
INSERT INTO
  THOI_GIAN
VALUES
  (20141201, '01-DEC-2014', 12, 4, 2014)
  -----------------------------------------------------------------------------------------------
  -- Tạo bảng dữ liệu phân tích
  -----------------------------------------------------------------------------------------------
  -- Bảng HOA_DON(sohd, mach, makh, ngayhd, ngaygh, cthd, mahh, soluong, dongia, thanhtien)
CREATE TABLE HOA_DON (
  sohd CHAR(8),
  mach VARCHAR(13),
  makh VARCHAR(13),
  ngayhd NUMERIC(8),
  ngaygh NUMERIC(8),
  cthd NUMERIC(2),
  mahh VARCHAR(13),
  soluong NUMERIC(4),
  dongia NUMERIC(8),
  thanhtien AS soluong * dongia,
  PRIMARY KEY (sohd, cthd),
  FOREIGN KEY (mach) REFERENCES CUA_HANG (mach),
  FOREIGN KEY (makh) REFERENCES KHACH_HANG (makh),
  FOREIGN KEY (ngayhd) REFERENCES THOI_GIAN (matg),
  FOREIGN KEY (ngaygh) REFERENCES THOI_GIAN (matg),
  FOREIGN KEY (mahh) REFERENCES HANG_HOA (mahh)
)
GO
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000001',
    'CH000002',
    'KH000001',
    20130101,
    20130101,
    1,
    'HH000001',
    15,
    8500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000001',
    'CH000002',
    'KH000001',
    20130101,
    20130101,
    2,
    'HH000002',
    4,
    5000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000002',
    'CH000001',
    'KH000001',
    20130101,
    20130101,
    1,
    'HH000001',
    3,
    8500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000002',
    'CH000001',
    'KH000001',
    20130101,
    20130101,
    2,
    'HH000003',
    15,
    34500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000003',
    'CH000003',
    'KH000005',
    20130201,
    20130201,
    1,
    'HH000006',
    15,
    18500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000004',
    'CH000003',
    'KH000002',
    20130301,
    20130301,
    1,
    'HH000007',
    12,
    12500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000005',
    'CH000011',
    'KH000011',
    20130301,
    20130301,
    1,
    'HH000009',
    20,
    23000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000006',
    'CH000002',
    'KH000001',
    20130301,
    20130301,
    1,
    'HH000001',
    12,
    8500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000007',
    'CH000001',
    'KH000001',
    20130401,
    20130401,
    1,
    'HH000015',
    5,
    14500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000008',
    'CH000014',
    'KH000014',
    20130401,
    20130401,
    1,
    'HH000003',
    15,
    34500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000009',
    'CH000006',
    'KH000005',
    20130501,
    20130501,
    1,
    'HH000004',
    2,
    19700
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000010',
    'CH000004',
    'KH000003',
    20130501,
    20130501,
    1,
    'HH000002',
    8,
    10000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000011',
    'CH000005',
    'KH000004',
    20130601,
    20130601,
    1,
    'HH000008',
    3,
    17000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000012',
    'CH000012',
    'KH000012',
    20130601,
    20130601,
    1,
    'HH000014',
    15,
    6500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000013',
    'CH000004',
    'KH000003',
    20130701,
    20130701,
    1,
    'HH000012',
    11,
    9000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000014',
    'CH000009',
    'KH000010',
    20130701,
    20130701,
    1,
    'HH000009',
    5,
    23000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000015',
    'CH000014',
    'KH000014',
    20130801,
    20130801,
    1,
    'HH000013',
    5,
    25000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000016',
    'CH000002',
    'KH000015',
    20130801,
    20130801,
    1,
    'HH000011',
    9,
    15000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000017',
    'CH000013',
    'KH000013',
    20130901,
    20130901,
    1,
    'HH000010',
    5,
    21000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000018',
    'CH000005',
    'KH000004',
    20131001,
    20131001,
    1,
    'HH000009',
    2,
    23000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000019',
    'CH000007',
    'KH000006',
    20131101,
    20131101,
    1,
    'HH000005',
    3,
    16700
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000020',
    'CH000008',
    'KH000007',
    20131101,
    20131101,
    1,
    'HH000013',
    2,
    25000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000021',
    'CH000009',
    'KH000008',
    20131201,
    20131201,
    1,
    'HH000015',
    1,
    14500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000022',
    'CH000010',
    'KH000009',
    20131201,
    20131201,
    1,
    'HH000004',
    7,
    19700
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000023',
    'CH000002',
    'KH000015',
    20131201,
    20131201,
    1,
    'HH000001',
    5,
    8500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000024',
    'CH000008',
    'KH000006',
    20131201,
    20131201,
    1,
    'HH000002',
    68,
    9000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000025',
    'CH000013',
    'KH000013',
    20131201,
    20131201,
    1,
    'HH000003',
    50,
    34500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000025',
    'CH000013',
    'KH000013',
    20131201,
    20131201,
    2,
    'HH000002',
    100,
    7840
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000026',
    'CH000002',
    'KH000001',
    20140101,
    20140101,
    1,
    'HH000001',
    15,
    8500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000027',
    'CH000003',
    'KH000005',
    20140201,
    20140201,
    1,
    'HH000006',
    15,
    18500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000028',
    'CH000003',
    'KH000002',
    20140301,
    20140301,
    1,
    'HH000007',
    12,
    12500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000029',
    'CH000011',
    'KH000011',
    20140301,
    20140301,
    1,
    'HH000009',
    20,
    23000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000030',
    'CH000002',
    'KH000001',
    20140301,
    20140301,
    1,
    'HH000001',
    12,
    8500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000031',
    'CH000003',
    'KH000002',
    20140301,
    20140301,
    1,
    'HH000015',
    5,
    14500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000032',
    'CH000011',
    'KH000014',
    20140301,
    20140301,
    1,
    'HH000003',
    1,
    34500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000033',
    'CH000001',
    'KH000001',
    20140401,
    20140401,
    1,
    'HH000015',
    5,
    14500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000034',
    'CH000014',
    'KH000014',
    20140401,
    20140401,
    1,
    'HH000003',
    15,
    34500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000035',
    'CH000006',
    'KH000005',
    20140501,
    20140501,
    1,
    'HH000004',
    2,
    19700
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000036',
    'CH000004',
    'KH000003',
    20140501,
    20140501,
    1,
    'HH000002',
    8,
    10000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000037',
    'CH000005',
    'KH000004',
    20140501,
    20140501,
    1,
    'HH000008',
    3,
    17000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000038',
    'CH000012',
    'KH000012',
    20140501,
    20140501,
    1,
    'HH000014',
    15,
    6500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000039',
    'CH000007',
    'KH000006',
    20140501,
    20140501,
    1,
    'HH000002',
    18,
    9000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000040',
    'CH000005',
    'KH000005',
    20140501,
    20140501,
    1,
    'HH000008',
    250,
    17000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000041',
    'CH000004',
    'KH000003',
    20140601,
    20140601,
    1,
    'HH000012',
    11,
    9000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000042',
    'CH000009',
    'KH000010',
    20140601,
    20140601,
    1,
    'HH000009',
    5,
    23000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000043',
    'CH000006',
    'KH000005',
    20140601,
    20140601,
    1,
    'HH000002',
    12,
    9000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000044',
    'CH000014',
    'KH000014',
    20140701,
    20140701,
    1,
    'HH000013',
    5,
    25000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000045',
    'CH000002',
    'KH000015',
    20140701,
    20140701,
    1,
    'HH000011',
    9,
    15000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000046',
    'CH000014',
    'KH000012',
    20140701,
    20140701,
    1,
    'HH000013',
    7,
    25000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000047',
    'CH000013',
    'KH000013',
    20140801,
    20140801,
    1,
    'HH000010',
    5,
    21000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000048',
    'CH000005',
    'KH000004',
    20140901,
    20140901,
    1,
    'HH000009',
    2,
    23000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000049',
    'CH000007',
    'KH000006',
    20141001,
    20141001,
    1,
    'HH000005',
    3,
    16700
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000050',
    'CH000008',
    'KH000007',
    20141101,
    20141101,
    1,
    'HH000013',
    2,
    25000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000051',
    'CH000009',
    'KH000008',
    20141201,
    20141201,
    1,
    'HH000015',
    1,
    14500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000052',
    'CH000010',
    'KH000009',
    20141201,
    20141201,
    1,
    'HH000004',
    7,
    19700
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000053',
    'CH000002',
    'KH000015',
    20141201,
    20141201,
    1,
    'HH000001',
    5,
    8500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000054',
    'CH000008',
    'KH000006',
    20141201,
    20141201,
    1,
    'HH000002',
    68,
    9000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000055',
    'CH000013',
    'KH000013',
    20141201,
    20141201,
    1,
    'HH000003',
    50,
    34500
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000056',
    'CH000015',
    'KH000013',
    20141101,
    20141101,
    1,
    'HH000002',
    20,
    9000
  )
INSERT INTO
  HOA_DON
VALUES
  (
    'HD000057',
    'CH000016',
    'KH000004',
    20141101,
    20141101,
    1,
    'HH000007',
    10,
    12000
  )