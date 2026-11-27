-----------------------------------------------------------------------------------------
-- Cập nhật: 05/11/2023
-----------------------------------------------------------------------------------------

USE KDHH_KDL

-----------------------------------------------------------------------------------------
-- Sử dụng ROLLUP với 2 dim
-----------------------------------------------------------------------------------------
SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY ROLLUP (mach, mahh)

SELECT	mahh, mach, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY ROLLUP (mahh, mach)

-----------------------------------------------------------------------------------------
-- Thay dòng chữ NULL bằng “Tất cả …”
-----------------------------------------------------------------------------------------
SELECT	CASE GROUPING(mach)
             WHEN 0 THEN mach
             WHEN 1 THEN N'Tất cả cửa hàng'
        END [Cửa hàng],
        CASE GROUPING(mahh)
             WHEN 0 THEN mach
             WHEN 1 THEN N'Tất cả hàng hóa'
	END [Hàng hóa],
        STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY ROLLUP (mach, mahh)


-----------------------------------------------------------------------------------------
-- Sử dụng ROLLUP với 3 dim
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY ROLLUP (LEFT(STR(ngayhd, 8), 6), mach, mahh)


-----------------------------------------------------------------------------------------
-- PARTIAL ROLLUP
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY LEFT(STR(ngayhd, 8), 6), ROLLUP (mach, mahh)

SELECT	mach, mahh, LEFT(STR(ngayhd, 8), 6), STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY ROLLUP (mach, mahh), LEFT(STR(ngayhd, 8), 6)

SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY LEFT(STR(ngayhd, 8), 6), mach, ROLLUP (mahh)

SELECT	LEFT(STR(ngayhd, 8), 6), mahh, mach, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY LEFT(STR(ngayhd, 8), 6), ROLLUP (mahh), mach


-----------------------------------------------------------------------------------------
-- Phối hợp nhiều ROLLUP
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY ROLLUP (LEFT(STR(ngayhd, 8), 6)), ROLLUP (mach, mahh)


-----------------------------------------------------------------------------------------
-- Sử dụng từ khóa WITH ROLLUP
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY ROLLUP (LEFT(STR(ngayhd, 8), 6), mach, mahh)

SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY LEFT(STR(ngayhd, 8), 6), mach, mahh WITH ROLLUP 


-----------------------------------------------------------------------------------------
-- Phối hợp ROLLUP với phép KẾT
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, manh, STR(SUM(thanhtien), 9)
FROM	HOA_DON HD JOIN HANG_HOA HH ON HD.mahh = HH.mahh
GROUP BY ROLLUP (LEFT(STR(ngayhd, 8), 6), mach, manh)


-----------------------------------------------------------------------------------------
-- Phối hợp ROLLUP với WHERE và HAVING
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, manh, STR(SUM(thanhtien), 9)
FROM	HOA_DON HD JOIN HANG_HOA HH ON HD.mahh = HH.mahh
WHERE	(manh = 'NGK')
GROUP BY ROLLUP (LEFT(STR(ngayhd, 8), 6), mach, manh)
HAVING	(SUM(thanhtien) > 100000)


-----------------------------------------------------------------------------------------
-- Sử dụng CUBE
-----------------------------------------------------------------------------------------
SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY CUBE (mach, mahh)

-- So sánh với ROLLUP
SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY ROLLUP (mach, mahh)
-- Thống kê theo thuộc tính thứ 2 trở đi ?


-----------------------------------------------------------------------------------------
-- Thứ tự các dim trong SELECT và GROUP BY CUBE 
-----------------------------------------------------------------------------------------
SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY CUBE (mach, mahh)

SELECT	mahh, mach, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY CUBE (mach, mahh)


-----------------------------------------------------------------------------------------
-- Sử dụng CUBE với 3 dim
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY CUBE (LEFT(STR(ngayhd, 8), 6), mach, mahh)


-----------------------------------------------------------------------------------------
-- Sử dụng CUBE với 1 dim
-----------------------------------------------------------------------------------------
SELECT	mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY CUBE (mahh)

-----------------------------------------------------------------------------------------
-- Sử dụng PARTIAL CUBE
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY LEFT(STR(ngayhd, 8), 6), CUBE (mach, mahh)

SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY LEFT(STR(ngayhd, 8), 6), mach, CUBE (mahh)


-----------------------------------------------------------------------------------------
-- Phối hợp nhiều CUBES
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), makh, mahh, mach, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY CUBE (LEFT(STR(ngayhd, 8), 6), makh), CUBE (mahh, mach)


-----------------------------------------------------------------------------------------
-- Phối hợp CUBE và ROLLUP
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), makh, mahh, mach, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY CUBE (LEFT(STR(ngayhd, 8), 6), makh), ROLLUP (mahh, mach)


-----------------------------------------------------------------------------------------
-- Phối hợp với phép KẾT
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, manh, STR(SUM(thanhtien), 9)
FROM	HOA_DON HD JOIN HANG_HOA HH ON HD.mahh = HH.mahh
GROUP BY CUBE (LEFT(STR(ngayhd, 8), 6), mach, manh)


-----------------------------------------------------------------------------------------
-- Phối hợp với WHERE và HAVING
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, manh, STR(SUM(thanhtien), 9)
FROM	HOA_DON HD JOIN HANG_HOA HH ON HD.mahh = HH.mahh
WHERE	(manh = 'NGK')
GROUP BY CUBE (LEFT(STR(ngayhd, 8), 6), mach, manh)
HAVING	(SUM(thanhtien) > 100000)


-----------------------------------------------------------------------------------------
-- Sử dụng Pivot Table
-----------------------------------------------------------------------------------------
WITH Tab AS (SELECT manh, nam, thanhtien
	         FROM HOA_DON HD, THOI_GIAN TG, HANG_HOA HH 
	         WHERE HD.ngayhd = TG.matg AND HD.mahh = HH.mahh) 
SELECT	*
FROM	Tab
PIVOT (SUM(thanhtien) FOR manh IN ([BANHK], [DAUAN], [NGK])) Pivot_1


WITH Tab AS (SELECT manh, nam, thanhtien
	         FROM HOA_DON HD, THOI_GIAN TG, HANG_HOA HH 
	         WHERE HD.ngayhd = TG.matg AND HD.mahh = HH.mahh) 
SELECT	*
FROM	Tab
PIVOT (SUM(thanhtien) FOR nam IN ([2013], [2014])) Pivot_2


-----------------------------------------------------------------------------------------
-- Sử dụng GROUPING SETS
-----------------------------------------------------------------------------------------
SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY GROUPING SETS((mach, mahh), mach, ())

-- So sánh với ROLLUP
SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY ROLLUP (mach, mahh)


-----------------------------------------------------------------------------------------
-- Thứ tự liệt kê các tham số
-----------------------------------------------------------------------------------------
SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY GROUPING SETS((mach, mahh), mach, ())

SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY GROUPING SETS(mach, (mach, mahh), ())

SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY GROUPING SETS(mach, (), (mach, mahh))


-----------------------------------------------------------------------------------------
-- So sánh ROLLUP và GROUPING SETS
-----------------------------------------------------------------------------------------
SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY ROLLUP (mach, mahh)

SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY GROUPING SETS((mach, mahh), mach)

SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY GROUPING SETS((mach, mahh), ())


-----------------------------------------------------------------------------------------
-- So sánh ROLLUP và GROUPING SETS
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY ROLLUP (LEFT(STR(ngayhd, 8), 6), mach, mahh)

SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY GROUPING SETS(LEFT(STR(ngayhd, 8), 6), mach, mahh, ())


-----------------------------------------------------------------------------------------
-- So sánh CUBE và GROUPING SETS
-----------------------------------------------------------------------------------------
SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY CUBE (mach, mahh)

SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY GROUPING SETS((mach, mahh), mahh, mach, ())


-----------------------------------------------------------------------------------------
-- So sánh CUBE và GROUPING SETS
-----------------------------------------------------------------------------------------
SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY CUBE (mach, mahh)

SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY GROUPING SETS((mach, mahh), mach, mahh)

SELECT	mach, mahh, STR(SUM(thanhtien), 9) [Số tiền]
FROM	HOA_DON
GROUP BY GROUPING SETS(mach, mahh, ())


-----------------------------------------------------------------------------------------
-- So sánh CUBE và GROUPING SETS 
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY CUBE (LEFT(STR(ngayhd, 8), 6), mach, mahh)

SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY GROUPING SETS(LEFT(STR(ngayhd, 8), 6), mach, mahh, ())


-----------------------------------------------------------------------------------------
-- Phối hợp nhiều GROUPING SETS 
-----------------------------------------------------------------------------------------
SELECT	LEFT(STR(ngayhd, 8), 6), mach, mahh, makh, STR(SUM(thanhtien), 9)
FROM	HOA_DON
GROUP BY GROUPING SETS(mach, mahh),
	    GROUPING SETS(LEFT(STR(ngayhd, 8), 6), makh)


-----------------------------------------------------------------------------------------
-- Xếp hạng theo measure
-----------------------------------------------------------------------------------------
SELECT	mach, dso, RANK() OVER (ORDER BY dso DESC) [Hạng]
FROM	(SELECT mach, SUM(thanhtien) dso
	 FROM	HOA_DON 
	 GROUP BY mach) DS


-----------------------------------------------------------------------------------------
-- Xếp hạng liên tục khi có đồng hạng
-----------------------------------------------------------------------------------------
SELECT	mach, dso, DENSE_RANK() OVER (ORDER BY dso DESC) [Hạng]
FROM	(SELECT mach, SUM(thanhtien) dso
	 FROM	HOA_DON 
	 GROUP BY mach) DS


-----------------------------------------------------------------------------------------
-- Xếp hạng trong từng partition
-----------------------------------------------------------------------------------------
SELECT	tentpho, DS.mach, dso, 
	RANK() OVER (PARTITION BY tentpho ORDER BY dso DESC)
FROM	(SELECT mach, SUM(thanhtien) dso
	 FROM	HOA_DON 
	 GROUP BY mach) DS, CUA_HANG CH, KHU_VUC KV
WHERE	(DS.mach = CH.mach) AND (CH.makv = KV.makv)


-----------------------------------------------------------------------------------------
-- Lũy kế các dòng phía trên
-----------------------------------------------------------------------------------------
SELECT  LEFT(STR(ngayhd, 8), 6) thang, 
		SUM(thanhtien) dso_thang, 
		SUM(SUM(thanhtien)) 
		          OVER (ORDER BY LEFT(STR(ngayhd, 8), 6)
			       ROWS UNBOUNDED PRECEDING) dso_luyke
FROM      HOA_DON
WHERE 	(mach = 'CH000002')
GROUP BY LEFT(STR(ngayhd, 8), 6)
ORDER BY  thang

