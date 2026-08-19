/* Adapted from data/01-raw_data/nsch_2023_topical.sas (Elaineyi1/Children_Health)
   Original script reads file.nsch_2023e_topical from an external libname
   (the 2023 National Survey of Children's Health topical data file, not
   redistributed in the repo because of its size -- see repo README) and
   assigns descriptive labels to ~460 survey variables.

   This bundle substitutes a small synthetic sample built from the columns
   the script actually labels, and keeps a representative subset of the
   original LABEL assignments verbatim (same variable names, same label
   text) so the DATA step logic is exercised for real. */

data topical;
	set work.nsch_2023e_topical;
	label
FPL_IF="Imputation Flag for FPL"
A1_GRADE_IF="Imputation Flag for A1_GRADE"
SC_HISPANIC_R_IF="Imputation Flag for SC_HISPANIC_R"
SC_RACE_R_IF="Imputation Flag for SC_RACE_R"
SC_SEX_IF="Imputation Flag for SC_SEX"
HHCOUNT_IF="Imputation Flag for HHCOUNT"
INSGAP="Health Insurance Coverage - Past 12 Months"
INSTYPE="Insurance Type (Revised)"
CURRINS="Health Insurance Coverage - Currently Covered"
BIRTHWT="Birth Weight Status"
MPC_YN="Metropolitan Principal City Status"
METRO_YN="Metropolitan Statistical Area Status"
BMICLASS="Body Mass Index, Percentile"
HOUSE_GEN="Parental Nativity"
FAMILY_R="Family Structure"
FAMCOUNT="Number of People That Are Family Members"
HHCOUNT="Number of People Living at Address"
A1_MENTHEALTH="Adult 1 - Mental or Emotional Health"
A1_PHYSHEALTH="Adult 1 - Physical Health"
A1_MARITAL="Adult 1 - Marital Status"
A1_AGE="Adult 1 - Age in Years"
A1_SEX="Adult 1 - Sex"
ACE7="Child Experienced - Victim of Violence"
ACE8="Child Experienced - Lived with Mentally Ill"
BULLIED_R="Bullied, Picked On, or Excluded by Others"
MAKEFRIEND="Difficulty Making or Keeping Friends"
FOODSIT="Food Situation In Household - Past 12 Months"
SC_AGE_YEARS="Age of Selected Child - In Years"
SC_SEX="Sex of Selected Child"
FIPSST="State FIPS Code"
	;
run;

proc contents data=topical varnum;
	ods select Variables;
run;

proc print data=topical label noobs;
	var SC_AGE_YEARS SC_SEX FIPSST BULLIED_R MAKEFRIEND FAMILY_R FOODSIT;
run;
