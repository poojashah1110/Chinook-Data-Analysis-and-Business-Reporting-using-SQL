 /* 4. */
/* Which employee is handling the most corporate clients */

PROC SQL;

SELECT DISTINCT e.firstname as Employee, 
	   count(DISTINCT c.company) as Nbr_corporate_clients, 
	   sum(i.total) FORMAT=DOLLAR13.2 as Sales
FROM chinook.employees as e LEFT JOIN chinook.customers as c
ON e.employeeid = c.supportrepid
LEFT JOIN chinook.invoices as i 
ON c.customerid = i.customerid
WHERE c.company NOT CONTAINS "NA" AND
	  e.title = "Sales Support Agent"
GROUP BY e.employeeid;

QUIT;
