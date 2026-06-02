--temporäre Tabelle

/*
lokale temp Tabelle :  #tabname
existiert solange, bis wir sie löschen
oder die Session , die sie erstellt hat, geschlossen wird.

Existiert nur in der Session, die sie erstellt hat, 
und ist für andere Sessions nicht sichtbar.

select * into #t1 from sysmessages


globale temp. Tabelle: ##tabname
select * into ##t1 from sysmessages

existiert auch in anderen Sessions
Sie wird wie lokale Temp. Tabelle gelöscht, wenn die Session, die sie erstellt hat, geschlossen wird
aber es wird keine laufende Abfrage unterbrochen


*/
select * into #t1 from sysmessages

select * into ##t1 from sysmessages

select * from #t1

select * from ##t1


create or alter  proc gpdemo3 @Land varchar(50)
as
select * into ##result from customers where country = @land


exec gpdemo3 'UK'

select * from ##result


select top 1 customerid, freight into #tx from orders
order by freight desc

select top 1 customerid, freight into #ty from orders
order by freight asc


select * from #tx
UNION ALL
select * from #ty

select 100
UNION ALL
select 200
UNION ALL
select 300
UNION ALL
select 300

select * from 
(select top 1 customerid, freight  from orders
order by freight desc) t1
union all
select * from 
(select top 1 customerid, freight  from orders
order by freight asc) t2