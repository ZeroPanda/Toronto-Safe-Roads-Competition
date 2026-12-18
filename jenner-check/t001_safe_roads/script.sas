/* Sample rows standing in for KSI.csv (the original PROC IMPORT reads a
   local path). Column names match the original analysis. */
data KSI;
infile datalines dlm='|' dsd truncover;
length invage $10 injury $10 acclass $20 invtype $12 visibility $8 rdsfcond $6 vehtype $30 traffctl $20;
input invage $ injury $ acclass $ invtype $ visibility $ rdsfcond $ vehtype $ traffctl $ loccoord;
datalines;
25 to 29|Major|Fatal|Passenger|Rain|Icy|Motorcycle|Stop Sign|-79.3257
55 to 59|Fatal|Fatal|Cyclist|Rain|Icy|Bicycle|No Control|-79.2013
30 to 34|Major|Non-Fatal Injury|Cyclist|Rain|Icy|Bicycle|No Control|-79.3095
55 to 59|None|Fatal|Driver|Snow|Dry|Bicycle|Stop Sign|-79.4872
20 to 24|Minor|Non-Fatal Injury|Cyclist|Snow|Icy|Motorcycle|Stop Sign|-79.2636
25 to 29|None|Non-Fatal Injury|Cyclist|Clear|Wet|Automobile, Station Wagon|No Control|-79.4592
25 to 29|Minor|Fatal|Cyclist|Snow|Wet|Motorcycle|Stop Sign|-79.25
55 to 59|Minor|Non-Fatal Injury|Cyclist|Snow|Dry|Other|Stop Sign|-79.2253
20 to 24|Minor|Non-Fatal Injury|Passenger|Snow|Wet|Truck|Stop Sign|-79.3293
55 to 59|Major|Fatal|Pedestrian|Rain|Dry|Automobile, Station Wagon|Traffic Signal|-79.2438
30 to 34|Fatal|Fatal|Pedestrian|Clear|Wet|Bicycle|No Control|-79.4118
25 to 29|Fatal|Fatal|Driver|Snow|Icy|Automobile, Station Wagon|Traffic Signal|-79.2845
55 to 59|Major|Fatal|Pedestrian|Snow|Dry|Automobile, Station Wagon|Traffic Signal|-79.4978
20 to 24|Major|Non-Fatal Injury|Driver|Clear|Wet|Other|Stop Sign|-79.421
40 to 44|Fatal|Fatal|Pedestrian|Rain|Wet|Bicycle|Traffic Signal|-79.387
55 to 59|None|Fatal|Driver|Snow|Icy|Other|Traffic Signal|-79.3097
40 to 44|Major|Non-Fatal Injury|Pedestrian|Rain|Wet|Truck|Traffic Signal|-79.3355
20 to 24|None|Non-Fatal Injury|Pedestrian|Clear|Wet|Truck|Stop Sign|-79.3103
20 to 24|Minor|Fatal|Cyclist|Rain|Icy|Other|Stop Sign|-79.2879
55 to 59|None|Non-Fatal Injury|Driver|Snow|Dry|Automobile, Station Wagon|Traffic Signal|-79.4247
30 to 34|Minor|Non-Fatal Injury|Pedestrian|Clear|Wet|Bicycle|Traffic Signal|-79.2726
55 to 59|Minor|Fatal|Pedestrian|Rain|Dry|Automobile, Station Wagon|Stop Sign|-79.2949
25 to 29|Minor|Non-Fatal Injury|Passenger|Snow|Wet|Bicycle|Traffic Signal|-79.4438
25 to 29|Fatal|Fatal|Driver|Snow|Wet|Other|Stop Sign|-79.2499
30 to 34|Major|Fatal|Driver|Rain|Icy|Bicycle|Stop Sign|-79.3647
20 to 24|Fatal|Fatal|Driver|Snow|Dry|Other|Stop Sign|-79.4449
55 to 59|Minor|Non-Fatal Injury|Driver|Snow|Wet|Truck|No Control|-79.3736
55 to 59|Minor|Fatal|Cyclist|Rain|Icy|Motorcycle|Traffic Signal|-79.3741
30 to 34|Fatal|Fatal|Cyclist|Clear|Dry|Automobile, Station Wagon|Traffic Signal|-79.217
55 to 59|Major|Non-Fatal Injury|Cyclist|Snow|Icy|Bicycle|No Control|-79.2763
40 to 44|Major|Fatal|Pedestrian|Snow|Wet|Bicycle|No Control|-79.2426
25 to 29|Fatal|Fatal|Passenger|Clear|Dry|Truck|No Control|-79.231
30 to 34|Major|Non-Fatal Injury|Driver|Clear|Wet|Automobile, Station Wagon|No Control|-79.349
20 to 24|Fatal|Fatal|Cyclist|Clear|Icy|Automobile, Station Wagon|Traffic Signal|-79.4624
unknown|None|Non-Fatal Injury|Driver|Rain|Dry|Bicycle|No Control|-79.3396
20 to 24|Major|Non-Fatal Injury|Passenger|Rain|Dry|Automobile, Station Wagon|Traffic Signal|-79.3114
30 to 34|Fatal|Fatal|Pedestrian|Clear|Wet|Truck|Stop Sign|-79.3441
20 to 24|None|Non-Fatal Injury|Pedestrian|Clear|Dry|Bicycle|No Control|-79.4626
20 to 24|None|Non-Fatal Injury|Driver|Snow|Dry|Truck|Stop Sign|-79.353
20 to 24|Minor|Fatal|Driver|Rain|Wet|Motorcycle|Stop Sign|-79.4088
20 to 24|Fatal|Fatal|Driver|Clear|Dry|Automobile, Station Wagon|No Control|-79.3871
25 to 29|Major|Fatal|Driver|Clear|Dry|Automobile, Station Wagon|No Control|-79.3871
25 to 29|Fatal|Fatal|Pedestrian|Clear|Dry|Automobile, Station Wagon|No Control|-79.4012
55 to 59|Fatal|Fatal|Driver|Clear|Dry|Automobile, Station Wagon|No Control|-79.4012
55 to 59|Major|Fatal|Passenger|Clear|Dry|Automobile, Station Wagon|No Control|-79.3300
;
run;

/* Injuries with age distributin */ 
data  KSI;
set KSI;
where (invage <> 'unknown' AND injury <> '' and Injury <> 'None');
run;


title "No. of People injured vs. Age Group ";
proc sgplot data = KSI;
label Invage = 'Age Group';
format Invage;
vbar Invage /datalabel colorstat=freq dataskin=matte;
run;

/* Fatalities with age distributin */ 
data KSI;
set KSI;
where ACCLASS = 'Fatal';
run;

title " No. of Fatalities vs. Age Group ";
proc sgplot data = KSI;
label Invage = 'Age Group';
format Invage;
vbar Invage /datalabel colorstat=freq dataskin=matte;
run;

/* Involvment type of top 3 fatality age groups */
data KSI;
set KSI;
where (invage = "20 to 24") or (invage = "25 to 29") or  (invage = "55 to 59");
run;

title " Involvement type in a Fatality  ";
proc sgplot data = KSI;
label Invtype = 'Involvment type';
format Invtype;
vbar Invtype /datalabel categoryorder=respdesc fillattrs=(color=cx66A5A0) dataskin=matte;
run;


/* Analyzing the effect of visibility */
data KSI;
set KSI;
where (invtype = "Driver") or (invtype = "Passenger") or  (invtype = "Pedestrian");
run;

title " Analyzing the effect of visibility in Fatality  ";
proc sgplot data = KSI;
label visibility = 'Types of Visibility';
format visibility;
vbar visibility /datalabel categoryorder=respdesc fillattrs=(color=cx66A5B0) dataskin=matte;
run;

/* Analyzing the effect of raod conditions */


title " Analyzing the effect of raod conditions in Fatality  ";
proc sgplot data = KSI;
label rdsfcond = 'Involvment type';
format rdsfcond;
vbar rdsfcond /datalabel categoryorder=respdesc fillattrs=(color=cx66A5C0) dataskin=matte;
run;



/* Analyzing the effect of Vehicle type */
data KSI;
set KSI;
where (vehtype <> "") AND (vehtype <> "Other");
run;

title " Analyzing the effect of vehicle type in Fatality  ";
proc sgplot data = KSI;
label vehtype = 'Vehicle type';
format vehtype;
vbar vehtype /datalabel categoryorder=respdesc fillattrs=(color=cx66A5D0) dataskin=matte;
run;


/*Road Location on Fatality  */
data KSI;
set KSI;
where (vehtype = "Automobile, Station Wagon") AND (visibility = "Clear") and (rdsfcond = "Dry") and (traffctl = "No Control");
run;


title " Road Location on Fatality ";
proc sgplot data = KSI;
label loccoord = 'Vehicle type';
format loccoord;
vbar loccoord /datalabel categoryorder=respdesc fillattrs=(color=cx66A5E0) dataskin=matte;
run;

