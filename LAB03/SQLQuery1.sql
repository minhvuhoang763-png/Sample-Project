-- Tạo bảng mới nếu như chưa có 
select * into minh from giaodich;
-- Thêm dữ liệu (merge) dữ liệu vào một bảng có sẵn
insert into minh select * from giaodich;
select * from minh;

-- Tạo bảng mới ở server khác
create database x
select *
into x.dbo.minhhoang
from SAMPLE.dbo.minh
select * from dbo.minhhoang;