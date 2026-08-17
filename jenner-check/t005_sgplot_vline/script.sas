/* Adapted from "Visualisation with breast cancer dataset.sas" (lines 154-171).
   Original:
     proc sql;
     create table ER1 as
     select * from work.projectc where ER="POSITIVE" and PR="POSITIVE"
       and HER2="NEGATIVE" and STATUS='1-Yes' and LETROZOLE=1;
     quit;
     ods graphics / reset width=6.4in height=4.8in imagemap;
     proc sgplot data=ER1;
       vline DFS /;
       yaxis grid;
     title "ER/PR-POSITIVE, LETROZOLE- DISEASE FREE SURVIVAL";
     run;
     ods graphics / reset;
   Unchanged apart from selecting from the mock PROJECTC in autoexec.sas. The
   line-plot + grid variant of the author's DFS-by-cohort charts. */

proc sql;
create table ER1 as
select * from PROJECTC where ER="POSITIVE" and PR="POSITIVE" and HER2="NEGATIVE" and STATUS='1-Yes' and LETROZOLE=1;

quit;

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=ER1;
	vline DFS /;
	yaxis grid;
title "ER/PR-POSITIVE, LETROZOLE- DISEASE FREE SURVIVAL";
run;

ods graphics / reset;
