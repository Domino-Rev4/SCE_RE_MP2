/* Adapted from prod/adam/ADLB.sas (Domino-Rev4/SCE_RE_MP2)
 * Original purpose: Create ADaM ADLB by merging ADSL with SDTM.LB
 * Adaptation: SDTM.LB and ADaM.ADSL read from bundled mock data instead of
 * the repo's %include "/mnt/code/domino.sas" libname setup; the merge
 * logic is unmodified. */

data adam.adlb;
	merge adam.adsl sdtm.lb (in = lb);
	by usubjid;
	if lb;
run;

proc print data = adam.adlb noobs;
run;
