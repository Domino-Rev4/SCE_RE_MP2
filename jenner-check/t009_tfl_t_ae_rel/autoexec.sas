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

/* Mock ADaM.ADSL -- CDISC Pilot Study (H2QMCLZZT / CDISC01) naming. A 7th
 * subject with no AE record is included so "subjects with at least one
 * TEAE" lands on a non-round percentage (6/7), keeping this bundle clear
 * of a separate, already-isolated Jenner PICTURE-format rounding edge
 * case at exact 100% values that is not this bundle's concern. */
data adam.adsl;
	length usubjid $11 actarm $20;
	input usubjid $ actarm & $20.;
	datalines;
01-701-1015 Placebo
01-701-1023 Xanomeline Low Dose
01-701-1028 Xanomeline High Dose
01-701-1034 Placebo
01-701-1047 Xanomeline Low Dose
01-701-1097 Xanomeline High Dose
01-703-1086 Placebo
;
run;

/* Mock ADaM.ADAE -- CDISC Pilot Study (H2QMCLZZT / CDISC01) naming, shaped
 * for t_ae_rel.sas's related/not-related cross-tab by SOC/PT (AEREL in
 * POSSIBLE/PROBABLE/DEFINITE maps to "Related"; anything else to "Not
 * Related"). Several subjects share SOC/PT so the SOC/PT frequency
 * ranking (PROC RANK) has more than one row to order. */
data adam.adae;
	length usubjid $11 actarm $20 aedecod $30 aesoc $30 aerel $10;
	input usubjid $ actarm & $20. aedecod & $30. aesoc & $30. aerel $;
	datalines;
01-701-1015 Placebo               Headache    Nervous system disorders    PROBABLE
01-701-1023 Xanomeline Low Dose   Headache    Nervous system disorders    POSSIBLE
01-701-1028 Xanomeline High Dose  Headache    Nervous system disorders    NONE
01-701-1034 Placebo               Nausea      Gastrointestinal disorders  NONE
01-701-1047 Xanomeline Low Dose   Nausea      Gastrointestinal disorders  DEFINITE
01-701-1097 Xanomeline High Dose  Dizziness   Nervous system disorders    PROBABLE
;
run;

/* Mock METADATA.t_ae_rel -- consumed by the repo's own
 * share/macros/tfl_metadata.sas macro (bundled alongside this script).
 * Column set matches what t_ae_rel.sas references: DisplayName,
 * DisplayTitle, Title1, Footer1-5. */
data metadata.t_ae_rel;
	length DisplayName $40 DisplayTitle $60 Title1 $60
	       Footer1 $60 Footer2 $60 Footer3 $60 Footer4 $60 Footer5 $60;
	DisplayName = "Table 14.4.1";
	DisplayTitle = "Treatment Emergent Adverse Events by Relatedness";
	Title1 = "Safety Population";
	Footer1 = "Source: ADAE";
	Footer2 = "TEAE = Treatment Emergent Adverse Event.";
	Footer3 = "SOC = System Organ Class, PT = Preferred Term.";
	Footer4 = "Related includes POSSIBLE, PROBABLE, and DEFINITE.";
	Footer5 = "";
	output;
run;
