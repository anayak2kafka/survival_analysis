/* Standardization stage from "Project Program (2).sas":
   the std_* columns are copied from the raw marketing-contact counts,
   then PROC STANDARD rescales them to mean 0.5, std 0.5. The external
   CSV load is replaced by a small inline sample carrying the three
   source columns the stage reads (em_received_ty, dm_received_ty,
   prod_category_count); the copy DATA step and PROC STANDARD run as
   written. */

data express;
  input em_received_ty dm_received_ty prod_category_count;
  datalines;
12  4  3
30  9  7
5   1  1
22  6  5
18  3  4
40 12  9
8   2  2
15  5  3
27  8  6
33 10  8
;
run;

data express;
set express;
std_em_received_ty = em_received_ty;
std_dm_received_ty = dm_received_ty;
std_prod_category_count = prod_category_count;
run;

PROC STANDARD DATA=work.express MEAN=0.5 STD=.5 OUT=work.express;
 var
std_em_received_ty	std_dm_received_ty std_prod_category_count;
RUN;

proc print data=work.express;
  var em_received_ty std_em_received_ty
      dm_received_ty std_dm_received_ty
      prod_category_count std_prod_category_count;
run;

proc means data=work.express mean std;
  var std_em_received_ty std_dm_received_ty std_prod_category_count;
run;
