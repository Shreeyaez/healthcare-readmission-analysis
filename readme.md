# Healthcare Readmission Analytics

An end-to-end healthcare data analytics project analyzing diabetes-related hospital encounters and identifying patterns associated with 30-day hospital readmission.

## Project Overview

This project analyzes the **Diabetes 130-US Hospitals for Years 1999-2008** dataset from the UCI Machine Learning Repository.

The main objective is to answer:

> What characteristics of hospital encounters are associated with higher observed 30-day readmission rates?

The project follows a complete data analytics workflow:

```
Raw Data → Python → Data Cleaning → EDA → Statistical Analysis → PostgreSQL → SQL → Power BI → Business Insights
```

## Key Findings

- 100,114 eligible encounters were included in the primary readmission analysis.
- The observed 30-day readmission rate was **11.34%**.
- Encounters with 4+ previous inpatient visits had a **31.24%** observed readmission rate compared with **8.56%** among encounters with no previous inpatient visits.
- Encounters with 4+ previous emergency visits had a **28.72%** observed readmission rate compared with **10.65%** among encounters with no previous emergency visits.
- Observed readmission rates increased from **9.31%** for 1–2 day stays to **13.69%** for stays of 8+ days.
- Emergency admissions had an observed readmission rate of **11.76%**.
- Female and male encounters had similar observed readmission rates of **11.42%** and **11.25%**, respectively.

The strongest pattern observed in the analysis was the relationship between previous healthcare utilization and subsequent 30-day readmission.

## Dataset

**Source:** UCI Machine Learning Repository
**Dataset:** Diabetes 130-US Hospitals for Years 1999-2008

The dataset contains approximately 100,000 diabetes-related hospital encounters from 130 US hospitals covering the period from 1999 to 2008.

The original dataset contains information about:

- Patient demographics
- Hospital admission and discharge
- Healthcare utilization
- Diagnoses
- Laboratory procedures
- Medications
- Diabetes treatment
- Readmission outcomes

**Dataset Source:**
https://archive.ics.uci.edu/dataset/296/diabetes%2B130-us%2Bhospitals%2Bfor%2Byears%2B1999-2008

## Tools & Technologies

### Python

Used for data loading, cleaning, exploratory analysis, visualization, and statistical analysis.

Libraries:

- **Pandas** — data manipulation and analysis
- **NumPy** — numerical operations
- **Matplotlib** — data visualization
- **Seaborn** — statistical visualization
- **SciPy** — statistical testing

### PostgreSQL

Used to store the cleaned dataset and perform structured analytical queries.

### SQL

Used for:

- Dataset validation
- Readmission analysis
- Grouped analysis
- Healthcare utilization analysis
- Statistical summaries
- Dashboard data preparation

### Power BI

Used to create an interactive dashboard for communicating the major readmission patterns and findings.

### Jupyter Notebook

Used to organize the Python-based data cleaning, exploratory analysis, and statistical analysis workflow.

## Project Structure

```
healthcare-readmission-analysis/
│
├── data/
│   ├── raw/
│   │   ├── diabetic_data.csv
│   │   ├── IDS_mapping.csv
│   │   └── README.md
│   │
│   └── processed/
│       └── diabetic_clean.csv
│
├── notebooks/
│   ├── 01_data_cleaning.ipynb
│   ├── 02_eda.ipynb
│   └── 03_statistical_analysis.ipynb
│
├── sql/
│   ├── 01_basic_analysis.sql
│   ├── 02_readmission_analysis.sql
│   └── 03_advanced_analysis.sql
│
├── dashboard/
│   └── healthcare_dashboard.pbix
│
├── reports/
│   └── healthcare_analysis.md
│
├── requirements.txt
├── README.md
└── .gitignore
```

## Analysis Workflow

### 1. Data Collection

The project starts with the Diabetes 130-US Hospitals dataset obtained from the UCI Machine Learning Repository.

The raw data is stored separately from the processed dataset to preserve the original source data.

### 2. Data Cleaning

The dataset was inspected for:

- Missing values
- Duplicate records
- Data types
- Categorical variables
- High-missingness columns
- Identifier columns
- Healthcare utilization variables

The original dataset uses `?` to represent missing values. These were converted to null values during the cleaning process.

**Missing Value Handling**

Different strategies were applied depending on the variable:

- **Weight:** retained with a `weight_recorded` indicator.
- **Payer code:** missing values categorized as `Not Specified`.
- **Medical specialty:** missing values categorized as `Not Specified`.
- **Race:** missing values categorized as `Unknown`.
- **Primary diagnosis:** encounters missing `diag_1` were removed.
- **Secondary and tertiary diagnoses:** missing values categorized as `None`.

Admission, discharge, and admission-source IDs were also mapped to descriptive labels using `IDS_mapping.csv`.

### 3. Readmission Definition

Two readmission indicators were created.

**30-Day Readmission**

An encounter was classified as a 30-day readmission when:

```
readmitted = <30
```

This was stored as: `readmitted_flag`

**Any Readmission**

An encounter was classified as having any subsequent readmission when:

```
readmitted != NO
```

This was stored as: `any_readmission`

### 4. Readmission Eligibility

Encounters ending in death or hospice were identified using: `expired_or_hospice`

These encounters were excluded from the primary readmission-rate calculations because a subsequent hospital readmission could not occur after the encounter.

Importantly, the rows were **not deleted** from the cleaned dataset.

Instead, eligibility was handled through a separate analysis subset.

This preserves the original cleaned dataset while allowing appropriate readmission analysis.

## Exploratory Data Analysis

The exploratory analysis examined readmission rates across several dimensions.

### Age

Readmission rates were calculated across age groups to identify differences in observed readmission patterns.

The highest observed rate occurred among encounters in the 20–29 age group, at **14.30%**.

Older groups also showed above-average rates, including:

- 80–89: 12.44%
- 70–79: 12.01%
- 90+: 11.62%

Smaller age groups were interpreted cautiously because of their lower encounter volumes.

### Gender

Observed readmission rates were very similar between female and male encounters.

| Gender | Encounters | Readmission Rate |
|---|---|---|
| Female | 53,861 | 11.42% |
| Male | 46,250 | 11.25% |

The difference was only 0.17 percentage points.

### Previous Inpatient Utilization

Previous inpatient utilization showed the strongest observed relationship with 30-day readmission.

| Previous Inpatient Visits | Encounters | Readmission Rate |
|---|---|---|
| 0 | 66,672 | 8.56% |
| 1 | 19,163 | 13.17% |
| 2–3 | 10,703 | 18.79% |
| 4+ | 3,576 | 31.24% |

The readmission rate increased consistently as previous inpatient utilization increased.

### Previous Emergency Utilization

A similar pattern was observed for previous emergency utilization.

| Previous Emergency Visits | Encounters | Readmission Rate |
|---|---|---|
| 0 | 88,925 | 10.65% |
| 1 | 7,538 | 14.62% |
| 2–3 | 2,718 | 19.13% |
| 4+ | 933 | 28.72% |

Encounters involving patients with higher previous emergency utilization showed substantially higher observed readmission rates.

### Length of Hospital Stay

Longer hospital stays were associated with higher observed readmission rates.

| Length of Stay | Encounters | Readmission Rate |
|---|---|---|
| 1–2 days | 30,854 | 9.31% |
| 3–4 days | 31,321 | 11.30% |
| 5–7 days | 23,003 | 12.61% |
| 8+ days | 14,936 | 13.69% |

The observed rate increased from 9.31% for short stays to 13.69% for stays of 8 or more days.

### Admission Type

Emergency admissions had the highest observed readmission rate among the major admission categories.

| Admission Type | Encounters | Readmission Rate |
|---|---|---|
| Emergency | 52,884 | 11.76% |
| Urgent | 18,226 | 11.34% |
| Elective | 18,739 | 10.46% |

### Utilization Characteristics

Readmitted encounters showed slightly higher average healthcare utilization.

| Outcome | Avg Medications | Avg Lab Procedures | Avg Length of Stay |
|---|---|---|---|
| Readmitted | 16.90 | 44.23 | 4.77 |
| Not Readmitted | 15.86 | 42.78 | 4.34 |

## Statistical Analysis

Statistical analysis was performed using SciPy.

A Welch's independent-samples t-test was used to compare hospital length of stay between encounters with and without 30-day readmission.

A correlation matrix was also created to examine relationships between numeric healthcare utilization variables.

The statistical analysis is intended to identify differences and associations within the dataset.

**It does not establish causal relationships.**

## SQL Analysis

The cleaned data was loaded into PostgreSQL for further analysis.

The SQL analysis was organized into three files:

**`01_basic_analysis.sql`**

Contains basic dataset validation and overview queries, including:

- Total encounters
- Unique patients
- Unique encounters
- Basic data summaries

**`02_readmission_analysis.sql`**

Focuses on:

- Overall 30-day readmission
- Readmission by age
- Readmission by gender
- Readmission by previous inpatient utilization
- Readmission by emergency utilization
- Readmission by hospital stay
- Readmission by admission type

**`03_advanced_analysis.sql`**

Contains more advanced grouped analysis used to support the dashboard and identify higher-readmission encounter segments.

## Power BI Dashboard

The final dashboard was created in Power BI to communicate the analysis interactively.

The dashboard includes:

- Total encounters
- Eligible encounters
- 30-day readmission rate
- Average length of stay
- Average medications
- Readmission by age
- Readmission by gender
- Readmission by admission type
- Readmission by previous inpatient utilization
- Readmission by emergency utilization
- Readmission by length of stay
- High-readmission encounter segments

The dashboard allows users to interact with the analysis using filters and slicers.

## Business Insights

The analysis suggests several areas that could be investigated further.

**1. Focus on Repeated Healthcare Utilization**

Patients associated with repeated previous inpatient and emergency utilization showed substantially higher observed readmission rates.

Healthcare organizations could investigate whether enhanced transitional care or follow-up programs are beneficial for these populations.

**2. Investigate Longer Hospital Stays**

Longer stays were associated with higher observed readmission rates.

Further analysis could investigate whether this relationship is related to greater underlying clinical complexity.

**3. Examine Emergency Admissions**

Emergency admissions showed a slightly higher readmission rate than elective admissions.

Further analysis could investigate whether emergency admission is related to other patient or encounter characteristics.

## Limitations

Several limitations should be considered when interpreting the results.

**Historical Data**
The dataset covers 1999–2008, so the findings may not represent current healthcare practices.

**Observational Data**
The analysis identifies associations rather than causal relationships.

**Encounter-Level Data**
The dataset primarily represents hospital encounters rather than a complete longitudinal record of every patient's healthcare activity.

**Missing Data**
Several variables contain substantial missingness, particularly variables such as weight, payer information, and medical specialty.

**Small Groups**
Some demographic categories contain relatively few encounters and should therefore be interpreted cautiously.

**Clinical Interpretation**
The analysis is an analytics project and should not be interpreted as a clinical prediction system or as direct medical advice.

## Future Improvements

Possible extensions to this project include:

- Building a predictive readmission model
- Testing additional statistical relationships
- Adding diagnosis-level analysis
- Performing more detailed medication analysis
- Creating time-based analysis if suitable temporal information is available
- Exploring patient-level longitudinal patterns
- Comparing different machine learning models
- Adding confidence intervals to subgroup readmission rates
- Improving dashboard interactivity

## Project Outcome

This project demonstrates an end-to-end data analytics workflow:

```
Data Collection
      ↓
Data Cleaning
      ↓
Exploratory Data Analysis
      ↓
Statistical Analysis
      ↓
PostgreSQL
      ↓
SQL Analysis
      ↓
Power BI Dashboard
      ↓
Business Insights
```

The project demonstrates practical experience with:

- Data cleaning
- Missing-value handling
- Feature creation
- Exploratory data analysis
- Data visualization
- Statistical testing
- SQL
- PostgreSQL
- Dashboard development
- Business-oriented interpretation

## Repository Contents

| Folder/File | Purpose |
|---|---|
| `data/` | Raw and processed datasets |
| `notebooks/01_data_cleaning.ipynb` | Data cleaning workflow |
| `notebooks/02_eda.ipynb` | Exploratory data analysis |
| `notebooks/03_statistical_analysis.ipynb` | Statistical analysis |
| `sql/01_basic_analysis.sql` | Basic SQL analysis |
| `sql/02_readmission_analysis.sql` | Readmission analysis |
| `sql/03_advanced_analysis.sql` | Advanced SQL analysis |
| `dashboard/healthcare_dashboard.pbix` | Power BI dashboard |
| `reports/healthcare_analysis.md` | Detailed project report |
| `requirements.txt` | Python dependencies |

## How to Run the Project

### 1. Clone the Repository

```bash
git clone https://github.com/Shreeyaez/healthcare-readmission-analysis.git
cd healthcare-readmission-analysis
```

### 2. Create a Virtual Environment

```bash
python -m venv env
```

Activate it on Windows:

```bash
env\Scripts\activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Download the Dataset

Download the dataset from the UCI Machine Learning Repository:

https://archive.ics.uci.edu/dataset/296/diabetes%2B130-us%2Bhospitals%2Bfor%2Byears%2B1999-2008

Place the required files in:

```
data/raw/
```

### 5. Run the Notebooks

Run the notebooks in this order:

```
01_data_cleaning.ipynb
        ↓
02_eda.ipynb
        ↓
03_statistical_analysis.ipynb
```

### 6. PostgreSQL

Create a PostgreSQL database and load the processed dataset.

Then run the SQL scripts in order:

```
01_basic_analysis.sql
        ↓
02_readmission_analysis.sql
        ↓
03_advanced_analysis.sql
```

### 7. Power BI

Open:

```
dashboard/healthcare_dashboard.pbix
```

and connect or refresh the data as required.

## Author

Shreeya Nepal  

Data Analytics Project

## Disclaimer

This project is intended for educational and portfolio purposes.

The results represent patterns observed in a historical healthcare dataset and should not be interpreted as clinical recommendations, medical advice, or a validated healthcare prediction system.
