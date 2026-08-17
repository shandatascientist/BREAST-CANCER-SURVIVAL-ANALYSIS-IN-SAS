/* Adapted from "Visualisation with breast cancer dataset.sas" (lines 9-12).
   Original:
     proc lifetest data=work.projectc plots=survival;
     time DFS * EVENTDFS(1);
     strata MORPHOLOGY;
     run;
   Unchanged apart from running against the mock PROJECTC in autoexec.sas
   instead of the CSV import the original script performs first. This is the
   author's core analysis: Kaplan-Meier disease-free survival curves
   stratified by tumor morphology, with EVENTDFS(1) marking DFS events. */

proc lifetest data=PROJECTC plots=survival;
time DFS * EVENTDFS(1);
strata MORPHOLOGY;
run;
