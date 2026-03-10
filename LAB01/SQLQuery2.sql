select SAN, count(*)
from dbo.GIAODICH
group by SAN;

select *
from dbo.GIAODICH
where SAN like 'HNX';


select *
into bHNX
from dbo.GIAODICH
where SAN like 'HNX';

select *
into bHOSE
from dbo.GIAODICH
where SAN like 'HOSE';

select *
into bUPCOM
from dbo.GIAODICH
where SAN like 'UPCOM';

select *
into bOTC
from dbo.GIAODICH
where SAN like 'OTC';

select distinct * 
into BGIAODICH
from dbo.GIAODICH;

select * from BGIAODICH;