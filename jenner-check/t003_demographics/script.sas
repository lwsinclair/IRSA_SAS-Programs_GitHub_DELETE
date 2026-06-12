/* Mock data: Baseline demographics for Compassion Project pilot */
/* Substitutes for irsa.main (REDCap export) — columns used in st01_demographics_KC.sas */
/* race/sex/ethnicity coded as numeric per proc format in cr03_import_main_KC.sas */
data work.main;
  input record_id $ redcap_event_name $ age sex race ethnicity marital_status education;
datalines;
001 d0_enrollment_arm_1 34 1 3 2 1 6
002 d0_enrollment_arm_1 28 1 5 2 2 6
003 d0_enrollment_arm_1 41 2 5 2 1 6
004 d0_enrollment_arm_1 52 1 2 1 2 5
005 d0_enrollment_arm_1 29 1 3 2 2 6
006 d0_enrollment_arm_2 36 1 5 2 3 6
007 d0_enrollment_arm_2 45 2 3 2 1 4
008 d0_enrollment_arm_2 31 1 5 3 2 6
009 d0_enrollment_arm_2 27 1 7 2 2 6
010 d0_enrollment_arm_1 60 1 3 2 1 6
;

/* Apply variable labels consistent with cr03_import_main_KC.sas */
proc format;
  value sex_    1='Female' 2='Male' 3='Other';
  value race_   1='American Indian or Alaska Native' 2='Asian'
                3='Black or African American' 5='White' 7='Other';
  value ethn_   1='Hispanic or Latino' 2='Not Hispanic or Latino' 3='Declined';
run;

/* Subset for Table 1 variables */
data work.t1_sub;
  set work.main;
  keep record_id redcap_event_name age sex race ethnicity marital_status education;
  where redcap_event_name = 'd0_enrollment_arm_1' OR redcap_event_name = 'd0_enrollment_arm_2';
run;

/* Summary of continuous variables */
proc means data = work.t1_sub n nmiss mean std min max median;
  var age;
  title1 "Summary Statistics of Continuous Variables";
run;

/* Summary of categorical variables */
proc freq data = work.t1_sub;
  tables sex race ethnicity;
  format sex sex_. race race_. ethnicity ethn_.;
  title1 "Frequency Tables for Baseline Demographics";
run;

/* Table 1: Baseline Demographics */
title1 "Table 1: Baseline Demographics in Pilot Study";
title2 "Overall Frequency";
proc tabulate data=work.t1_sub;
  class sex;
  class race / MISSING;
  class ethnicity / MISSING;
  tables sex race ethnicity,
  (n colpctn all);
  label sex = 'Sex';
  label race = 'Race';
  label ethnicity = 'Ethnicity';
  format sex sex_. race race_. ethnicity ethn_.;
run;
