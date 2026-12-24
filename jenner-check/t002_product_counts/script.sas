data Black_Friday_New;
  input Product_ID :$9. Gender $ Purchase;
  datalines;
P00069042 F 8370
P00248942 F 15200
P00087842 M 1422
P00085442 M 12842
P00069042 M 5000
P00248942 M 19215
P00069042 F 9000
P00184942 M 15854
P00248942 F 6000
P00087842 F 7000
P00097242 F 7871
P00069042 F 11000
;
run;

*Creare Sql Queries to get the total count of each product ID;
proc sql;
    create table blackfriday_N as
    select product_id,count(product_id) as total_num__of_product
    from Black_Friday_New
    group by product_id;
quit;
proc sql;
	create table blackfriday2N as
	select distinct*
	from blackfriday_N;
quit;
proc sort data= blackfriday2N out = Sorted
DUPOUT=Product_ID
 NODUPKEY ;
by DESCENDING total_num__of_product;
run;

*Top 10 purchase;
proc print data=sorted(obs=10);
run;
*mean,Min and max purchase for variable total_num__of_purchase;
proc means data =sorted;
var total_num__of_product;
run;
