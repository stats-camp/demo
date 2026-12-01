clear
import delimited "data/student_scores.csv"
summarize math read write
bysort race: summarize math
summarize math, detail
