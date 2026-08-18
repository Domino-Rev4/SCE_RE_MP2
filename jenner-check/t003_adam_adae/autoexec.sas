/* cap input rows for the captured run */
options obs=100;

libname adam "%sysfunc(pathname(work))";
libname sdtm "%sysfunc(pathname(work))";

/* Mock ADaM.ADSL -- CDISC Pilot Study (H2QMCLZZT / CDISC01) naming. */
data adam.adsl;
	length usubjid $11 actarm $20;
	input usubjid $ actarm & $20.;
	datalines;
01-701-1015 Placebo
01-701-1023 Xanomeline Low Dose
01-701-1028 Xanomeline High Dose
;
run;

/* Mock SDTM.AE -- AESTDY drives the VISITNUM bucketing in ADAE.sas; AEREL
 * and AESOC/AEDECOD shaped for the downstream t_ae_rel.sas bundle too.
 * aedecod/aesoc use the & (ampersand) informat, which reads until two
 * consecutive blanks -- so a double space separates each label from the
 * next field below. */
data sdtm.ae;
	length usubjid $11 aedecod $30 aesoc $30 aerel $10;
	input usubjid $ aestdy aedecod & $30. aesoc & $30. aerel $;
	datalines;
01-701-1015 5   Headache             Nervous system disorders   PROBABLE
01-701-1015 20  Nausea               Gastrointestinal disorders  POSSIBLE
01-701-1023 8   Dizziness            Nervous system disorders   DEFINITE
01-701-1028 40  Diarrhoea            Gastrointestinal disorders  NONE
;
run;

/* Mock SDTM.EX -- exposure records keyed by usubjid/visitnum, matched to
 * the visitnum values the AESTDY buckets above produce (3 or 4). */
data sdtm.ex;
	length usubjid $11;
	input usubjid $ visitnum exdose;
	datalines;
01-701-1015 3 54
01-701-1015 4 54
01-701-1023 3 81
01-701-1028 4 81
;
run;
