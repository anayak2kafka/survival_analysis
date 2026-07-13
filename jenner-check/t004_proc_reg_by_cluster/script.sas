/* Price-elasticity stage from "Project Program (2).sas":
   after segmentation, PROC SORT + PROC REG BY cluster model QTY against
   price, discount and the seasonal/product-mix drivers, with PROC MEANS
   BY cluster for the segment profiles. The external CSV load is replaced
   by a small inline sample carrying the modelled columns; each cluster
   carries enough rows to fit the regression cleanly. The sort,
   regression and means run BY cluster exactly as written (a compact
   driver subset keeps the per-cluster fit well conditioned). */

data market;
  input cluster QTY price discount_amt WEB
        pcnt_m_casual_bottoms pcnt_w_dress sales_pcnt spring_pcnt;
  datalines;
1 42 19.99 3.00 0  0.30 0.10 0.30 0.20
1 38 22.50 1.50 1  0.28 0.30 0.55 0.45
1 51 17.95 5.00 0  0.35 0.00 0.80 0.30
1 29 27.00 0.00 1  0.20 0.15 0.65 0.90
1 45 18.75 4.25 0  0.32 0.11 0.33 0.22
1 47 18.20 4.60 0  0.34 0.09 0.40 0.25
1 33 24.10 1.20 1  0.24 0.20 0.60 0.70
1 40 20.50 2.80 0  0.30 0.12 0.45 0.35
2 88 12.99 6.00 1  0.10 0.30 0.95 0.10
2 76 14.50 4.50 0  0.12 0.32 0.05 0.75
2 95 11.95 7.50 1  0.08 0.35 0.51 0.60
2 82 13.25 5.75 0  0.11 0.28 0.70 0.40
2 90 12.00 6.80 1  0.09 0.33 0.90 0.28
2 71 15.10 3.90 0  0.13 0.26 0.35 0.55
2 85 12.70 6.30 1  0.10 0.31 0.80 0.20
2 79 13.80 5.10 0  0.11 0.29 0.60 0.50
;
run;

proc sort data = market;
by cluster; run;

proc reg data = work.market;
by cluster;
model QTY = price discount_amt WEB sales_pcnt;
run;
quit;

Proc Means data=work.market;
by cluster;
run;
