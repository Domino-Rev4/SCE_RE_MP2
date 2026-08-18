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

/* Mock SDTM.CM -- concomitant medications. */
data sdtm.cm;
	length usubjid $11 cmtrt $30;
	input usubjid $ cmtrt & $30.;
	datalines;
01-701-1015 Paracetamol
01-701-1023 Lisinopril
01-701-1028 Metformin
;
run;
