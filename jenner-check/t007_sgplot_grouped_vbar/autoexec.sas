/* cap input rows for the captured run */
options obs=100;

/* Mock PROJECTC dataset — substitutes for the original PROC IMPORT of
   /home/u59058962/sasuser.v94/Dataset/PROJECTC.csv (a personal SAS Studio
   path not reachable outside the author's account). Column shapes mirror
   what the author's script reads from PROJECTC.csv. */
data PROJECTC;
  length MORPHOLOGY $20 HORMONE $12 ER $8 PR $8 HER2 $8 STATUS $8
         DISEASESTATUS $30 INTENTION $12 TRASTUZUMAB $4 CLINICALEXTENT $12
         KI67 $8 COVID $4 PROCEDURE $20 DIABETES $4 HTN $4 HYPOTHYROIDISM $4
         DLP $4 SITEOFRECURRENCE $16;
  input AGE DFS EVENTDFS OS MORPHOLOGY $ HORMONE $ ER $ PR $ HER2 $ STATUS $
        LETROZOLE TAMOXIFEN TRASTUZUMAB $ INTENTION $ DISEASESTATUS $
        CLINICALEXTENT $ KI67 $ COVID $ PROCEDURE $ DIABETES $ HTN $
        HYPOTHYROIDISM $ DLP $ SITEOFRECURRENCE $;
  datalines;
45 30 1 36 Ductal Positive POSITIVE POSITIVE NEGATIVE 1-Yes 1 0 Yes 1-Curative 1-NED Localized High No Lumpectomy No No No No None
52 18 1 24 Lobular Negative NEGATIVE NEGATIVE NEGATIVE 1-Yes 0 1 No 1-Curative 5-Cancer_in_progression Regional Low No Mastectomy Yes No No No Bone
61 42 0 48 Ductal Positive POSITIVE POSITIVE POSITIVE 1-Yes 0 1 Yes 1-Curative 1-NED Localized High Yes Mastectomy No Yes No Yes Liver
38 12 1 15 Mucinous Negative POSITIVE NEGATIVE NEGATIVE 1-Yes 1 0 No 1-Curative 1-NED Regional Low No Lumpectomy No No Yes No None
57 33 0 40 Ductal Positive POSITIVE POSITIVE NEGATIVE 1-Yes 1 0 Yes 1-Curative 1-NED Localized Low No Mastectomy Yes Yes No No None
49 21 1 27 Lobular Negative NEGATIVE POSITIVE NEGATIVE 1-Yes 0 1 No 1-Curative 5-Cancer_in_progression Metastatic High No Mastectomy No No No Yes Lung
63 9 1 11 Ductal Positive NEGATIVE NEGATIVE POSITIVE 1-Yes 0 1 Yes 1-Curative 5-Cancer_in_progression Regional High Yes Lumpectomy Yes Yes Yes Yes Bone
41 39 0 45 Medullary Negative POSITIVE POSITIVE NEGATIVE 1-Yes 1 0 No 1-Curative 1-NED Localized Low No Lumpectomy No No No No None
55 27 1 33 Ductal Positive NEGATIVE NEGATIVE NEGATIVE 1-Yes 0 0 No 2-Palliative 5-Cancer_in_progression Metastatic High No None Yes No No Yes Brain
47 15 1 20 Lobular Positive POSITIVE POSITIVE NEGATIVE 1-Yes 1 0 Yes 1-Curative 1-NED Localized Low No Lumpectomy No No No No None
59 24 0 31 Ductal Negative NEGATIVE NEGATIVE POSITIVE 1-Yes 0 1 Yes 1-Curative 1-NED Regional High No Mastectomy Yes Yes No Yes None
44 36 0 42 Ductal Positive POSITIVE POSITIVE POSITIVE 1-Yes 0 1 No 1-Curative 1-NED Localized Low No Mastectomy No No Yes No None
66 6 1 8 Ductal Negative NEGATIVE NEGATIVE NEGATIVE 1-Yes 0 0 No 2-Palliative 5-Cancer_in_progression Metastatic High Yes None Yes Yes No Yes Liver
39 45 0 50 Mucinous Positive POSITIVE POSITIVE NEGATIVE 1-Yes 1 0 No 1-Curative 1-NED Localized Low No Lumpectomy No No No No None
53 19 1 25 Lobular Positive POSITIVE NEGATIVE NEGATIVE 1-Yes 0 0 Yes 1-Curative 5-Cancer_in_progression Regional High No Mastectomy No No No No Bone
48 31 0 37 Ductal Negative NEGATIVE POSITIVE NEGATIVE 1-Yes 0 1 Yes 1-Curative 1-NED Localized Low No Mastectomy Yes No No No None
62 14 1 18 Medullary Positive POSITIVE POSITIVE POSITIVE 1-Yes 0 1 Yes 1-Curative 5-Cancer_in_progression Regional High Yes Mastectomy No Yes No Yes Lung
50 28 0 34 Ductal Positive NEGATIVE NEGATIVE NEGATIVE 1-Yes 1 0 No 1-Curative 1-NED Localized Low No Lumpectomy No No No No None
43 40 0 46 Ductal Negative POSITIVE POSITIVE NEGATIVE 1-Yes 1 0 Yes 1-Curative 1-NED Localized Low No Lumpectomy Yes No No No None
58 22 1 29 Lobular Positive NEGATIVE NEGATIVE POSITIVE 1-Yes 0 1 No 1-Curative 5-Cancer_in_progression Metastatic High No Mastectomy No Yes Yes Yes Brain
;
run;
