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

/* Mock ADaM.ADSL -- CDISC Pilot Study (H2QMCLZZT / CDISC01) naming, shaped
 * for t_pop.sas's age-group cross-tab (needs usubjid/actarm/age/sex). */
data adam.adsl;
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

/* Mock METADATA.t_pop -- one row of display titles/footnotes, consumed by
 * the repo's own share/macros/tfl_metadata.sas macro (bundled alongside
 * this script), which turns every column into a macro variable via
 * call symput(vname(...)). Column set matches what t_pop.sas references:
 * DisplayName, DisplayTitle, Title1, Footer1-3. */
data metadata.t_pop;
	length DisplayName $40 DisplayTitle $60 Title1 $60 Footer1 $60 Footer2 $60 Footer3 $60;
	DisplayName = "Table 14.1.1";
	DisplayTitle = "Summary of Populations";
	Title1 = "All Randomized Subjects";
	Footer1 = "Source: ADSL";
	Footer2 = "Percentages are based on the number of subjects in each treatment group.";
	Footer3 = "";
	output;
run;
