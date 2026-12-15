 /* 7. */
/* Tracks that are never sold and % of bytes it occupies */
PROC SQL;

SELECT count(*) AS Tracks_Never_Sold, 
	   sum(bytes) AS Unsold_Bytes,
	   (SELECT sum(bytes) FROM chinook.tracks) AS Total_Bytes,
	   sum(bytes)/(SELECT sum(bytes) FROM chinook.tracks) FORMAT=Percent8.2 AS Unsold_Bytes_Percentage
FROM 
	(SELECT trackid
	 FROM chinook.tracks
	 EXCEPT
	 SELECT trackid
	 FROM chinook.invoice_items) AS a,
	      chinook.tracks as t
WHERE a.trackid = t.trackid;

QUIT;
