/* Adapted from prod/adam/ADMH.sas (Domino-Rev4/SCE_RE_MP2)
 * Original purpose: Create ADaM ADMH by merging ADSL with SDTM.MH
 * Adaptation: SDTM.MH and ADaM.ADSL read from bundled mock data instead of
 * the repo's %include "/mnt/code/domino.sas" libname setup; the merge
 * logic is unmodified. */

data adam.admh;
	merge adam.adsl sdtm.mh (in = mh);
	by usubjid;
	if mh;
run;

proc print data = adam.admh noobs;
run;
