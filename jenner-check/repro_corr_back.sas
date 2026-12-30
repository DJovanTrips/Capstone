/* Simulated rows with the capstone's variable names (80 rows). */
data nyccrash;
  call streaminit(581);
  do i = 1 to 80;
    NUMBER_OF_PERSONS_KILLED = rand('bernoulli', 0.15);
    DrivAtt = rand('bernoulli', 0.30);
    Back    = rand('bernoulli', 0.10);
    Lane    = rand('bernoulli', 0.10);
    output;
  end;
run;

title 'Before: WITH list as in 581NYCCrashes.sas (Baack)';
proc corr data=nyccrash pearson nosimple noprob plots=none;
  var NUMBER_OF_PERSONS_KILLED;
  with DrivAtt Back Baack Lane;
run;

title 'After: Baack changed to Back';
proc corr data=nyccrash pearson nosimple noprob plots=none;
  var NUMBER_OF_PERSONS_KILLED;
  with DrivAtt Back Lane;
run;
title;
