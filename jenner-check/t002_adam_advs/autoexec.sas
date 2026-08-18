/* cap input rows for the captured run */
options obs=100;

libname adam "%sysfunc(pathname(work))";
libname sdtm "%sysfunc(pathname(work))";

/* Mock ADaM.ADSL -- same CDISC Pilot Study (H2QMCLZZT / CDISC01) naming as
 * prod/adam/ADSL.sas would produce. */
data adam.adsl;
	length usubjid $11 actarm $20 sex $1;
	input usubjid $ actarm & $20. age sex $;
	datalines;
01-701-1015 Placebo              63 F
01-701-1023 Xanomeline Low Dose  64 M
01-701-1028 Xanomeline High Dose 71 F
01-701-1034 Placebo              68 M
;
run;

/* Mock SDTM.VS -- vital signs shaped for prod/tfl/t_vscat.sas downstream
 * (VSTESTCD in SYSBP/DIABP/PULSE, VISITNUM, VSSTRESN). vstest uses the &
 * (ampersand) informat, which reads until two consecutive blanks -- so a
 * double space separates the label from the trailing numeric value below,
 * same convention as adam.adsl's actarm column above. */
data sdtm.vs;
	length usubjid $11 vstestcd $8 vstest $24;
	input usubjid $ visitnum vstestcd $ vstest & $24. vsstresn;
	datalines;
01-701-1015 3 SYSBP Systolic Blood Pressure  128
01-701-1015 3 DIABP Diastolic Blood Pressure  82
01-701-1015 3 PULSE Pulse Rate  72
01-701-1023 3 SYSBP Systolic Blood Pressure  145
01-701-1023 3 DIABP Diastolic Blood Pressure  95
01-701-1023 3 PULSE Pulse Rate  88
01-701-1028 3 SYSBP Systolic Blood Pressure  118
01-701-1028 3 DIABP Diastolic Blood Pressure  76
01-701-1028 3 PULSE Pulse Rate  64
01-701-1034 3 SYSBP Systolic Blood Pressure  132
01-701-1034 3 DIABP Diastolic Blood Pressure  84
01-701-1034 3 PULSE Pulse Rate  70
;
run;
