# Healthcare Readmission Analytics

An end-to-end data analytics project investigating 30-day hospital
readmission patterns among diabetes-related hospital encounters.

## Project Overview

This project analyzes the UCI Diabetes 130-US Hospitals dataset to
identify characteristics associated with 30-day hospital readmission.

The project follows a complete analytics workflow:

Raw Data
→ Python Data Cleaning
→ Exploratory Data Analysis
→ Statistical Analysis
→ PostgreSQL
→ SQL Analysis
→ Power BI Dashboard
→ Business Insights

## Key Findings

- Overall observed 30-day readmission rate: 11.34%
- Encounters with 4+ previous inpatient visits had a 31.24%
  readmission rate compared with 8.56% for encounters with no
  previous inpatient visits.
- Encounters with 4+ previous emergency visits had a 28.72%
  readmission rate compared with 10.65% for encounters with no
  previous emergency visits.
- Readmission increased from 9.31% among 1-2 day stays to 13.69%
  among stays of 8+ days.
- Emergency admissions had an 11.76% observed readmission rate.
- Female and male encounters had similar observed readmission rates
  of 11.42% and 11.25%.

## Tools

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SciPy
- PostgreSQL
- SQL
- Power BI
- Jupyter Notebook

## Project Structure

```text
healthcare-data-analysis/
│
├── data/
├── notebooks/
├── sql/
├── dashboard/
├── reports/
├── requirements.txt
├── README.md
└── .gitignore