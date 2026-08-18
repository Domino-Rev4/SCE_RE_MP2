/* Adapted from prod/adam/ADVS.sas (Domino-Rev4/SCE_RE_MP2)
 * Original purpose: Create ADaM ADVS by merging ADSL with SDTM.VS
 * Adaptation: SDTM.VS and ADaM.ADSL read from bundled mock data instead of
 * the repo's %include "/mnt/code/domino.sas" libname setup; the merge
 * logic is unmodified. */

data adam.advs;
	merge adam.adsl sdtm.vs (in = v);
		by usubjid;
	if v;
run;

proc print data = adam.advs noobs;
run;
