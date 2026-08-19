/* Adapted from data/01-raw_data/nsch_2023_topical.sas (Elaineyi1/Children_Health).
   The original script defines ~460 PROC FORMAT value-label formats for the
   NSCH 2023 topical codebook but never applies them in the same file (the
   downstream R scripts under scripts/ do that after export). This bundle
   takes a representative slice of the original VALUE statements verbatim
   (BULLIED_R_LAB, FAMILY_R_LAB, FOODSIT_LAB, SC_SEX_LAB and the character
   format $FIPSST_LAB) and applies them with PROC FREQ / PROC PRINT against
   a small synthetic sample shaped like the survey responses, to exercise
   the formats end-to-end the way the codebook intends them to be used. */

proc format;
VALUE BULLIED_R_LAB 1="Never (in the past 12 months)"
2="1-2 times (in the past 12 months)"
3="1-2 times per month"
4="1-2 times per week"
5="Almost every day"
.M="No valid response"
.N="Not in universe"
.L="Logical skip"
.D="Suppressed for confidentiality";
VALUE FAMILY_R_LAB 1="Two biogical/adoptive parents, currently married"
2="Two biogical/adoptive parents, not currently married"
3="Two parents (at least one not biological/adoptive), currently married"
4="Two parents (at least one not biological/adoptive), not currently married"
5="Single mother"
6="Single father"
7="Grandparent household"
8="Other relation"
.M="No valid response"
.N="Not in universe"
.L="Logical skip"
.D="Suppressed for confidentiality";
VALUE FOODSIT_LAB 1="We could always afford to eat good nutritious meals."
2="We could always afford enough to eat but not always the kinds of food we should eat."
3="Sometimes we could not afford enough to eat."
4="Often we could not afford enough to eat."
.M="No valid response"
.N="Not in universe"
.L="Logical skip"
.D="Suppressed for confidentiality";
VALUE SC_SEX_LAB 1="Male"
2="Female"
.M="No valid response"
.N="Not in universe"
.L="Logical skip"
.D="Suppressed for confidentiality";
VALUE $FIPSST_LAB
06='California'
12='Florida'
36='New York'
48='Texas'
.M='No valid response'
.N='Not in universe'
.L='Logical skip'
.D='Suppressed for confidentiality';
run;

data topical_sample;
	length FIPSST $2;
	set work.nsch_2023e_topical;
	format BULLIED_R BULLIED_R_LAB.
	       FAMILY_R FAMILY_R_LAB.
	       FOODSIT FOODSIT_LAB.
	       SC_SEX SC_SEX_LAB.
	       FIPSST $FIPSST_LAB.;
run;

proc freq data=topical_sample;
	tables SC_SEX FAMILY_R BULLIED_R FOODSIT FIPSST / nocum;
run;

proc print data=topical_sample noobs;
	var FIPSST SC_SEX FAMILY_R BULLIED_R FOODSIT;
run;
