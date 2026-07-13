/* Cross-purchase stage from "Project Program (2).sas":
   product-mix percentages are turned into binary "bought this category"
   flags (logit_pcnt_*), then PROC LOGISTIC DESCENDING models one
   category flag against the others plus channel, category count and
   contact variables. The external CSV load is replaced by a small
   inline sample carrying the pcnt_* source columns; the flag-building
   DATA step and the descending logistic model run as written (a compact
   predictor subset keeps the fitted model well conditioned on the
   sample). */

data market;
  input pcnt_m_casual_bottoms pcnt_m_knits pcnt_m_shirts
        pcnt_w_denim pcnt_w_dress
        WEB PROD_CATEGORY_COUNT em_received_ty dm_received_ty
        profile is_redeemer;
  datalines;
0.30 0.20 0.10 0.15 0.10  0 3 12 4 1 0
0.00 0.40 0.25 0.00 0.30  1 7 30 9 2 1
0.35 0.00 0.20 0.20 0.00  0 4 22 6 1 0
0.00 0.30 0.00 0.10 0.15  1 5 18 3 3 1
0.25 0.18 0.16 0.16 0.11  0 6 40 12 1 0
0.10 0.00 0.30 0.25 0.30  1 8 8 2 2 1
0.28 0.22 0.00 0.18 0.12  0 3 15 5 1 0
0.00 0.42 0.20 0.22 0.35  1 9 27 8 3 1
0.32 0.00 0.18 0.16 0.00  0 4 33 10 2 0
0.00 0.41 0.00 0.26 0.33  1 7 20 7 1 1
0.30 0.20 0.15 0.14 0.11  0 5 25 6 1 0
0.00 0.38 0.28 0.24 0.30  1 8 35 11 2 1
0.00 0.15 0.10 0.20 0.18  0 4 19 5 2 1
0.22 0.00 0.14 0.00 0.12  1 6 14 4 1 0
0.18 0.25 0.00 0.19 0.00  0 5 28 7 3 1
0.00 0.30 0.22 0.15 0.20  1 7 31 9 2 0
0.26 0.12 0.16 0.00 0.09  0 3 17 5 1 1
0.00 0.28 0.19 0.21 0.24  1 8 22 6 2 0
;
run;

data market;
set market;
logit_pcnt_m_casual_bottoms = 0; logit_pcnt_m_knits = 0; logit_pcnt_m_shirts = 0;
logit_pcnt_w_denim = 0; logit_pcnt_w_dress = 0;
if pcnt_m_casual_bottoms > 0 then logit_pcnt_m_casual_bottoms = 1;
if pcnt_m_knits > 0 then logit_pcnt_m_knits = 1;
if pcnt_m_shirts > 0 then logit_pcnt_m_shirts = 1;
if pcnt_w_denim > 0 then logit_pcnt_w_denim = 1;
if pcnt_w_dress > 0 then logit_pcnt_w_dress = 1;
run;

proc logistic descending data = market;
model logit_pcnt_m_casual_bottoms = logit_pcnt_m_knits logit_pcnt_m_shirts
logit_pcnt_w_denim logit_pcnt_w_dress
WEB	PROD_CATEGORY_COUNT em_received_ty	dm_received_ty profile	is_redeemer;
run;
