/* Adapted from prod/adam/ADAE.sas (Domino-Rev4/SCE_RE_MP2)
 * Original purpose: Create ADaM ADAE by merging ADSL, SDTM.AE, and SDTM.EX,
 * deriving VISITNUM from AESTDY.
 * Adaptation: ADaM.ADSL, SDTM.AE, SDTM.EX read from bundled mock data
 * instead of the repo's %include "/mnt/code/domino.sas" libname setup; the
 * merge/derivation logic is unmodified. */

data adae;
	merge adam.adsl sdtm.ae (in = ae);
		by usubjid;
	if ae;
	if 1 <= aestdy < 13 then visitnum = 3;
	else if 13 <= aestdy < 161 then visitnum = 4;
	else if 162 <= aestdy then visitnum = 12;
run;

proc sort data = adae out = adae_s;
	by usubjid visitnum;
run;

data adam.adae;
	merge adae_s (in = ae) sdtm.ex;
	by usubjid visitnum;
	if ae;
run;

proc print data = adam.adae noobs;
run;
