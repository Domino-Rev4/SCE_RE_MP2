/* Adapted from prod/adam/ADCM.sas (Domino-Rev4/SCE_RE_MP2)
 * Original purpose: Create ADaM ADCM by merging ADSL with SDTM.CM
 * Adaptation: SDTM.CM and ADaM.ADSL read from bundled mock data instead of
 * the repo's %include "/mnt/code/domino.sas" libname setup; the merge
 * logic is unmodified. */

data adam.adcm;
	merge adam.adsl sdtm.cm (in = cm);
	by usubjid;
	if cm;
run;

proc print data = adam.adcm noobs;
run;
