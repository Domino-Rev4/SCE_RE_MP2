/* cap input rows for the captured run */
options obs=100;

libname adam "%sysfunc(pathname(work))";
libname tfl "%sysfunc(pathname(work))";
libname metadata "%sysfunc(pathname(work))";

/* share/macros/tfl_metadata.sas, inlined unmodified (the runner submits a
 * single concatenated script, so %include of a sibling file isn't
 * available -- this is the repo's own macro reused as-is). */
%macro tfl_metadata();
	data metadata;
		set metadata.&__prog_name.;
	run;

	** create macro variables for all variable names;
	data _null_;
		set metadata;

		* numeric variables;
		array xxx{*} _numeric_;
		do i =1 to dim(xxx);
			call symput(vname(xxx[i]),xxx[i]);
		end;

		* character variables;
		array yyy{*} $ _character_;
		do i =1 to dim(yyy);
			call symput(vname(yyy[i]),yyy[i]);
		end;
	run;
%mend;

/* Mock ADaM.ADVS -- CDISC Pilot Study (H2QMCLZZT / CDISC01) naming, shaped
 * for t_vscat.sas's categorical high/low criteria (VISITNUM > 2, VSTESTCD
 * in SYSBP/DIABP/PULSE). Values deliberately span below-low, in-range, and
 * above-high for each parameter so both crit1cd branches exercise. vstest
 * uses the & (ampersand) informat, which reads until two consecutive
 * blanks -- so a double space separates the label from the trailing
 * numeric value, same convention as actarm above. */
data adam.advs;
	length usubjid $11 actarm $20 vstestcd $8 vstest $24;
	input usubjid $ actarm & $20. visitnum vstestcd $ vstest & $24. vsstresn;
	datalines;
01-701-1015 Placebo              3 SYSBP Systolic Blood Pressure  128
01-701-1015 Placebo              3 DIABP Diastolic Blood Pressure  82
01-701-1015 Placebo              3 PULSE Pulse Rate  72
01-701-1023 Xanomeline Low Dose  3 SYSBP Systolic Blood Pressure  150
01-701-1023 Xanomeline Low Dose  3 DIABP Diastolic Blood Pressure  95
01-701-1023 Xanomeline Low Dose  3 PULSE Pulse Rate  108
01-701-1028 Xanomeline High Dose 3 SYSBP Systolic Blood Pressure  84
01-701-1028 Xanomeline High Dose 3 DIABP Diastolic Blood Pressure  55
01-701-1028 Xanomeline High Dose 3 PULSE Pulse Rate  52
01-701-1034 Placebo              3 SYSBP Systolic Blood Pressure  132
01-701-1034 Placebo              3 DIABP Diastolic Blood Pressure  84
01-701-1034 Placebo              3 PULSE Pulse Rate  70
;
run;

/* Mock METADATA.t_vscat -- consumed by the repo's own
 * share/macros/tfl_metadata.sas macro (bundled alongside this script).
 * Column set matches what t_vscat.sas references: DisplayName,
 * DisplayTitle, Title1, Footer1-3. */
data metadata.t_vscat;
	length DisplayName $40 DisplayTitle $60 Title1 $60 Footer1 $60 Footer2 $60 Footer3 $60;
	DisplayName = "Table 14.3.1";
	DisplayTitle = "Categorical Summary of Vital Signs";
	Title1 = "Safety Population";
	Footer1 = "Source: ADVS";
	Footer2 = "High/Low criteria: SBP <90/>140 mmHg, DBP <60/>90 mmHg, Pulse <60/>100 beats/min.";
	Footer3 = "";
	output;
run;
