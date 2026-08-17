/* Adapted from "Visualisation with breast cancer dataset.sas" (lines 153-163,
   cohort 1: "ER/PR - POSITIVE, HER2 - NEGATIVE, TREATMENT STATUS - Yes,
   LETROZOLE-1").
   Original:
     proc sql;
     create table ER1 as
     select * from work.projectc where ER="POSITIVE" and PR="POSITIVE"
       and HER2="NEGATIVE" and STATUS='1-Yes' and LETROZOLE=1;
     quit;
     proc sgplot data=ER1;
     vbar DFS;
     title "ER/PR - POSITIVE, HER2 NEGATIVE - DFS";
     run;
   Unchanged apart from selecting from the mock PROJECTC in autoexec.sas
   instead of work.projectc. This is the author's receptor-subgroup pattern,
   used across most of the cohorts (ER1-ER18) in the full script: filter by
   hormone-receptor status and treatment, then chart disease-free survival
   for that subgroup. */

proc sql;
create table ER1 as
select * from PROJECTC where ER="POSITIVE" and PR="POSITIVE" and HER2="NEGATIVE" and STATUS='1-Yes' and LETROZOLE=1;

quit;

proc sgplot data=ER1;
vbar DFS;
title "ER/PR - POSITIVE, HER2 NEGATIVE - DFS";
run;
