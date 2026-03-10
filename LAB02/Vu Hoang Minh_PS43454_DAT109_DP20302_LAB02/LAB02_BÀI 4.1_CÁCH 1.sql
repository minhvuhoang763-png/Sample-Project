USE StagingStaging;
GO

-- Làm sạch dữ liệu
-- 1. Xóa các giao dịch có ngày không hợp lý
-- 2. Xóa các giao dịch có khối lượng không đúng
-- 3. Insert dữ liệu vào table mới GIAODICH_CLEAN_1

SELECT 
    ROW_NUMBER() OVER (ORDER BY MACK ASC) AS ID, 
    *
INTO [StagingStaging].[dbo].[GIAODICH_CLEAN_1]
FROM [StagingStaging].[dbo].[GIAODICH]
WHERE 
    [KHOILUONGGIAODICH] > 0 
    AND ISDATE([NGAYGIAODICH]) > 0;

select * from [dbo].[GIAODICH_CLEAN_1];