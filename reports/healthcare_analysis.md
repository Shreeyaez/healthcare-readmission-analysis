# Healthcare Readmission Analysis

## 1. Executive Summary

This project analyzes diabetes-related hospital encounters using the
UCI Diabetes 130-US Hospitals dataset covering encounters from 1999
to 2008.

The objective was to explore factors associated with 30-day hospital
readmission and to develop an interactive dashboard for communicating
the results.

The analysis combined Python, PostgreSQL, SQL, statistical analysis,
and Power BI.

After excluding encounters ending in death or hospice from
readmission-rate calculations, 100,114 eligible encounters remained.

The observed 30-day readmission rate was 11.34%.

The strongest patterns observed in the analysis were related to
previous inpatient and emergency healthcare utilization.

---

## 2. Business Question

The primary question was:

> What characteristics of diabetes-related hospital encounters are
> associated with higher observed 30-day readmission rates?

Supporting questions included:

- Does previous healthcare utilization relate to readmission?
- Does length of hospital stay relate to readmission?
- How does readmission vary across age groups?
- Do admission types differ in readmission rates?
- Are there meaningful differences by gender?
- Do readmitted encounters show different utilization patterns?

---

## 3. Dataset

Source:

UCI Diabetes 130-US Hospitals for Years 1999-2008.

The dataset contains approximately 100,000 diabetes-related hospital
encounters from 130 US hospitals.

The original dataset contains demographic, admission, utilization,
diagnostic, medication, and readmission information.

---

## 4. Tools and Technologies

### Python

- pandas
- numpy
- matplotlib
- seaborn
- scipy

Python was used for data loading, cleaning, exploratory analysis,
visualization, and statistical testing.

### PostgreSQL

PostgreSQL was used for structured querying and analytical summaries.

### SQL

SQL was used for:

- dataset validation
- readmission analysis
- utilization analysis
- grouped analysis
- Power BI data preparation

### Power BI

Power BI was used to create an interactive dashboard showing
readmission patterns and encounter segments.

---

## 5. Data Cleaning

The original dataset used `?` to represent missing values.
These values were converted to null values during cleaning.

The following approaches were used:

- Weight was retained with a `weight_recorded` indicator.
- Missing payer and specialty values were categorized as
  "Not Specified".
- Missing race values were categorized as "Unknown".
- Encounters missing the primary diagnosis were removed.
- Missing secondary and tertiary diagnoses were categorized as "None".
- Admission, discharge, and admission-source IDs were mapped to their
  descriptive labels using `IDS_mapping.csv`.
- Encounters ending in death or hospice were identified using
  `expired_or_hospice`.

The cleaned dataset was saved as:

`data/processed/diabetic_clean.csv`

---

## 6. Readmission Definition

Two readmission indicators were created.

### 30-Day Readmission

An encounter was classified as a 30-day readmission when:

`readmitted = <30`

This was stored as:

`readmitted_flag`

### Any Readmission

An encounter was classified as having any subsequent readmission when:

`readmitted != NO`

This was stored as:

`any_readmission`

For the primary readmission analysis, encounters ending in death or
hospice were excluded because a subsequent readmission could not
occur after the encounter.

---

## 7. Overall Results

Among the eligible encounters:

- Eligible encounters: 100,114
- 30-day readmissions: 11,357
- Observed 30-day readmission rate: 11.34%

The 11.34% rate was used as the overall benchmark when interpreting
the subgroup analyses.

---

## 8. Key Findings

### 8.1 Previous Inpatient Utilization

Previous inpatient utilization showed the strongest observed
association with 30-day readmission.

| Previous Inpatient Visits | Encounters | Readmission Rate |
|---|---:|---:|
| 0 | 66,672 | 8.56% |
| 1 | 19,163 | 13.17% |
| 2-3 | 10,703 | 18.79% |
| 4+ | 3,576 | 31.24% |

Encounters involving patients with 4+ previous inpatient visits had
a 31.24% observed readmission rate compared with 8.56% among encounters
with no previous inpatient visits.

This represents a substantial association between prior inpatient
utilization and subsequent readmission.

---

### 8.2 Previous Emergency Utilization

A similar pattern was observed for previous emergency utilization.

| Previous Emergency Visits | Encounters | Readmission Rate |
|---|---:|---:|
| 0 | 88,925 | 10.65% |
| 1 | 7,538 | 14.62% |
| 2-3 | 2,718 | 19.13% |
| 4+ | 933 | 28.72% |

The observed readmission rate increased consistently as previous
emergency utilization increased.

---

### 8.3 Length of Hospital Stay

Longer hospital stays were associated with higher observed
30-day readmission rates.

| Length of Stay | Encounters | Readmission Rate |
|---|---:|---:|
| 1-2 days | 30,854 | 9.31% |
| 3-4 days | 31,321 | 11.30% |
| 5-7 days | 23,003 | 12.61% |
| 8+ days | 14,936 | 13.69% |

The rate increased from 9.31% among 1-2 day stays to 13.69%
among encounters lasting 8 or more days.

---

### 8.4 Age

Readmission rates varied across age groups.

The highest observed rate was among encounters in the 20-29 age group,
at 14.30%.

Older groups also showed above-average rates, including:

- 80-89: 12.44%
- 70-79: 12.01%
- 90+: 11.62%

Smaller age groups should be interpreted cautiously because their
sample sizes are considerably smaller.

---

### 8.5 Admission Type

Emergency admissions had the highest observed readmission rate among
the major admission categories.

| Admission Type | Encounters | Readmission Rate |
|---|---:|---:|
| Emergency | 52,884 | 11.76% |
| Urgent | 18,226 | 11.34% |
| Elective | 18,739 | 10.46% |

The differences were relatively modest compared with the much stronger
patterns observed for previous healthcare utilization.

---

### 8.6 Gender

Readmission rates were similar between female and male encounters.

| Gender | Encounters | Readmission Rate |
|---|---:|---:|
| Female | 53,861 | 11.42% |
| Male | 46,250 | 11.25% |

The difference of 0.17 percentage points suggests little practical
difference by gender in this dataset.

---

### 8.7 Utilization Characteristics

Readmitted encounters showed slightly higher average utilization.

| Outcome | Avg Medications | Avg Lab Procedures | Avg Length of Stay |
|---|---:|---:|---:|
| Readmitted | 16.90 | 44.23 | 4.77 |
| Not Readmitted | 15.86 | 42.78 | 4.34 |

These differences indicate that readmitted encounters tended to have
somewhat greater observed healthcare utilization.

---

## 9. Statistical Analysis

A Welch's independent-samples t-test was used to compare hospital
length of stay between encounters with and without 30-day readmission.

A correlation matrix was also used to examine relationships among
numeric healthcare utilization variables.

The statistical analysis supports investigation of differences and
relationships within the dataset but does not establish causality.

---

## 10. Dashboard

The Power BI dashboard provides interactive views of:

- Overall encounter volume
- 30-day readmission rate
- Average length of stay
- Average medications
- Readmission by age group
- Readmission by previous inpatient utilization
- Readmission by length of stay
- Readmission by admission type
- Readmission by gender
- High-readmission encounter segments

Users can filter the dashboard by demographic and utilization
characteristics.

---

## 11. Recommendations

Based on the observed patterns, healthcare organizations could
consider focusing further analysis on patients with repeated previous
hospital or emergency utilization.

Potential areas for investigation include:

1. Post-discharge follow-up for frequently hospitalized patients.
2. Transitional-care programs for patients with repeated utilization.
3. Review of discharge planning for encounters associated with
   longer hospital stays.
4. Further investigation of emergency-admission populations.
5. Monitoring combinations of prior utilization, age, and length of
   stay that show elevated observed readmission rates.

These recommendations should be treated as areas for further
investigation rather than direct clinical recommendations.

---

## 12. Limitations

Several limitations should be considered.

- The dataset covers 1999-2008 and may not represent current healthcare
  practices.
- The analysis is observational and cannot establish causality.
- The dataset represents hospital encounters rather than a complete
  longitudinal record of every patient's healthcare activity.
- Some variables contain substantial missingness.
- The readmission outcome is based on the dataset's recorded
  readmission categories.
- Some demographic and utilization groups have relatively small sample
  sizes.
- The analysis does not include all clinical factors that may influence
  readmission.

---

## 13. Conclusion

The analysis found that previous healthcare utilization was the most
prominent pattern associated with observed 30-day readmission.

Encounters involving patients with multiple previous inpatient or
emergency visits showed substantially higher readmission rates than
those with no previous utilization.

Length of hospital stay also showed a positive gradient with observed
readmission rates, while gender differences were relatively small.

The project demonstrates an end-to-end healthcare analytics workflow
using Python, SQL, PostgreSQL, statistical analysis, and Power BI.