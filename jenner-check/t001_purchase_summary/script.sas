/* Mock rows shaped like the Black Friday train.csv columns the script reads */
data Project_Black_Friday_New;
  length User_ID 8 Product_ID $9 Gender $1 Age $5 City_Category $1 Stay_In_Current_City_Years $2;
  input User_ID Product_ID $ Gender $ Age $ Occupation City_Category $ Stay_In_Current_City_Years $ Marital_Status Purchase;
  datalines;
1000001 P00069042 F 0-17 10 A 2 0 8370
1000001 P00248942 F 0-17 10 A 2 0 15200
1000002 P00087842 M 55+ 16 C 4+ 0 1422
1000002 P00085442 M 55+ 16 C 4+ 0 12842
1000003 P00285442 M 26-35 15 A 3 0 7969
1000003 P00069042 M 26-35 15 A 3 0 5000
1000004 P00193542 M 46-50 7 B 2 1 19215
1000004 P00069042 M 46-50 7 B 2 1 9000
1000005 P00184942 M 26-35 20 A 1 1 15854
1000005 P00248942 M 26-35 20 A 1 1 6000
1000006 P00346142 F 51-55 9 A 1 0 15686
1000006 P00087842 F 51-55 9 A 1 0 7000
1000007 P00097242 F 36-45 1 B 3 1 7871
1000007 P00069042 F 36-45 1 B 3 1 11000
1000008 P00274942 M 18-25 12 C 0 0 19614
1000008 P00248942 M 18-25 12 C 0 0 4000
1000009 P00251242 F 26-35 17 B 2 1 11927
1000009 P00085442 F 26-35 17 B 2 1 9500
1000010 P00014542 M 36-45 3 C 1 0 9938
1000010 P00069042 M 36-45 3 C 1 0 12500
;
run;

proc sql;
    create table blackfriday_new as
    select User_ID,Gender, Age, Occupation, City_Category, Stay_In_Current_City_Years, Marital_Status,sum(purchase) as total_purchase
    from Project_Black_Friday_New
    group by User_ID;
quit;
proc sql;
	create table blac_fri as
	select distinct*
	from blackfriday_new;
quit;

*DESCRIPTIVE STATISTICS;
PROC MEANS DATA = blac_fri;
 VAR total_purchase;
RUN;
*Gender Frequency;
PROC FREQ DATA = blac_fri ;
 TABLE Gender;
RUN;
*USE Age Frequency;
PROC FREQ DATA = blac_fri;
 TABLE Age;
RUN;
*Gender/purchase;
proc anova data = blac_fri;
class gender;
model total_Purchase = gender;
run;
*City_Category/Purchase;
proc anova data = blac_fri;
class CITY_CATEGORY;
model total_Purchase = CITY_CATEGORY;
run;
*Marital_status&Occupation/total_purchase;
PROC CORR DATA = blac_fri ;
 VAR marital_status occupation;
 WITH total_purchase;
RUN;
