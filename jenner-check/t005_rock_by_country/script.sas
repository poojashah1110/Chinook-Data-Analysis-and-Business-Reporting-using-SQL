 /* 2. */
/* Country-wise contribution to sales of Rock  */

PROC SQL;

SELECT c.country AS Countries_Purchasing_Rock,
	   sum(ii.quantity * ii.unitprice) FORMAT=DOLLAR13.2 AS Sale,
	   sum(ii.quantity * ii.unitprice)/(SELECT sum(ii.quantity * ii.unitprice)
				FROM chinook.genres AS g,
					 chinook.tracks AS t,
					 chinook.invoice_items AS ii
				WHERE g.genreid = t.genreid AND
					  t.trackid = ii.trackid AND 
					  g.name CONTAINS 'Rock') FORMAT=Percent8.2 AS Percent
FROM chinook.genres AS g,
	 chinook.tracks AS t,
	 chinook.invoice_items AS ii,
	 chinook.invoices AS i,
	 chinook.customers AS c
WHERE g.genreid = t.genreid AND
	  t.trackid = ii.trackid AND
	  ii.invoiceid = i.invoiceid AND
	  i.customerid = c.customerid AND
	  g.name CONTAINS 'Rock'				
GROUP BY 1
ORDER BY 2 DESC;

QUIT;
