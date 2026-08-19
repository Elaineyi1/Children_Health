/* cap input rows for the captured run */
options obs=100;

/* Mock stand-in for a slice of file.nsch_2023e_topical (the real NSCH 2023
   topical data file, an external SAS dataset not distributed in the repo
   because of its size -- see repo README), shaped to the columns this
   bundle formats and prints. */
data work.nsch_2023e_topical;
	length FIPSST $2;
	input SC_SEX FAMILY_R BULLIED_R FOODSIT FIPSST $;
	datalines;
1 1 1 1 06
2 5 3 2 36
1 7 5 3 48
2 1 2 1 12
1 3 4 4 06
2 6 1 2 48
1 2 2 1 36
2 8 3 3 12
1 1 1 1 06
2 5 5 2 36
;
run;
