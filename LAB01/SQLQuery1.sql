select distinct * from  dbo.GIAODICH;

select * from  dbo.GIAODICH;

select SAN, count(*)
from dbo.GIAODICH
group by SAN;

select distinct SAN, count(*)
from dbo.GIAODICH;

select SAN, count(*) over(partition by SAN)
from dbo.GIAODICH
group by SAN;

select SAN, ROW_NUMBER() over(partition by SAN order by SAN )
from dbo.GIAODICH;



select 
from
where
group by
having
order by
