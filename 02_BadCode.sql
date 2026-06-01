/*

Abfragen:

1) ad hoc Abfragen: select Sp,spneu from tabe where sp ...
2) Sichten:select * from sicht 
3) Prozeduren: exec prozedur
4) Funktionen: select *  from dbo.funktion(sp) 


-----------------------------------------> schneller

--  4    3   1|2
--  4    1|2   3



Wo sind die Probleme

*/




use northwind

use northwind


--VIEW
--einfache Abfrage statt mehrfache Joins schreiben zu müssen . Auch Zusammenhänge sind schon defniert 
--evtl Berechnungen bereits integrieren

create or alter view vUmsatz
as
SELECT        Customers.CustomerID, Customers.CompanyName, Customers.ContactName, Customers.ContactTitle, Customers.Country, Orders.EmployeeID, Orders.OrderDate, Orders.Freight, Orders.ShipCity, Orders.ShipCountry, 
                         [Order Details].OrderID, [Order Details].ProductID, [Order Details].UnitPrice, [Order Details].Quantity, Products.ProductName, Products.UnitsInStock, Categories.CategoryName, Employees.LastName, Employees.FirstName
FROM            Customers INNER JOIN
                         Orders ON Customers.CustomerID = Orders.CustomerID          INNER JOIN
                         [Order Details] ON Orders.OrderID = [Order Details].OrderID INNER JOIN
                         Products ON [Order Details].ProductID = Products.ProductID  INNER JOIN
                         Categories ON Products.CategoryID = Categories.CategoryID   INNER JOIN
                         Employees ON Orders.EmployeeID = Employees.EmployeeID;
GO

select * from vUmsatz

--Wie hoch ist die Summe der Frachtkosten (freight) der Kunden aus UK

select sum(freight) from vUmsatz where Country = 'UK' --8490,53 --das ist falsch!!!

select sum(freight) from orders o inner join  customers c on o.CustomerID = c.CustomerID
where c.Country = 'UK' --8490,53 vs 2954,27 ??


select country, count(*) from vumsatz
group by country --aber ich habe doch nur 91 Kunden!!!!!!


select * from customers --91





--Sicht nie zweckentfremden, da sie immer alle Tabellen abfragt.


--Was macht eine Sicht noch so den ganzen Tag?


create table slf (
    id int identity,
    Stadt int,
    Land int
                )


insert into slf
select 10,100
UNION ALL
select 20, 200
UNION ALL
select 30, 300;
GO

select * from slf


create view vslf
as
select * from slf;
GO

select * from vslf

select * from slf

--identisch Pläne

alter table slf add fluss int

update slf set fluss = id *1000


select * from vslf --Fluss fehlt
--vermutlich : merkt sich die Spalten, die bneim erstellen drin waren


alter table slf drop column land

select * from vslf

--man bekommt die gelöschte Spalte Land mit Werten von Fluss

--Wie kann  man da vorbeugen

drop table slf
drop view vslf


create table slf (
    id int identity,
    Stadt int,
    Land int
                )


insert into slf
select 10,100
UNION ALL
select 20, 200
UNION ALL
select 30, 300;
GO

select * from slf


create view vslf with schemabinding --??? hä??  du musst exakt sein!!
as
select id, stadt, land from dbo.slf; --kein * erlaubt jund schema muss angegeben werden
GO







alter table slf add fluss int

update slf set fluss = id *1000

select * from vslf --kein Fluss.. wie in der Sicht angegeben

alter table slf drop column land --geht nicht mehr








--Prozeduren
exec ProcName @par, @par 
--funktioniert wie ein Windows Batchjob
---kann viele enthalten und arbeitert die Befehl der Reihe nach ab

--gilt als schneller..
--es geht hier imme rum den PLAN!!!
--der Plan der Prozedur wird fix hinterlegt (acuh nach dem Neustart verfügbar)



--BAD Procedure



use northwind


--VIEW
--einfache Abfrage statt mehrfache Joins schreiben zu müssen . Auch Zusammenhänge sind schon defniert 
--evtl Berechnungen bereits integrieren

create or alter view vUmsatz
as
SELECT        Customers.CustomerID, Customers.CompanyName, Customers.ContactName, Customers.ContactTitle, Customers.Country, Orders.EmployeeID, Orders.OrderDate, Orders.Freight, Orders.ShipCity, Orders.ShipCountry, 
                         [Order Details].OrderID, [Order Details].ProductID, [Order Details].UnitPrice, [Order Details].Quantity, Products.ProductName, Products.UnitsInStock, Categories.CategoryName, Employees.LastName, Employees.FirstName
FROM            Customers INNER JOIN
                         Orders ON Customers.CustomerID = Orders.CustomerID          INNER JOIN
                         [Order Details] ON Orders.OrderID = [Order Details].OrderID INNER JOIN
                         Products ON [Order Details].ProductID = Products.ProductID  INNER JOIN
                         Categories ON Products.CategoryID = Categories.CategoryID   INNER JOIN
                         Employees ON Orders.EmployeeID = Employees.EmployeeID;
GO

select * from vUmsatz

--Wie hoch ist die Summe der Frachtkosten (freight) der Kunden aus UK

select sum(freight) from vUmsatz where Country = 'UK' --8490,53 --das ist falsch!!!

select sum(freight) from orders o inner join  customers c on o.CustomerID = c.CustomerID
where c.Country = 'UK' --8490,53 vs 2954,27 ??


select country, count(*) from vumsatz
group by country --aber ich habe doch nur 91 Kunden!!!!!!


select * from customers --91





--Sicht nie zweckentfremden, da sie immer alle Tabellen abfragt.


--Was macht eine Sicht noch so den ganzen Tag?


create table slf (
    id int identity,
    Stadt int,
    Land int
                )


insert into slf
select 10,100
UNION ALL
select 20, 200
UNION ALL
select 30, 300;
GO

select * from slf


create view vslf
as
select * from slf;
GO

select * from vslf

select * from slf

--identisch Pläne

alter table slf add fluss int

update slf set fluss = id *1000


select * from vslf --Fluss fehlt
--vermutlich : merkt sich die Spalten, die bneim erstellen drin waren


alter table slf drop column land

select * from vslf

--man bekommt die gelöschte Spalte Land mit Werten von Fluss

--Wie kann  man da vorbeugen

drop table slf
drop view vslf


create table slf (
    id int identity,
    Stadt int,
    Land int
                )


insert into slf
select 10,100
UNION ALL
select 20, 200
UNION ALL
select 30, 300;
GO

select * from slf


create view vslf with schemabinding --??? hä??  du musst exakt sein!!
as
select id, stadt, land from dbo.slf; --kein * erlaubt jund schema muss angegeben werden
GO







alter table slf add fluss int

update slf set fluss = id *1000

select * from vslf --kein Fluss.. wie in der Sicht angegeben

alter table slf drop column land --geht nicht mehr



--Prozedur..besser imme rmit GO abschliuessen um ganz klar zu sagen: 
--der Rest gehört nicht mehr dazu

create or alter proc gpdemo1
as
select   getdate();
GO



select * into KundenUmsatz from vUmsatz

insert into KundenUmsatz
select * from KundenUmsatz
GO 9 --ergibt ca 1,1 MIO Datensätze

ALter Table Kundenumsatz add id int identity

select top 3 * from kundenumsatz




set statistics io, time on


select * from kundenumsatz where id = 10

--56325 * 8kb in RAM = gesamte Tabelle 
--CPU-Zeit = 265 ms, verstrichene Zeit = 39 ms.
--im SSMS : 0 Sek

--TABLE SCAN... = Komplette Tabelle wird gelesen


create or alter proc gpdemo2 @par int
as
select * from kundenumsatz where id = @par;
GO


exec gpdemo2 1000000 --es wurde jetzt ein Plan erstellt, der auch nach Neustart noch gültig ist

--ab 12000 ca Table SCAN mit mehr Kernen statt 1 Kern
select * from kundenumsatz where id < 12000


create or alter proc gpdemo2 @par int
as
select * from kundenumsatz where id < @par;
GO

exec gpdemo2 1000000  


---was wäre nun besser für die Proc: Tabl Scan oder der SEEK


dbcc freeproccache


--wie kann ich Prozeduren besser machen.. wenn der Paramter stark varierit
--und wie finde ich das raus














