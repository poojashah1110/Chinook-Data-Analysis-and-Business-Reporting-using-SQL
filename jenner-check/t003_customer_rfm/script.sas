/* 6. */
/* Overview of all customers sorted by highest paying customers, with information such as 
   Name, Country, Total Sales, Tenure with Chinook, Days since last purchase (recency),
   Number of transactions (frequency), Average customer spend (monetary value) */

PROC SQL;
	SELECT DISTINCT c.customerid as ID, 
		    c.FirstName AS Name, 
		    c.country AS Country, 
			sum(i.total) FORMAT=DOLLAR13.2 AS Sales, 
			round(('31dec13'd -datepart(min(i.invoicedate)))/365) AS Tenure_Yrs,
			round(('31dec13'd -datepart(max(i.invoicedate)))) AS Days_Since_Last_Purch,
			count(*) AS Nbr_Trans_Freq,
			sum(i.total)/count(*) AS Avg_Spend_Per_Trans_MV
	FROM chinook.customers as c INNER JOIN chinook.invoices as i
	ON c.customerid = i.customerid
	GROUP BY 1
	ORDER BY 4 DESC;
QUIT;
