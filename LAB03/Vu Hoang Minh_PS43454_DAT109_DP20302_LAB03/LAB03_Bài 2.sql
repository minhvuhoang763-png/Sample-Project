USE StagingStaging;
GO

-- Chuyển đổi dữ liệu
-- 1. Convert [NGAYGIAODICH] từ varchar sang date
-- 2. Định dạng lại cột [NGAYGIAODICH]
-- 3. Thêm Giá trần = Giá tham chiếu x (100% + Biên độ dao động)
-- 4. Thêm Giá sàn = Giá tham chiếu x (100% - Biên độ dao động)
-- 4. Tỷ lệ tăng giảm trong ngày: TILETRONGNGAY = ([GIADONGCUA]-[GIAMOUCAU])*100/[GIAMOUCAU]
-- 5. Insert tất cả các dòng vào table GIAODICH_FINAL

SELECT
    [ID],
    [MaCK],
    
    -- (1) Chuyển đổi NGAYGIAODICH sang định dạng ngày (MM/DD/YYYY)
    FORMAT(CONVERT(datetime, [NGAYGIAODICH]), 'd', 'us') AS [NGAYGIAODICH],
    
    [GIAMOCUA],
    [GIACAONHAT],
    [GIATHAPNHAT],
    [GIADONGCUA],
    [KHOILUONGGIAODICH],
    
    -- (2) Tính GIATRAN = GIAMOUCAU * (1 + BIENDODODAODONG)
    FORMAT([GIAMOCUA]*(1+[BIENDODAODONG]), 'F', 'en-us') AS GIATRAN,
    
    -- (3) Tính GIASAN = GIAMOUCAU * (1 - BIENDODODAODONG)
    FORMAT([GIAMOCUA]*(1-[BIENDODAODONG]), 'F', 'en-us') AS GIASAN,
    
    -- (4) Tính TILETRONGNGAY = ([GIADONGCUA]-[GIAMOUCAU])*100/[GIAMOUCAU]
    FORMAT(([GIADONGCUA]-[GIAMOCUA])*100/[GIAMOCUA], 'F', 'en-us') AS TILETRONGNGAY,

    [TENNHOMNGANH],
    [MANHOMNGANH],
    [THONGTINCONGTY],
    [SAN],
    [CONGTY],
    [TENSAN_VIET],
    [TENSAN_ANH],
    [DuplicateRow],
    [BIENDODAODONG]

-- (5) Đưa kết quả vào bảng GIAODICH_FINAL
INTO [StagingStaging].[dbo].[GIAODICH_FINAL]
FROM [StagingStaging].[dbo].[GIAODICH_CLEAN_3];

select * from [DBO].GIAODICH_FINAL;
