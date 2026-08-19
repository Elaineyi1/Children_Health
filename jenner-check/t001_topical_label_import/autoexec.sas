/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for file.nsch_2023e_topical (the real NSCH 2023 topical
   data file, an external SAS dataset not distributed in the repo because
   of its size -- see repo README). Columns match a subset of what the
   adapted script labels and prints below. */
data work.nsch_2023e_topical;
	length FIPSST $2;
	input FPL_IF A1_GRADE_IF SC_HISPANIC_R_IF SC_RACE_R_IF SC_SEX_IF HHCOUNT_IF
	      INSGAP INSTYPE CURRINS BIRTHWT MPC_YN METRO_YN BMICLASS
	      HOUSE_GEN FAMILY_R FAMCOUNT HHCOUNT
	      A1_MENTHEALTH A1_PHYSHEALTH A1_MARITAL A1_AGE A1_SEX
	      ACE7 ACE8 BULLIED_R MAKEFRIEND FOODSIT
	      SC_AGE_YEARS SC_SEX FIPSST $;
	datalines;
0 0 0 0 0 1 1 1 1 3 1 1 2 1 1 4 1 1 1 35 1 2 2 1 2 1 8 1 06
1 1 0 0 0 0 1 2 1 3 2 2 3 5 6 4 1 2 1 42 2 2 2 3 1 2 12 2 36
0 0 1 0 0 1 1 1 2 3 1 1 1 1 4 2 2 1 4 29 1 2 2 1 1 1 3 1 48
0 0 0 1 0 0 1 3 1 3 2 1 2 3 4 3 1 1 3 51 1 2 1 2 2 1 15 2 12
1 0 0 0 1 1 1 1 2 3 1 2 5 7 8 1 1 1 1 38 2 1 2 1 2 2 9 1 06
0 1 0 0 0 0 1 2 1 1 2 1 1 1 2 2 1 3 1 46 1 1 1 2 3 1 6 2 48
0 0 0 0 0 1 1 1 1 3 1 1 4 8 3 4 2 1 5 33 2 2 2 1 1 2 11 1 36
1 0 1 0 0 0 1 1 2 3 2 1 3 3 5 3 1 1 1 60 1 2 2 4 1 1 4 1 12
0 0 0 0 0 1 1 2 1 3 1 1 2 1 3 2 1 1 4 27 2 1 1 1 1 1 17 2 06
0 0 0 1 0 0 1 1 1 3 1 2 1 1 2 1 2 1 6 45 1 2 2 3 2 2 10 1 48
;
run;
