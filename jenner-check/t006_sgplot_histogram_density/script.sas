/* Adapted from "Visualisation with breast cancer dataset.sas" (lines 154-181).
   Original:
     proc sql;
     create table ER1 as
     select * from work.projectc where ER="POSITIVE" and PR="POSITIVE"
       and HER2="NEGATIVE" and STATUS='1-Yes' and LETROZOLE=1;
     quit;
     ods graphics / reset width=6.4in height=4.8in imagemap;
     proc sgplot data=WORK.ER1;
       histogram DFS / showbins;
       density DFS;
       yaxis grid;
     run;
     ods graphics / reset;
   Unchanged apart from selecting from the mock PROJECTC in autoexec.sas. The
   histogram+density overlay variant of the author's DFS-distribution charts
   (repeated for several receptor cohorts in the full script). */

proc sql;
create table ER1 as
select * from PROJECTC where ER="POSITIVE" and PR="POSITIVE" and HER2="NEGATIVE" and STATUS='1-Yes' and LETROZOLE=1;

quit;

ods graphics / reset width=6.4in height=4.8in imagemap;

proc sgplot data=WORK.ER1;
	histogram DFS / showbins;
	density DFS;
	yaxis grid;
run;

ods graphics / reset;
