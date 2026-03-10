USE SAMPLE;
GO

-- Script Clone SAMPLE database to Staging database

-- Bước 1: Khai báo biến
DECLARE @backupPath nvarchar(400);
DECLARE @sourceDb nvarchar(200);
DECLARE @sourceDb_log nvarchar(200);
DECLARE @destDb nvarchar(200);
DECLARE @destMdf nvarchar(100);
DECLARE @destLdf nvarchar(100);
DECLARE @sqlServerDbFolder nvarchar(100);

-- Bước 2: Gán giá trị biến (CHỈNH ĐƯỜNG DẪN PHÙ HỢP VỚI MÁY BẠN)
SET @sourceDb = 'SAMPLE'
SET @sourceDb_log = @sourceDb + '_log'
SET @backupPath = 'E:\' + @sourceDb + '.bak'
SET @sqlServerDbFolder = 'C:\'
SET @destDb = 'Staging'
SET @destMdf = @sqlServerDbFolder + @destDb + '.mdf'
SET @destLdf = @sqlServerDbFolder + @destDb + '_log' + '.ldf'

-- Bước 3: Backup database SAMPLE
BACKUP DATABASE @sourceDb 
TO DISK = @backupPath
WITH INIT;

-- Bước 4: Restore thành database mới: STAGING
RESTORE DATABASE @destDb 
FROM DISK = @backupPath
WITH REPLACE,
     MOVE @sourceDb TO @destMdf,
     MOVE @sourceDb_log TO @destLdf;



