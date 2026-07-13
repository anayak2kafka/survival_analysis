/* Customer-segmentation stage from "Project Program (2).sas":
   PROC FASTCLUS partitions customers into 6 clusters over the income
   dummies, occupation flags, standardized contact counts, redemption
   flag, seasonal spend percentages, channel splits and product-mix
   percentages. The external CSV load is replaced by a small inline
   sample carrying exactly the columns named in the VAR statement, so
   the clustering call runs on THEIR variable set as written. */

data work.express;
  input lt25k lt45k lt65k lt85k lt115k gt125k
        management_occ technical_occ professinal_occ sales_occ
        officeadmin_occ bluecollar_occ farmer_occ other_occ retired_occ
        std_em_received_ty std_dm_received_ty is_redeemer
        sales_pcnt spring_pcnt fall_pcnt holiday_pcnt bts_pcnt clearance_pcnt
        RETAIL WEB std_PROD_CATEGORY_COUNT
        pcnt_m_prod pcnt_w_prod;
  datalines;
1 0 0 0 0 0  1 0 0 0 0 0 0 0 0  0.20 0.15 0  0.30 0.20 0.50 0.10 0.20 0.05  1 0 0.30  0.60 0.40
0 1 0 0 0 0  0 1 0 0 0 0 0 0 0  0.45 0.35 1  0.55 0.45 0.20 0.60 0.35 0.15  0 1 0.55  0.55 0.45
0 0 1 0 0 0  0 0 1 0 0 0 0 0 0  0.65 0.55 0  0.80 0.30 0.70 0.25 0.50 0.60  1 0 0.70  0.30 0.70
0 0 0 1 0 0  0 0 0 1 0 0 0 0 0  0.85 0.75 1  0.65 0.90 0.40 0.80 0.15 0.60  0 1 0.85  0.48 0.52
0 0 0 0 1 0  0 0 0 0 1 0 0 0 0  0.33 0.22 0  0.33 0.22 0.88 0.05 0.72 0.42  1 0 0.61  0.61 0.39
0 0 0 0 0 1  0 0 0 0 0 1 0 0 0  0.95 0.10 1  0.95 0.10 0.66 0.50 0.30 0.25  0 1 0.44  0.44 0.56
1 0 0 0 0 0  0 0 0 0 0 0 1 0 0  0.02 0.75 0  0.05 0.75 0.20 0.44 0.61 0.90  1 0 0.35  0.35 0.65
0 0 1 0 0 0  0 0 0 0 0 0 0 1 0  0.51 0.60 1  0.51 0.60 0.15 0.20 0.05 0.33  0 1 0.70  0.70 0.30
0 0 0 0 1 0  0 0 1 0 0 0 0 0 0  0.70 0.40 0  0.70 0.40 0.35 0.60 0.45 0.55  1 0 0.50  0.50 0.50
0 0 0 0 0 1  1 0 0 0 0 0 0 0 1  0.10 0.28 1  0.90 0.28 0.49 0.70 0.20 0.15  0 1 0.40  0.40 0.60
1 0 0 0 0 0  0 1 0 0 0 0 0 0 0  0.25 0.18 0  0.35 0.25 0.55 0.15 0.22 0.08  1 0 0.32  0.58 0.42
0 1 0 0 0 0  0 0 1 0 0 0 0 0 0  0.48 0.38 1  0.58 0.48 0.22 0.62 0.38 0.18  0 1 0.57  0.52 0.48
;
run;

proc fastclus data = work.express
maxclusters = 6 out = final;
var
lt25k	lt45k	lt65k	lt85k	lt115k	gt125k management_occ	technical_occ	professinal_occ	sales_occ
officeadmin_occ	bluecollar_occ	farmer_occ	other_occ	retired_occ
std_em_received_ty	std_dm_received_ty	is_redeemer
sales_pcnt	spring_pcnt	fall_pcnt	holiday_pcnt	bts_pcnt	clearance_pcnt
RETAIL	WEB	std_PROD_CATEGORY_COUNT
pcnt_m_prod	pcnt_w_prod;
run;

proc freq data=final;
  tables cluster;
run;
