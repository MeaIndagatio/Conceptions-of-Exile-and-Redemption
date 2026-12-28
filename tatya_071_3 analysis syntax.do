
***** Churban and Galut, Medina and Geulah in the eyes of Israeli Haredim *****




**# Import data file

import spss using "C:\Users\Adina Bankier-Karp\OneDrive\Documents\2 Work\1 Independent Research\2026 Israeli Haredi paper Nechumi\Data\tatya_071_2 clean file.sav", clear


save "C:\Users\Adina Bankier-Karp\OneDrive\Documents\2 Work\1 Independent Research\2026 Israeli Haredi paper Nechumi\Data\tatya_071_3 analysis.dta", replace





**# Prepare data for analysis

ren ResponseId respid

ren mikdash3 mikdash
tab mikdash, mi 			
	
ren state medina
tab medina, mi

tab respage, mi				

la def respsex 1 "male" 2 "female"
la val respsex respsex
tab respsex, mi				

recode income (1=5 "Well above average") (2=4 "Above average") (3=3 "Around average") (4=2 "Below average") (5=1 "Well below average") (6=.), gen(respincome)
la var respincome "Average income"
tab respincome, mi				// 6% missing
drop income

tab occupation, mi 			

ren halakha_axis halakha
recode halakha (1=7 "Not at all strict in my compliance") (2=6) (3=5) (4=4) (5=3) (6=2) (7=1 "Compliant to a extremely high level"), gen(halakha_axis)
la var halakha_axis "Halakhic conservatism axis"
tab halakha_axis
	
recode hashkafa_axis (1=1 "Very conservative") (2=2) (3=3) (4=4) (5=5) (6=6) (7=7 "Very open and modern"), gen(norm_axis)
la var norm_axis "Self-described compliance with Haredi norms" 
tab hashkafa_axis norm_axis, mi
tab norm_axis, mi
	
recode polview (1/3=1 "right") (4=2 "center") (5/7=3 "left") (8=.), gen(polview3cat)
la var polview3cat "Political position"
order polview3cat, after(polview)
drop polview
tab polview, mi 			// 7% missing

recode migzar1 (1=1 "Hasidic") (2=3 "Sefardic") (3=2 "Lithuanian") (4=4 "Chabad") (5=5 "Hardal"), gen(migzar)
la var migzar "To which migzar/sector do you belong?"
tab migzar, mi 			// 15% missing

tab diffself_scale, mi		
tab diffself_spiritual, mi	
tab diffself_mental, mi		
tab expect_scale, mi 		// 53% missing
drop expect_scale


drop permit_minor

order respid mikdash medina respage respsex respincome occupation halakha_axis norm_axis polview3cat migzar diffself_scale diffself_mental diffself_spiritual, first 




**# Data checks


** 1. Descriptive statistics (second syntax line generates a Word doc)

estpost summarize mikdash medina respage respsex respincome occupation halakha_axis norm_axis polview3cat migzar
esttab ., cells("mean(fmt(2)) sd(fmt(2)) min(fmt(2)) max(fmt(2)) count") ///
         label nonumber nomtitle


esttab using descriptives.rtf, replace ///
    cells("mean(fmt(2)) sd(fmt(2)) min(fmt(2)) max(fmt(2)) count") ///
    label nonumber nomtitle

	
** 2.  DV × IV (categorical): Chi-square tests for association 

  //all vars have sig r/s w/ mikdash
foreach x of varlist respsex respincome occupation halakha_axis norm_axis polview3cat migzar {
	tab mikdash `x', chi2
}

  // all vars sig have sig r/s w/ medina exc sex and occupation 
foreach x of varlist respsex respincome occupation halakha_axis norm_axis polview3cat migzar {
	tab medina `x', chi2
}


** 3.  DV × IV (continuous, e.g. age): Compare means (ANOVA or Kruskal–Wallis).

  // sig dif by age F(2, 1574) = 3.96, p = 0.0193
oneway respage mikdash

  // sig diff by age F(2, 1448) = 6.28, p = 0.0019
oneway respage medina



/*  If a reviewer requires a robustness check - here's the syntax


** 4. Robustness check - Nonparametric test (Kruskal–Wallis)

kwallis respage, by(mikdash)
kwallis respage, by(medina)


** 5. Pairwise Wilcoxon rank-sum tests, with Bonferroni & Holm adjustments

tempname P
postfile `P' str20 comparison double p using _pairs_mikdash.dta, replace

levelsof mikdash, local(gs)
local m : word count `gs'        // number of groups
local M = (`m'*(`m'-1))/2        // number of pairwise tests

forvalues i = 1/`= `m'-1' {
    local gi : word `i' of `gs'
    forvalues j = `= `i'+1' / `m' {
        local gj : word `j' of `gs'
        quietly ranksum respage if inlist(mikdash, `gi', `gj'), by(mikdash)
        local p = r(p)           // two-sided p-value from ranksum
        post `P' ("`gi' vs `gj'") (`p')
    }
}
postclose `P'

use _pairs_mikdash.dta, clear
gen p_bonf = min(p*`M', 1)


** 6. Holm–Bonferroni (step-down)
gsort +p
gen k = _N - _n + 1
gen p_holm = min(p*k, 1)
replace p_holm = max(p_holm, p_holm[_n-1]) if _n>1   // enforce monotonicity
sort comparison
list, noobs sepby(comparison)

  +------------------------------------------------+
  | compar~n           p     p_bonf   k     p_holm |
  |------------------------------------------------|
  |   1 vs 2   .24663698    .739911   1    .246637 |
  |------------------------------------------------|
  |   1 vs 3   .00406472   .0121941   3   .0121941 |
  |------------------------------------------------|
  |   2 vs 3   .00469863   .0140959   2   .0121941 |
  +------------------------------------------------+

A Kruskal–Wallis test indicated significant age differences across Temple-conception groups (χ²(2)=10.6, p=0.005). Pairwise Wilcoxon rank-sum tests with Holm–Bonferroni correction revealed that respondents who expected Jews would build the Temple were significantly younger than those who had not thought about it (p_adj=0.012) and those who expected it would descend from heaven (p_adj=0.012). No significant difference was found between the latter two groups (p_adj=0.25).

*/




**# Hypotheses

/*
H1 (Age). Younger respondents will be more likely to endorse the most open conceptions of the Temple ("Jews will build it") and of the State of Israel ("Beginning of the Redemption"), compared with older respondents.

H2 (Sex). Gender differences will be evident for Temple conceptions, with men and women differing in their likelihood of endorsing particular views, but will not significantly predict State of Israel conceptions.

H3 (Occupation). Degree of occupational immersion will be associated with Temple conceptions (those in full-time religious study differing from those in employment or national service), but not with State of Israel conceptions.

H4 (Income). Higher income will be associated with more open and modern conceptions of both the Temple and the State of Israel.

H5 (Halakhic conservatism). Stricter halakhic orientations will predict more traditional conceptions (e.g., Exile among Jews, Temple descending from Heaven), while less strict orientations will predict more open conceptions (Redemption, Temple built by Jews).

H6 (Normative conservatism). Higher normative conservatism will predict more traditional conceptions, while more open normative orientations will predict modernist conceptions of both the Temple and the State of Israel.

H7 (Political outlook). Right-leaning respondents will be more likely to endorse traditional conceptions, while centrist and left-leaning respondents will be more likely to endorse open conceptions of both the Temple and the State of Israel.

H8 (Sector). Religious sector (migzar) will strongly structure conceptions of both the Temple and the State of Israel, with substantial differences across Hardal, Chabad, Sephardic, Lithuanian, and Hasidic respondents.

*/




	
	log using "C:\Users\Adina Bankier-Karp\OneDrive\Documents\2 Work\1 Independent Research\2026 Israeli Haredi paper Nechumi\Data\tatya_071_3 MLR analysis Mikdash.smcl", replace

	
	*Mlogit 1 Conceptions of Mikdash - "descend from Heaven" as base cat - v3
	mlogit mikdash respage i.respsex ib1.respincome, baseoutcome(2)	
	mlogit mikdash respage i.respsex ib1.respincome ib1.occupation norm_axis, baseoutcome(2)
	mlogit mikdash respage i.respsex ib1.respincome ib1.occupation norm_axis migzar halakha_axis polview3cat, baseoutcome(2)
	
	log close
	

	
	/* Conceptions of State --likelihood of thinking the we're in galut, not geula
	
	Proposed "Model Construction" paragraph (Methods section)

To examine the predictors of respondents' theological conceptions of the Temple and the State of Israel, we estimated a series of three nested models. 

Model 1 included only basic demographic controls—age, sex, and income—capturing generational location, gendered exposure to religious teaching, and socioeconomic position. 

Model 2 added measures of social and normative embeddedness: occupational immersion (ranging from full-time religious study through employment to national service) and normative conservatism (spanning very traditional to more open, modern orientations). These variables capture the extent to which respondents' daily lives are insulated within ultra-Orthodox frameworks versus integrated into wider Israeli society. 

Model 3 introduced deeper markers of religious-ideological identity: sectoral affiliation (Hasidic, Lithuanian, Sephardic, Chabad, Hardal), halakhic conservatism (strictness of religious practice), and political outlook (right, center, left). This final model therefore assesses whether communal belonging and ideological commitments shape theological stances over and above demographic background and social embeddedness.
	
	*/
	
	log using "C:\Users\Adina Bankier-Karp\OneDrive\Documents\2 Work\1 Independent Research\2026 Israeli Haredi paper Nechumi\Data\tatya_071_3 MLR analysis Medina.smcl", replace
	
	*Mlogit Conceptions of Medina 2025.09.18
	mlogit medina c.respage ib1.respsex ib1.respincome, baseoutcome(1) rrr vce(robust)	
	mlogit medina c.respage ib1.respsex ib1.respincome ib1.occupation c.norm_axis, baseoutcome(1) rrr vce(robust)
	mlogit medina c.respage ib1.respsex ib1.respincome ib1.occupation c.norm_axis ib1.migzar c.halakha_axis ib1.polview3cat, baseoutcome(1) rrr vce(robust)
		
	log close
	

	
log using "C:\Users\Adina Bankier-Karp\OneDrive\Documents\2 Work\1 Independent Research\2026 Israeli Haredi paper Nechumi\Data\tatya_071_3 MLR analysis Mikdash.smcl", replace

	
	*Mlogit Conceptions of Mikdash 2025.09.18
	mlogit mikdash c.respage ib1.respsex ib1.respincome, baseoutcome(1) rrr vce(robust)
	mlogit mikdash c.respage ib1.respsex ib1.respincome ib1.occupation c.norm_axis, baseoutcome(1) rrr vce(robust)
	mlogit mikdash c.respage ib1.respsex ib1.respincome ib1.occupation c.norm_axis ib1.migzar c.halakha_axis ib1.polview3cat, baseoutcome(1) rrr vce(robust)
	
	
	log close
	
	
	
	
	