* Encoding: UTF-8.
* Encoding: .
* Encoding: .

*** Tatya 071: Aveilut and Churban vs Mikdash and Geulah ***


SAVE OUTFILE='C:\Users\Adina Bankier-Karp\OneDrive\Documents\2 Work\1 Independent Research\2025 Haredi research Nechumi\Data\tatya_071_2 clean file.sav'
  /COMPRESSED.


** data cleaning and variable construction **

RENAME VARIABLES (Q8_1 = hurban_3week).
    VARIABLE LABELS hurban_3week 'Hurban: During Three Weeks, I feel a sense of mourning for the Hurban'.

RENAME VARIABLES (Q8_2 = hurban_yearly).
    VARIABLE LABELS hurban_yearly 'Hurban: Throughout the year, I feel a sense of mourning for the Hurban'.


RENAME VARIABLES (Q32_1 = mourn_personal).
    VARIABLE LABELS mourn_personal 'Mourning the hurban is about - Personal troubles'.
    
RENAME VARIABLES (Q32_2 = mourn_generation).
    VARIABLE LABELS mourn_generation 'Mourning the hurban is about - The troubles of the generation'.

RENAME VARIABLES (Q32_3 = mourn_distance).
    VARIABLE LABELS mourn_distance 'Mourning the hurban is about - Distancing of Jews from Torah and mitzvot'.

RENAME VARIABLES (Q32_4 = mourn_malkhut).
    VARIABLE LABELS mourn_malkhut 'Mourning the hurban is about - The absence of Malchut Shamayim in the world'.

RENAME VARIABLES (Q33 = hurban_other).
    VARIABLE LABELS hurban_other 'Do you think there is anything else that makes people mourn the Hurban?'.



*note: fault in these vars, not restricted to 2 max responses, cannot differentiate between  top and second top.
RENAME VARIABLES (Q39_1 = top1_personal).
    VARIABLE LABELS top1_personal 'Mourning the Hurban is about: (Top 2) Personal troubles'.

RENAME VARIABLES (Q39_2 = top1_generation). 
    VARIABLE LABELS top1_generation 'Mourning the Hurban is about: (Top 2) Generational troubles'.

RENAME VARIABLES (Q39_3 = top1_distance).
    VARIABLE LABELS top1_distance 'Mourning the Hurban is about: (Top 2) Distancing of Jews from Torah and mitzvot'.

RENAME VARIABLES (Q39_4 = top1_malkhut).
    VARIABLE LABELS top1_malkhut 'Mourning the Hurban is about: (Top 2) The absence of Malchut Shamayim in the world'.



RENAME VARIABLES (Q37_1 = diffgen_earning).
    VARIABLE LABELS diffgen_earning 'Challenge for generation - Difficulty in earning a living'.

RENAME VARIABLES (Q37_2 = diffgen_children).
    VARIABLE LABELS diffgen_children 'Challenge for generation - Difficulty in raising children'.

RENAME VARIABLES (Q37_3 = diffgen_peace).
    VARIABLE LABELS diffgen_peace 'Challenge for generation - Difficulty in maintaining peace at home'.

RENAME VARIABLES (Q37_4 = diffgen_shiddukh).
VARIABLE LABELS diffgen_shiddukh 'Challenge for generation - Difficulty in shiddukhim'.

RENAME VARIABLES (Q37_5 = diffgen_spiritual).
    VARIABLE LABELS diffgen_spiritual 'Challenge for generation - Spiritual difficulty'.

RENAME VARIABLES (Q37_6 = diffgen_mental).
    VARIABLE LABELS diffgen_mental 'Challenge for generation - Emotional and mental challenges'.
    
COMPUTE diffgen_scale = SUM(diffgen_earning, diffgen_children, diffgen_peace, diffgen_shiddukh, diffgen_spiritual, diffgen_mental).
    VARIABLE LABELS  diffgen_scale 'Challenges for generation scale'.



RENAME VARIABLES (Q38_1 = diffself_earning).
    VARIABLE LABELS diffself_earning 'Challenges for self - Difficulty in earning a living'.

RENAME VARIABLES (Q38_2 = diffself_children).
    VARIABLE LABELS diffself_children 'Challenges for self - Difficulty in raising children'.

RENAME VARIABLES (Q38_3 = diffself_peace).
    VARIABLE LABELS diffself_peace 'Challenges for self - Difficulty in maintaining peace at home'.

RENAME VARIABLES (Q38_4 = diffself_shiddukh).
    VARIABLE LABELS diffself_shiddukh 'Challenges for self - Difficulty in shiddukhim'.

RENAME VARIABLES (Q38_5 = diffself_spiritual).
    VARIABLE LABELS diffself_spiritual 'Challenges for self - Spiritual difficulty'.

RENAME VARIABLES (Q38_6 = diffself_mental).
    VARIABLE LABELS diffself_mental 'Challenges for self - Emotional and mental struggles'.

COMPUTE diffself_scale = SUM(diffself_earning, diffself_children, diffself_peace, diffself_shiddukh, diffself_spiritual, diffself_mental).
    VARIABLE LABELS  diffself_scale 'Challenges for self scale'.
EXECUTE.

    

RENAME VARIABLES (Q6_1 = do_shoah).
    VARIABLE LABELS do_shoah 'Usually do on Tisha BAv? - Read Holocaust stories'.

RENAME VARIABLES (Q6_2 = do_studymidrash).
    VARIABLE LABELS do_studymidrash 'Usually do on Tisha BAv? - Study Midrashim about Hurban'.

RENAME VARIABLES (Q6_3 = do_readeicha).
    VARIABLE LABELS do_readeicha 'Usually do on Tisha BAv? - Read Eicha'.

RENAME VARIABLES (Q6_4 = do_learneicha).
    VARIABLE LABELS do_learneicha 'Usually do on Tisha BAv? - Study the Eicha with commentaries'.

RENAME VARIABLES (Q6_5 = do_rest).
    VARIABLE LABELS do_rest 'Usually do on Tisha BAv? - Mostly rest'.

RENAME VARIABLES (Q6_6 = do_studyjob).
    VARIABLE LABELS do_studyjob 'Usually do on Tisha BAv? - Study the Book of Job'.

RENAME VARIABLES (Q6_7 = do_kotel).
    VARIABLE LABELS do_kotel 'Usually do on Tisha BAv? - Go to the Kotel'.


RENAME VARIABLES (Q7 = do_other).
    VARIABLE LABELS do_other 'Is there anything else unique that you do on Tisha BAv?'.


RECODE Q30 (1=2) (2=3) (3=1) (4=SYSMIS) INTO mikdash3.
    VARIABLE LABELS mikdash3 'How do you expect the Temple to be built - heaven (Rashi) or man (Rambam)?'.
     VALUE LABELS mikdash3
    1 "I have not thought about it"
    2 "I expect it will descend, already constructed in fire, from heaven"
    3 "I expect Jews will build it".
    EXECUTE.

RENAME VARIABLES (Q30_4_TEXT = mikdash3_other).
    VARIABLE LABELS mikdash3_other 'How do you expect the Temple to be built - other'.


RENAME VARIABLES (Q40_1 = expect_torah).
    VARIABLE LABELS expect_torah 'Expectation for redemption - We may engage in Torah and mitzvot without interruption'.

RENAME VARIABLES (Q40_2 = expect_malkhut).
    VARIABLE LABELS expect_malkhut 'Expectation for redemption - Malkhut Shamayim will grow in the world'.

RENAME VARIABLES (Q40_3 = expect_peace).
    VARIABLE LABELS expect_peace 'Expectation for redemption - Peace will increase in the world'.

RENAME VARIABLES (Q40_4 = expect_mytrouble).
    VARIABLE LABELS expect_mytrouble 'Expectation for redemption - Personal troubles will cease'.

RENAME VARIABLES (Q40_5 = expect_worldtrouble).
    VARIABLE LABELS expect_worldtrouble 'Expectation for redemption - All troubles in the world will cease'.    


COMPUTE expect_scale = SUM(expect_torah, expect_malkhut, expect_peace, expect_mytrouble, expect_worldtrouble).
    VARIABLE LABELS  expect_scale 'Expectations for redemption scale'.
    EXECUTE.


RENAME VARIABLES (Q35 = expect_other).
    VARIABLE LABELS expect_other 'Expectation for redemption - other'.


RENAME VARIABLES (Q34_1 = top2_torah).
    VARIABLE LABELS top2_torah 'Expectation for redemption - We may engage in Torah and mitzvot without interruption'.

RENAME VARIABLES (Q34_2 = top2_malkhut).
    VARIABLE LABELS top2_malkhut  'Expectation for redemption - Malkhut Shamayim will grow in the world'.

RENAME VARIABLES (Q34_3 = top2_peace).
    VARIABLE LABELS top2_peace 'Expectation for redemption - Peace will increase in the world'.

RENAME VARIABLES (Q34_4 = top2_mytrouble).
    VARIABLE LABELS top2_mytrouble 'Expectation for redemption - Personal troubles will cease'.

RENAME VARIABLES (Q34_5 = top2_worldtrouble).
    VARIABLE LABELS top2_worldtrouble 'Expectation for redemption - All troubles in the world will cease'.    


RECODE Q36 (1 THRU 3=1) (4=2) (6=3) ( 5, 7=SYSMIS) INTO state.
    VARIABLE LABELS state 'How do you perceive the State of Israel?'.
    VALUE LABELS state
    1 "Exile - among Jews, continued or intensified"
    2 "The end of the exile"
    3 "The beginning of the redemption" .
    EXECUTE.
    
RENAME VARIABLES (Q36_7_TEXT = state_other).
    VARIABLE LABELS state_other 'How do you perceive the State of Israel - other'.



RENAME VARIABLES (Q13 = respsex).
    VARIABLE LABELS respsex 'Repondent sex'.

RENAME VARIABLES (Q14_1 = respage).
    VARIABLE LABELS respage 'Respondent age'.
*note: need constructed variables?

* Will need to remove the 27 minors whose parents did not approve of their participation.
RENAME VARIABLES (Q53 = permit_minor).
    VARIABLE LABELS permit_minor 'Minor do/not receive consent to participate'.


RENAME VARIABLES (Q17_1 = halakha_axis).
    VARIABLE LABELS halakha_axis 'Self-described place on axis of halakhic conservatism'.

RENAME VARIABLES (Q18_1 = hashkafa_axis).
    VARIABLE LABELS hashkafa_axis 'Self-described place on axis of hashkafic conservatism'.

RENAME VARIABLES (Q19 = migzar1).
     VARIABLE LABELS migzar1 'To which migzar (sector) do you belong?'.

RENAME VARIABLES (Q54 = migzar2).
    VARIABLE LABELS migzar2 'Migzar - Additional options'.

RENAME VARIABLES (Q54_8_TEXT = migzar_other).
    VARIABLE LABELS migzar_other  'Migzar - Other'.


RENAME VARIABLES (Q20 = location).
    VARIABLE LABELS location 'Where do you live?'.


RENAME VARIABLES (Q21 = income).
    VARIABLE LABELS income 'The average income for an ultra-Orthodox household is 13,160 NIS. What is your households income level?'.

RENAME VARIABLES (Q22_1 = employee).
    VARIABLE LABELS employee 'Occupation - Employee'.

RENAME VARIABLES (Q22_2 = self_employed).
    VARIABLE LABELS self_employed 'Occupation - Self-employed'.

RENAME VARIABLES (Q22_3 = avrech).
    VARIABLE LABELS avrech 'Occupation - Avrech'.

RENAME VARIABLES (Q22_4 = student).
    VARIABLE LABELS student 'Occupation - Student'.

RENAME VARIABLES (Q22_5 = retired).
    VARIABLE LABELS retired 'Occupation - Retired'.

RENAME VARIABLES (Q22_6 = unemployed).
    VARIABLE LABELS unemployed 'Occupation - Unemployed'.

RENAME VARIABLES (Q22_7 = yeshiva_student).
    VARIABLE LABELS yeshiva_student 'Occupation - Yeshiva student'.

RENAME VARIABLES (Q22_8 = talmud_torah).
    VARIABLE LABELS talmud_torah 'Occupation - Studying in a Talmud Torah'.

RENAME VARIABLES (Q22_9 = soldier).
    VARIABLE LABELS soldier 'Occupation - Soldier'.

RENAME VARIABLES (Q22_10 = civilian_service).
    VARIABLE LABELS civilian_service 'Occupation - Civilian service'.

**Constructed occupation variable to measure societal immersiveness: 
    Level 1 (Least immersed) = Avrech, Yeshiva student, Studying in a Talmud Torah
    Level 2 = Retired, Unemployed, General student
    Level 3 = Employee, Self-employed
    Level 4 (Most immersed) = Soldier, Civilian service.
 
COMPUTE occupation_m = $SYSMIS.
    IF (avrech = 1 OR yeshiva_student = 1 OR talmud_torah = 1 OR student = 1) occupation_m = 1.  
    IF (retired = 1 OR unemployed = 1) occupation_m = 2.  
    IF (employee = 1 OR self_employed = 1) occupation_m = 3.  
    IF (soldier = 1 OR civilian_service = 1) occupation_m = 4.  
    VARIABLE LABELS occupation_m 'Occupation by immersiveness in society (males)'.
EXECUTE.


RENAME VARIABLES (Q55_1 = employeef).
    VARIABLE LABELS employeef 'Occupation - Employee'.

RENAME VARIABLES (Q55_2 = self_employedf).
    VARIABLE LABELS self_employedf 'Occupation - Self-employed'.

RENAME VARIABLES (Q55_3 = studentf).
    VARIABLE LABELS studentf 'Occupation - Student'.

RENAME VARIABLES (Q55_4 = retiredf).
    VARIABLE LABELS retiredf 'Occupation - Retired'.

RENAME VARIABLES (Q55_5 = seminaryf).
    VARIABLE LABELS seminaryf 'Occupation - Seminary or Ulpana student'.

RENAME VARIABLES (Q55_6 = not_workingf).
    VARIABLE LABELS not_workingf 'Occupation - Not working'.

RENAME VARIABLES  (Q55_7 = atschoolf).
    VARIABLE LABELS atschoolf 'Occupation - Student'.

RENAME VARIABLES (Q55_8 = national_service).
    VARIABLE LABELS national_service 'Occupation - National service'.

*Same constructed variable as above for males.

COMPUTE occupation_f = $SYSMIS.
    IF (seminaryf = 1 OR atschoolf = 1 OR studentf = 1) occupation_f = 1.  
    IF (retiredf = 1 OR not_workingf = 1) occupation_f = 2.  
    IF (employeef = 1 OR self_employedf = 1) occupation_f = 3.  
    IF (national_service = 1) occupation_f = 4.  
    VARIABLE LABELS occupation_f 'Occupation by immersiveness in society (females)'.
EXECUTE.


* Now combine both occupation variables into a single one.

COMPUTE occupation = $SYSMIS.
    IF (NOT MISSING(occupation_m)) occupation = occupation_m.
    IF (NOT MISSING(occupation_f)) occupation = occupation_f.
    VARIABLE LABELS occupation 'Occupation by immersiveness in society (mf combined)'.
    VALUE LABELS occupation
    1 "Least immersed (Yeshiva/Seminary/Religious study/Students)"
    2 "Moderately immersed (Retired/Unemployed)"
    3 "More immersed (Employed/Self-employed)"
    4 "Most immersed (Soldier/National Service)".
    EXECUTE.


RENAME VARIABLES (Q23_1 = polview).
    VARIABLE LABELS polview 'Political position'.


RENAME VARIABLES (Q30.0 = openended).
    VARIABLE LABELS openended 'Open-ended responses'.




DELETE VARIABLES
StartDate
EndDate
Status
IPAddress
Progress
Duration__in_seconds_
Finished
RecordedDate
RecipientLastName
RecipientFirstName
RecipientEmail
ExternalReference
LocationLatitude
LocationLongitude
DistributionChannel
UserLanguage
top1_personal
top1_generation
top1_distance
top1_malkhut
hurban_other
mikdash3_other
top2_torah
top2_malkhut
top2_peace
top2_mytrouble
top2_worldtrouble
expect_other
state_other
migzar_other
self_employed
avrech
student
retired
unemployed
yeshiva_student
talmud_torah
soldier
civilian_service
employeef
self_employedf
studentf
retiredf
seminaryf
not_workingf
atschoolf
national_service
openended
a12
group
occupation_m
occupation_f.


SAVE OUTFILE='C:\Users\Adina Bankier-Karp\OneDrive\Documents\2 Work\1 Independent Research\2025 Haredi research Nechumi\Data\tatya_071_2 clean file.sav'
  /COMPRESSED.



DELETE VARIABLES hurban_3week
hurban_yearly
mourn_personal
mourn_generation
mourn_distance
mourn_malkhut
diffgen_earning
diffgen_children
diffgen_peace
diffgen_shiddukh
diffgen_spiritual
diffgen_mental
diffgen_scale
diffself_earning
diffself_children
diffself_peace
diffself_shiddukh
do_shoah
do_studymidrash
do_readeicha
do_learneicha
do_rest
do_studyjob
do_kotel
do_other
Q30
expect_torah
expect_malkhut
expect_peace
expect_mytrouble
expect_worldtrouble
employee
Q36.




SAVE OUTFILE='C:\Users\Adina Bankier-Karp\OneDrive\Documents\2 Work\1 Independent Research\2025 Haredi research Nechumi\Data\tatya_071_2 clean file.sav'
  /COMPRESSED.
EXECUTE.

*delete respondents under 18.
SELECT IF respage >= 18.
EXECUTE.

*delete "migzar2" people.
 DELETE VARIABLES migzar2.   

RECODE migzar1 (6 = SYSMIS).
EXECUTE.



DATASET ACTIVATE DataSet1.
DESCRIPTIVES VARIABLES=respage respsex halakha_axis hashkafa_axis occupation income polview 
    diffself_spiritual diffself_mental diffself_scale permit_minor migzar1 location 
    expect_scale mikdash3 state
  /STATISTICS=MEAN STDDEV MIN MAX.
EXECUTE.



