/* Adapted from "Visualisation with breast cancer dataset.sas" (lines 138-151).
   Original:
     proc univariate data=work.projectc;
     histogram Age / normal(mu=est color=bib sigma=est)
       barlabel=count midpoints=0 to 90 by 5;
     label Age="Patients Age";
     title "Breast Cancer Patients Age";
     run;
   Unchanged apart from running against the mock PROJECTC in autoexec.sas and
   uppercasing AGE to match the mock dataset's column name (the original CSV's
   getnames=yes would have picked up whatever case the source file used). */

proc univariate data=PROJECTC;

histogram AGE
/
normal(
mu=est
color=bib
sigma=est
)
barlabel=count midpoints=0 to 90 by 5;
label AGE="Patients Age";
title "Breast Cancer Patients Age";

run;
