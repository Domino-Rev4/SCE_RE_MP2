/* cap input rows for the captured run */
options obs=100;

libname adam "%sysfunc(pathname(work))";
libname sdtm "%sysfunc(pathname(work))";

/* Mock ADaM.ADSL -- CDISC Pilot Study (H2QMCLZZT / CDISC01) naming. */
data adam.adsl;
	length usubjid $11 actarm $20;
	input usubjid $ actarm & $20.;
	datalines;
01-701-1015 Placebo
01-701-1023 Xanomeline Low Dose
01-701-1028 Xanomeline High Dose
;
run;

/* Mock SDTM.LB -- lab test results. */
data sdtm.lb;
	length usubjid $11 lbtestcd $8 lbtest $20;
	input usubjid $ lbtestcd $ lbtest & $20. lbstresn;
	datalines;
01-701-1015 ALT Alanine Aminotransferase 22
01-701-1015 AST Aspartate Aminotransferase 19
01-701-1023 ALT Alanine Aminotransferase 31
01-701-1023 AST Aspartate Aminotransferase 27
01-701-1028 ALT Alanine Aminotransferase 18
01-701-1028 AST Aspartate Aminotransferase 20
;
run;
