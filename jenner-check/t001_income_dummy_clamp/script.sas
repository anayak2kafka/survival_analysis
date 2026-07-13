/* Data-prep stage from "Project Program (2).sas":
   income_cat one-hot dummy coding + clamping seasonal percentage
   columns to the [0,1] range. The external CSV load
   (proc import from 'H:\Project\express6.csv') is replaced here by a
   small inline sample with the same columns the DATA steps read, so the
   IF/ELSE dummy-coding and the clamp logic run exactly as written. */

data work.express;
  input income_cat $12.
        sales_pcnt spring_pcnt fall_pcnt holiday_pcnt
        bts_pcnt clearance_pcnt pcnt_m_prod pcnt_w_prod;
  datalines;
lt25k        0.42  0.30  0.55  0.10  0.20  0.05  0.60  0.40
25k-45k      1.20  0.45 -0.10  0.90  0.35  0.15  0.55  0.45
45k-65k      0.80 -0.05  0.70  0.25  0.50  1.10  0.30  0.70
65k-85k      0.65  0.90  0.40  1.30  0.15  0.60  0.48  0.52
85k-115k     0.33  0.22  0.88  0.05  0.72  0.42  0.61  0.39
 115k-125k   0.95  0.10  0.66  0.50  0.30  0.25  0.44  0.56
gt125k      -0.02  0.75  0.20  0.44  0.61  0.90  0.35  0.65
lt25k        0.51  0.60  0.15  0.20  0.05  0.33  0.70  0.30
45k-65k      0.70  0.40  0.35  0.60  0.45  0.55  0.50  0.50
gt125k       1.10  0.28  0.49  0.70  0.20  0.15  0.40  0.60
;
run;

DATA work.express ;
  SET work.express ;

  IF income_cat = 'lt25k' THEN lt25k = 1;
    ELSE lt25k = 0;
  IF income_cat = '25k-45k' THEN lt45k = 1;
    ELSE lt45k = 0;
  IF income_cat = '45k-65k' THEN lt65k = 1;
    ELSE lt65k = 0;
  IF income_cat = '65k-85k' THEN lt85k = 1;
    ELSE lt85k = 0;
  IF income_cat = '85k-115k' THEN lt115k = 1;
    ELSE lt115k = 0;
  IF income_cat = ' 115k-125k' THEN lt125k = 1;
    ELSE lt125k = 0;
  IF income_cat = 'gt125k' THEN gt125k = 1;
    ELSE gt125k = 0;

RUN;

DATA work.express;
  SET work.express;
if sales_pcnt > 1 then sales_pcnt =1;
if spring_pcnt > 1 then spring_pcnt = 1;
if fall_pcnt > 1 then fall_pcnt = 1;
if holiday_pcnt > 1 then holiday_pcnt = 1;
if bts_pcnt > 1 then bts_pcnt = 1;
if clearance_pcnt > 1 then clearance_pcnt = 1;
if pcnt_m_prod	> 1 then pcnt_m_prod = 1;
if pcnt_w_prod > 1 then pcnt_w_prod = 1;
if sales_pcnt < 0 then sales_pcnt =0;
if spring_pcnt < 0 then spring_pcnt = 0;
if fall_pcnt < 0 then fall_pcnt = 0;
if holiday_pcnt < 0 then holiday_pcnt = 0;
if bts_pcnt < 0 then bts_pcnt = 0;
if clearance_pcnt < 0 then clearance_pcnt = 0;
if pcnt_m_prod	< 0 then pcnt_m_prod = 0;
if pcnt_w_prod < 0 then pcnt_w_prod = 0;
run;

proc print data=work.express (obs=10);
  var income_cat lt25k lt45k lt65k lt85k lt115k lt125k gt125k
      sales_pcnt spring_pcnt fall_pcnt holiday_pcnt bts_pcnt clearance_pcnt;
run;
