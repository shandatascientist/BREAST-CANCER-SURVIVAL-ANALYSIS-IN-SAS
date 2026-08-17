/* Adapted from "Visualisation with breast cancer dataset.sas" (lines 469-472
   and 517-520).
   Original:
     proc sgplot data=work.project;
     vbar KI67 / group=CLINICALEXTENT;
     title "KI67 AND CLINICAL EXTENT";
     run;
     ...
     proc sgplot data=work.project;
     vbar MORPHOLOGY / group=DISEASESTATUS;
     title "TYPE OF CANCER AND DISEASE STATUS";
     run;
   Note: from here on the original script reads from work.project (missing
   the trailing "c"), a dataset that table never creates — every earlier DATA
   step and PROC SQL in the file writes to work.projectc. That looks like a
   typo in the source; on real SAS 9.4 these later blocks would fail with an
   "ERRVAR" / file-not-found error rather than run. We keep the author's
   grouped-vbar technique (categorical variable, grouped by a second
   categorical variable) but point it at PROJECTC in autoexec.sas so the
   bundle exercises real, runnable logic instead of reproducing that bug. */

proc sgplot data=PROJECTC;
vbar MORPHOLOGY / group=DISEASESTATUS;
title "TYPE OF CANCER AND DISEASE STATUS";
run;
