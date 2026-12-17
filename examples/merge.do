clear
import delimited "data/student_schools.csv"
tempfile schools
quietly save "`schools'"

import delimited "data/student_scores.csv", clear
merge 1:1 id using "`schools'"
tabulate _merge
list id math school _merge if _merge != 3
