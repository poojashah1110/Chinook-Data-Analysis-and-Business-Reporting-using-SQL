/* 7. */
/* Sales per country */

PROC SQL;
	SELECT DISTINCT c.country AS Country, 
		   sum(i.total) FORMAT=DOLLAR13.2 AS Sales, 
	       sum(i.total)/(SELECT sum(total) FROM chinook.invoices) FORMAT=Percent8.2 AS Percentage
	FROM chinook.customers as c,
		 chinook.invoices as i
	WHERE c.customerid = i.customerid
	GROUP BY 1
	ORDER BY 2 DESC;
QUIT;
