/* Adapted from prod/adam/ADSL.sas (Domino-Rev4/SCE_RE_MP2)
 * Original purpose: Create ADaM ADSL dummy dataset from SDTM.DM
 * Adaptation: SDTM.DM read from the bundled mock data below instead of the
 * repo's %include "/mnt/code/domino.sas" libname setup; the derivation
 * logic (a straight `set`) is unmodified. */

data adam.adsl;
	set sdtm.dm;
run;

proc print data = adam.adsl noobs;
run;
