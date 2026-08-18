/* cap input rows for the captured run */
options obs=100;

libname adam "%sysfunc(pathname(work))";
libname sdtm "%sysfunc(pathname(work))";

/* Mock SDTM.DM -- shape matches the CDISC Pilot Study (H2QMCLZZT / CDISC01)
 * fictional trial (public CDISC standard naming: Xanomeline/Placebo) that
 * this repo's programs are written against. Column set: what ADVS/ADAE/etc
 * downstream bundles need from ADSL (usubjid, actarm, age, sex). */
data sdtm.dm;
	length usubjid $11 actarm $20 sex $1;
	input usubjid $ actarm & $20. age sex $;
	datalines;
01-701-1015 Placebo              63 F
01-701-1023 Xanomeline Low Dose  64 M
01-701-1028 Xanomeline High Dose 71 F
01-701-1034 Placebo              68 M
01-701-1047 Xanomeline Low Dose  55 F
01-701-1097 Xanomeline High Dose 74 M
01-703-1086 Placebo              57 F
01-703-1096 Xanomeline Low Dose  76 M
01-703-1182 Xanomeline High Dose 69 F
01-703-1218 Placebo              81 M
01-703-1239 Xanomeline Low Dose  59 F
01-704-1266 Xanomeline High Dose 66 M
;
run;
