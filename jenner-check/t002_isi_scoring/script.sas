/* Mock data: Insomnia Severity Index scores for Compassion Project participants */
/* Substitutes for irsa.main (REDCap export) — same columns used in st02_isi.sas */
data work.main;
  input record_id $ redcap_event_name $ isi_total_score;
datalines;
001 d0_enrollment_arm_1 5
002 d0_enrollment_arm_1 12
003 d0_enrollment_arm_1 18
004 d0_enrollment_arm_1 24
005 d0_enrollment_arm_1 .
006 d0_enrollment_arm_2 7
007 d0_enrollment_arm_2 10
008 d0_enrollment_arm_2 16
009 d0_enrollment_arm_2 22
010 d0_enrollment_arm_1 3
;

/* Subset main dataset into smaller dataset */
data work.isi;
  set work.main;
  keep record_id redcap_event_name isi_total_score;
  where redcap_event_name = 'd0_enrollment_arm_1' OR redcap_event_name = 'd0_enrollment_arm_2';
run;

proc print data = work.isi;
run;

/* Guidelines for interpreting ISI scale results: total score of */
/* 0-7 mean "no clinically significant insomnia,"                */
/* 8-14 means "subthreshold insomnia,"                           */
/* 15-21 is "clinical insomnia (moderate severity),"             */
/* 22-28 means "clinical insomnia (severe)."                     */

/* Use IF-THEN statements to break isi_total_score into categories. */
data work.isi;
  set work.isi;
  IF isi_total_score = .                                        THEN isi_cat = "missing_value";
  ELSE IF isi_total_score >=0  AND isi_total_score <= 7         THEN isi_cat = "no_insomnia";
  ELSE IF isi_total_score >=8  AND isi_total_score <= 14        THEN isi_cat = "subthreshold_insomnia";
  ELSE IF isi_total_score >=15 AND isi_total_score <= 21        THEN isi_cat = "clin_insomnia_mod";
  ELSE IF isi_total_score >=22 AND isi_total_score <= 28        THEN isi_cat = "clin_insomnia_sev";
run;

proc print data=work.isi;
  title "ISI Categories";
run;

proc freq data=work.isi;
  tables isi_cat;
  title "Frequency of ISI Categories";
run;
