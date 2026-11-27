-----------------------------------------------------------------------------------------
-- Cập nhật: 05/09/2020
-----------------------------------------------------------------------------------------

USE KDHH_KDL

-----------------------------------------------------------------------------------------
-- 6.1.1. Số lượng bán của các loại hàng hóa theo từng cửa hàng
-----------------------------------------------------------------------------------------
SELECT tench 'Cửa hàng', tennh AS 'Nhóm hàng', SUM(thanhtien) [Doanh số]
FROM HOA_DON HD JOIN CUA_HANG CH ON HD.mach = CH.mach
		JOIN HANG_HOA HH ON HD.mahh = HH.mahh
		JOIN NHOM_HANG NH ON HH.manh = NH.manh
GROUP BY ROLLUP (tench, NH.tennh)

-----------------------------------------------------------------------------------------
-- 6.1.2. Thay dòng chữ NULL bằng dòng chữ “Tất cả …”
-----------------------------------------------------------------------------------------
SELECT  CASE GROUPING(tench)
		WHEN 0 THEN tench
		WHEN 1 THEN N'Tất cả khách hàng'
	END [Tên cửa hàng], 
	CASE GROUPING(tennh)
		WHEN 0 THEN tennh
		WHEN 1 THEN N'Tất cả loại hàng hóa'
	END [Nhóm hàng], 
	SUM(thanhtien) [Doanh số]
FROM HOA_DON HD JOIN CUA_HANG CH ON HD.mach = CH.mach
		JOIN HANG_HOA HH ON HD.mahh = HH.mahh
		JOIN NHOM_HANG NH ON HH.manh = NH.manh
GROUP BY ROLLUP (tench, NH.tennh)

-----------------------------------------------------------------------------------------
-- 6.1.3. Doanh số theo từng mặt hàng
-----------------------------------------------------------------------------------------
-- Thứ tự các dimensions GIẢM DẦN: liệt kê từ level cao nhất đến thấp nhất 
SELECT tennh, tenhh, SUM(thanhtien) [Doanh số]
FROM HOA_DON HD JOIN HANG_HOA HH ON HD.mahh = HH.mahh
		JOIN NHOM_HANG NH ON HH.manh = NH.manh
GROUP BY ROLLUP (tennh, tenhh)

-----------------------------------------------------------------------------------------
6.2. Sử dụng GROUP BY CUBE (…) hay GROUP BY … WITH CUBE
Lưu ý: Hạn chế của GROUP BY ROLLUP là chỉ thống kê theo thuộc tính đầu tiên trong GROUP BY
-----------------------------------------------------------------------------------------
6.2.1. Doanh số bán hàng theo từng cửa hàng và từng loại hàng hóa
-----------------------------------------------------------------------------------------
-- DESC: Dòng tổng cộng (NULL) xuất hiện sau cùng
SELECT tench 'Cửa hàng', tennh 'Nhóm hàng', SUM(thanhtien) 'Doanh số'
FROM HOA_DON HD JOIN CUA_HANG CH ON HD.mach = CH.mach
		JOIN HANG_HOA HH ON HD.mahh = HH.mahh
		JOIN NHOM_HANG NH ON HH.manh = NH.manh
GROUP BY CUBE (tench, tennh) 
ORDER BY tench DESC, tennh DESC

-----------------------------------------------------------------------------------------
6.2.2. Doanh số bán hàng của từng loại hàng hóa trong từng năm
-----------------------------------------------------------------------------------------
SELECT  CASE GROUPING(tennh)
		WHEN 0 THEN tennh
		WHEN 1 THEN N'Tất cả loại hàng hóa'
	END [Nhóm hàng], 
	CASE GROUPING(nam)
		WHEN 0 THEN CAST (nam AS VARCHAR(4))
		WHEN 1 THEN N'Tất cả các năm'
	END [Năm], 
	SUM(thanhtien) 'Doanh số'
FROM HOA_DON HD JOIN HANG_HOA HH ON HD.mahh = HH.mahh
		JOIN NHOM_HANG NH ON HH.manh = NH.manh
		JOIN THOI_GIAN T ON HD.ngayhd = T.matg
GROUP BY CUBE (tennh, nam)
ORDER BY tennh DESC, nam DESC

-----------------------------------------------------------------------------------------
6.3. Sử dụng Pivot Table
-----------------------------------------------------------------------------------------
6.3.1. Các dimensions: 
-----------------------------------------------------------------------------------------
WITH My_Report AS (SELECT tennh 'Nhóm hàng', nam, thanhtien
		   FROM HOA_DON HD JOIN THOI_GIAN T ON HD.ngayhd = T.matg
				   JOIN HANG_HOA HH ON HD.mahh = HH.mahh
				   JOIN NHOM_HANG NH ON HH.manh = NH.manh
)
SELECT *
FROM My_Report
PIVOT (SUM(thanhtien) FOR nam IN ([2013], [2014])) AS Pivot1

-----------------------------------------------------------------------------------------
6.3.2. Các dimensions: 
-----------------------------------------------------------------------------------------
WITH My_Report AS(SELECT nam 'Năm', tennh, thanhtien
		  FROM HOA_DON HD JOIN THOI_GIAN T ON HD.ngayhd = T.matg
		  JOIN HANG_HOA HH ON HD.mahh = HH.mahh
		  JOIN NHOM_HANG NH ON HH.manh = NH.manh
)
SELECT *
FROM My_Report
PIVOT (SUM(thanhtien) FOR tennh IN ([Bánh kẹo], [Dầu ăn], [Nước giải khát])) Pivot2
