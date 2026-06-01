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




