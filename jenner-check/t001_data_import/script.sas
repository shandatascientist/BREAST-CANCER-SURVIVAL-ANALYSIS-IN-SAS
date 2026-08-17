/* Adapted from "Visualisation with breast cancer dataset.sas" (lines 1-7).
   Original:
     proc import datafile='/home/u59058962/sasuser.v94/Dataset/PROJECTC.csv'
       out=PROJECTC dbms=csv replace;
     getnames=yes;
     run;
   The original PROC IMPORT reads a CSV from the author's personal SAS Studio
   home directory, which isn't reachable outside their account. autoexec.sas
   substitutes a small inline PROJECTC dataset with the same column shape;
   the PROC PRINT step below is the author's, unchanged. */

proc print data=PROJECTC;
run;
