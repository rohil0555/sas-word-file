options obs=100; /* cap input rows for the captured run */

/* stand-in for the author's mylib4 library: a few rows shaped like the AdventureWorks product and salesorderdetail tables */

data mylib4.product;
  length productid $4 name $30 productnumber $12 color $10 listprice $12;
  infile datalines dsd dlm='|';
  input productid $ name $ productnumber $ color $ listprice $;
  datalines;
707|Sport-100 Helmet, Red|HL-U509-R|Red|$34.99
708|Sport-100 Helmet, Black|HL-U509|Black|$34.99
711|Sport-100 Helmet, Blue|HL-U509-B|Blue|$34.99
712|AWC Logo Cap|CA-1098|Multi|$8.99
954|Touring-1000 Yellow, 46|BK-T79Y-46|Yellow|$2384.07
955|Touring-1000 Yellow, 50|BK-T79Y-50|Yellow|$2384.07
956|Touring-1000 Yellow, 54|BK-T79Y-54|Yellow|$2384.07
957|Touring-1000 Yellow, 60|BK-T79Y-60|Yellow|$2384.07
870|Water Bottle - 30 oz.|WB-H098||$4.99
;
run;

data mylib4.salesorderdetail;
  length SalesOrderID 8 SalesOrderDetailID 8 OrderQty $4 ProductID $4 UnitPrice $12 LineTotal $12 ModifiedDate $10;
  input SalesOrderID SalesOrderDetailID OrderQty $ ProductID $ UnitPrice $ LineTotal $ ModifiedDate $;
  datalines;
1 1 2 707 $34.99 $69.98 2013-06-01
2 2 1 707 $34.99 $34.99 2014-02-11
3 3 3 708 $34.99 $104.97 2013-08-20
4 4 1 712 $8.99 $8.99 2014-03-05
5 5 4 712 $8.99 $35.96 2013-11-17
6 6 1 954 $2384.07 $2384.07 2013-09-09
7 7 2 955 $2384.07 $4768.14 2014-05-30
8 8 1 956 $2384.07 $2384.07 2014-07-01
9 9 5 870 $4.99 $24.95 2012-12-12
10 10 2 711 $34.99 $69.98 2014-09-09
;
run;
