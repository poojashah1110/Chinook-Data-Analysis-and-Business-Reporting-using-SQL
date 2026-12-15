options obs=100; /* cap input rows for the captured run */

/* small stand-in for the Chinook tables the queries read (same column names and types) */
libname chinook ".";

data chinook.customers;
  input CustomerId FirstName :$10. LastName :$10. Company :$12. Country :$10. SupportRepId;
  datalines;
1 Luis Goncalves Embraer Brazil 3
2 Leonie Kohler NA Germany 5
3 Francois Tremblay NA Canada 3
4 Bjorn Hansen NA Norway 4
5 Frantisek Wichterlova JetBrains CzechRep 4
6 Helena Holy NA CzechRep 5
7 Astrid Gruber NA Austria 5
8 Daan Peeters NA Belgium 4
9 Kara Nielsen NA Denmark 4
10 Eduardo Martins Woodstock Brazil 4
11 Alexandre Rocha Banco Brazil 5
12 Roberto Almeida Riotur Brazil 3
13 Fernanda Ramos NA Brazil 4
14 Mark Philips Telus Canada 5
15 Jennifer Peterson Rogers Canada 3
16 Frank Harris Google USA 4
17 Jack Smith Microsoft USA 5
18 Michelle Brooks NA USA 3
19 Tim Goyer Apple USA 3
20 Dan Miller NA USA 4
;
run;

data chinook.invoices;
  input InvoiceId CustomerId date :date9. Total;
  InvoiceDate = dhms(date, 0, 0, 0);
  format InvoiceDate datetime20.;
  drop date;
  datalines;
1 2 03JAN2009 1.98
2 4 11JAN2009 3.96
3 8 19JAN2009 5.94
4 14 20FEB2009 8.91
5 20 25MAR2009 13.86
6 1 02APR2010 0.99
7 3 15MAY2010 1.98
8 5 13JUN2010 6.94
9 7 22JUL2010 3.96
10 10 05AUG2010 5.94
11 12 17SEP2011 8.91
12 15 21OCT2011 13.86
13 16 02NOV2011 1.98
14 17 08DEC2011 3.96
15 18 14JAN2012 5.94
16 19 25FEB2012 21.86
17 20 09MAR2012 0.99
18 2 12APR2012 1.98
19 4 30MAY2012 3.96
20 6 18JUN2013 5.94
21 9 22JUL2013 8.91
22 11 04SEP2013 13.86
23 13 30OCT2013 18.86
24 14 15NOV2013 1.98
25 16 28DEC2013 7.96
26 17 29DEC2013 4.96
;
run;

data chinook.genres;
  input GenreId Name :$20.;
  datalines;
1 Rock
2 Jazz
3 Metal
4 Alternative
5 Latin
;
run;

data chinook.media_types;
  input MediaTypeId Name :$25.;
  datalines;
1 MPEG_audio_file
2 Protected_AAC_file
3 Purchased_AAC_file
;
run;

data chinook.artists;
  input ArtistId Name :$20.;
  datalines;
1 AC/DC
2 Accept
3 Miles_Davis
4 Metallica
5 Os_Paralamas
;
run;

data chinook.albums;
  input AlbumId Title :$25. ArtistId;
  datalines;
1 For_Those_About_To_Rock 1
2 Balls_to_the_Wall 2
3 Kind_of_Blue 3
4 Master_of_Puppets 4
5 Big_Ones 5
6 Unsold_Album 3
;
run;

data chinook.tracks;
  input TrackId Name :$25. AlbumId MediaTypeId GenreId UnitPrice Bytes;
  datalines;
1 Evil_Walks 1 1 1 0.99 8000000
2 Night_Of_The_Long_Knives 1 1 1 0.99 7500000
3 Balls_to_the_Wall 2 2 1 0.99 5500000
4 So_What 3 1 2 0.99 9100000
5 Blue_in_Green 3 1 2 0.99 6200000
6 Battery 4 1 3 0.99 7000000
7 Orion 4 3 3 1.99 12000000
8 Alagados 5 1 5 0.99 6800000
9 Unsold_Song_A 6 1 2 0.99 4000000
10 Unsold_Song_B 6 1 4 1.99 3000000
;
run;

data chinook.invoice_items;
  input InvoiceLineId InvoiceId TrackId UnitPrice Quantity;
  datalines;
1 1 1 0.99 1
2 1 2 0.99 1
3 2 3 0.99 2
4 3 4 0.99 3
5 4 5 0.99 1
6 5 6 0.99 2
7 6 7 1.99 1
8 7 8 0.99 2
9 8 1 0.99 1
10 9 4 0.99 4
11 10 6 0.99 3
12 11 3 0.99 2
13 12 2 0.99 5
14 13 5 0.99 2
15 14 8 0.99 1
16 15 1 0.99 3
17 16 7 1.99 4
18 17 4 0.99 1
19 18 6 0.99 2
20 19 3 0.99 2
;
run;

data chinook.employees;
  input EmployeeId LastName :$10. FirstName :$10. Title :$20. bd :date9. hd :date9.;
  Title = translate(Title, ' ', '_');
  BirthDate = dhms(bd, 0, 0, 0);
  HireDate = dhms(hd, 0, 0, 0);
  format BirthDate HireDate datetime20.;
  drop bd hd;
  datalines;
1 Adams Andrew General_Manager 18FEB1962 14AUG2002
2 Edwards Nancy Sales_Manager 08DEC1958 01MAY2002
3 Peacock Jane Sales_Support_Agent 29AUG1973 01APR2002
4 Park Margaret Sales_Support_Agent 19SEP1947 03MAY2003
5 Johnson Steve Sales_Support_Agent 03MAR1965 17OCT2003
;
run;
