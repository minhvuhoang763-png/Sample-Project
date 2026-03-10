USE StagingStaging;
GO

-- Làm sạch dữ liệu (tiếp theo)
-- 1. Loại bỏ các dòng dữ liệu bị trùng (duplicate data)
-- 2. Duplicate data: nếu các cột sau giống nhau thì coi là trùng:
--    [MACK], [NGAYGIAODICH], [GIAOMO], [GIADONGCUA], 
--    [GIAOHANHTT], [GIAOTHANH], [KHOILUONGGIAODICH]
-- 3. Giữ lại dòng đầu tiên trong các dòng trùng lặp (ROW_NUMBER() = 1)
-- 4. Insert các dòng không trùng vào bảng GIAODICH_CLEAN_2

SELECT *
INTO [StagingStaging].[dbo].[GIAODICH_CLEAN_3]
FROM (
    SELECT *, 
        DuplicateRow = ROW_NUMBER() OVER (
            PARTITION BY 
                [MACK], 
                [NGAYGIAODICH], 
                [GIAMOCUA], 
                [GIADONGCUA], 
                [GIACAONHAT], 
                [GIATHAPNHAT], 
                [KHOILUONGGIAODICH]
            ORDER BY (SELECT NULL)
        )
    FROM [StagingStaging].[dbo].[GIAODICH_CLEAN_1]
) TEMP
WHERE TEMP.DuplicateRow = 1;
select * frOm DBO.GIAODICH_CLEAN_3;