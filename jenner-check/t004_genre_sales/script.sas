 /* 1. */
/* Sales by Genres */


PROC SQL OUTOBS=5;

SELECT g.genreid AS GID, 
	   g.Name AS Name, 
       sum(ii.quantity * ii.unitprice) FORMAT=DOLLAR13.2 AS Sales, 
	   sum(ii.quantity * ii.unitprice)/(SELECT sum(quantity * unitprice) FROM chinook.invoice_items) FORMAT=Percent8.2 AS Percent_of_Sales,
       count(ii.trackid) AS Nbr_of_Tracks,
	   count(ii.trackid)/(SELECT count(trackid) FROM Chinook.tracks) FORMAT=Percent8.2 AS Percent_of_total_tracks
FROM chinook.genres AS g,
	 chinook.tracks AS t,
	 chinook.invoice_items AS ii
WHERE g.genreid = t.genreid AND
	  t.trackid = ii.trackid
GROUP BY 1, 2
ORDER BY 3 DESC;

QUIT;
