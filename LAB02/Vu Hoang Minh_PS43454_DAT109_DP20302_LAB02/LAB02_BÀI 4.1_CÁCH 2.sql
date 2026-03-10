USE StagingStaging;
GO
-- 1. Tạo bảng rỗng giống GIAODICH (không có dữ liệu)
SELECT *
INTO GIAODICH_CLEAN_2
FROM GIAODICH
WHERE 1 = 0;
GO
-- 2. Thêm cột STT để đánh số thứ tự
ALTER TABLE GIAODICH_CLEAN_2 ADD STT INT;
GO
-- 3. Chèn dữ liệu sạch + Đánh STT trực tiếp bằng CTE
WITH CleanData AS (
    SELECT 
        *, 
        ROW_NUMBER() OVER (ORDER BY NGAYGIAODICH asc ) AS STT
    FROM GIAODICH
    WHERE 
        ISDATE(NGAYGIAODICH) = 1
        AND KHOILUONGGIAODICH > 0
)
INSERT INTO GIAODICH_CLEAN_2
SELECT * FROM CleanData;
