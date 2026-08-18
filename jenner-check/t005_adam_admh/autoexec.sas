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

/* Mock SDTM.MH -- medical history terms. */
data sdtm.mh;
	length usubjid $11 mhterm $30 mhbodsys $30;
	input usubjid $ mhterm & $30. mhbodsys & $30.;
	datalines;
01-701-1015 Hypertension        Cardiac disorders
01-701-1023 Type 2 diabetes     Endocrine disorders
01-701-1028 Osteoarthritis      Musculoskeletal disorders
;
run;
