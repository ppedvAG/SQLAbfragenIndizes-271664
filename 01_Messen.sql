/*
im Abfragefenster steht 00:00:00 Dauer
kann auch sein: 0 und 499ms





*/


set statistics time, io on

--aktiviert die Messung für diese Session
--bis Session geschlossen wird oder bis es mit off deaktiviert wird#

--IO : Anzahl der Seiten, die gelesen oder geschrieben wurden
--TIME: Dauer der Ausführung und Dauer des CPU Aufwands in ms

--Ausführungsplan:
--geschätzter Ausführungsplan: wird vor der Ausführung erstellt, basiert auf Statistiken, kann von tatsächlichem Plan abweichen
--tatsächlicher Ausführungsplan: wird nach der Ausführung erstellt, zeigt tatsächliche Schritte, kann von geschätztem Plan abweichen
--Live Plan: zeigt während der Ausführung die Schritte, ermöglicht Überwachung in Echtzeit, kann von geschätztem und tatsächlichem Plan abweichen


--Messen: auf Dauer--> QueryStore (gibts seit SQL 2016, aber erst seit SQL 2022 per default aktiv)

use northwind;
GO
select top 1000000 * from customers, orders, products

--im Plan : SCAN... alles lesen
--          SEEK: gezielt suchen, schneller, aber nur wenn Index vorhanden ist
--			Kosten: SQL Dollar		je höher die Kosten desto eher werden mehr Kerne eingestetzt

set statistics time, io off










