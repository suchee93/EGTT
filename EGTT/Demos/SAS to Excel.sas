/* Uncomment to modify the EG Excel output */
/*ods excel(id=egxlssx) options(sheet_interval='none' sheet_name='Weight of Species');*/

/*Uncomment for cutom output */
/*%let dest=%sysfunc(getoption(work))/report.xlsx;*/
/*ods excel(id=custom) file="&dest." options(sheet_interval='none' sheet_name='Weight of Species');*/



TITLE1 "Average Fish Weight by Species";
FOOTNOTE;
ODS Graphics / width=768 height=600;
PROC GCHART DATA=sashelp.fish;
  HBAR3D Species /
    SUMVAR=Weight
    SHAPE=CYLINDER
    FRAME  TYPE=MEAN
    NOLEGEND
    DESCENDING
    COUTLINE=BLACK
    MAXIS=AXIS1
    RAXIS=AXIS2
    PATTERNID=MIDPOINT
  ;
RUN;

QUIT;

TITLE1 "Length Measurement by Fish Species";
FOOTNOTE;

PROC MEANS DATA=sashelp.fish
  FW=12
  PRINTALLTYPES
  CHARTYPE
  MAXDEC=2
  NWAY
  MEAN NONOBS;
  VAR Length1 Length2 Length3;
  CLASS Species /  ORDER=UNFORMATTED ASCENDING;
  OUTPUT   OUT=WORK.LENGTHMEASUREMENT(LABEL="Summary Statistics for SASHELP.FISH")

    MEAN()=

    / AUTONAME AUTOLABEL  WAYS INHERIT
  ;
RUN;


/* uncomment for custom output */
/* Note that PROC EXPORT does use SAS/ACCESS to PC Files */
/*ods excel(id=custom) close; */
/**/
/*Proc export data=sashelp.fish */
/*  outfile="&dest." */
/*  dbms=xlsx replace;*/
/*  sheet="Fish Data";*/
/*run;*/

      