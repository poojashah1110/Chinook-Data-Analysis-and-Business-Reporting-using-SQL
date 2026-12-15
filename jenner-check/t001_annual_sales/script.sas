/* 1. */
/* Annual Sales from 2009 - 2013 */

PROC SQL;
	SELECT DISTINCT year(datepart(i.InvoiceDate)) AS Year, 
		   sum(i.total) FORMAT=DOLLAR13.2 AS Sales
	FROM chinook.invoices AS i
	GROUP BY 1;
QUIT;
