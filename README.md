# Applied R Mini Project

## Introduction to Applied Computing Using R
**Academic Year:** 2026–2027

## Project Overview
This project analyzes student technology spending, academic performance, study habits, and career preferences using R.

The main objective is to apply statistical computing techniques, perform exploratory data analysis, visualize data, and investigate the relationship between students' preferred career tracks and internship completion.

## Datasets
The project uses two CSV datasets:

1. `Student_Tech_Spending_Numeric.csv` – Contains numerical information such as:
   - Weekly study hours
   - Monthly technology spending
   - GPA
   - Online courses completed
   - Monthly coffee spending

2. `Student_Career_Preferences_Categorical.csv` – Contains categorical information such as:
   - Preferred career track
   - Primary operating system
   - Internship completion
   - R proficiency level
   - Employment status

Both datasets were merged using `student_id`.

## Tools & Packages
- R
- RStudio
- readr
- psych

## Project Workflow
1. Data Import
2. Data Validation and ID Checking
3. Data Merging
4. Missing Values Analysis
5. Exploratory Data Analysis (EDA)
6. Descriptive Statistics
7. Data Visualization
8. Contingency Tables and Proportions
9. Chi-Square Test of Independence
10. Cramér's V Effect Size
11. Statistical Interpretation

## Key Findings
- The two datasets were successfully merged into one dataset containing 100 students and 11 variables.
- Five missing values were identified in the merged dataset.
- Data Science was the most preferred career track.
- The Chi-Square test showed no statistically significant association between preferred career track and internship completion.

**Statistical Results:**
- Chi-Square statistic: 4.5846
- Degrees of freedom: 3
- P-value: 0.2049
- Cramér's V: 0.2152
- Sample size for the test: 99

At the 0.05 significance level, the null hypothesis was not rejected.

## Repository Contents
- R script containing the complete analysis.
- Original CSV datasets.
- Merged dataset.
- Final project report (PDF).
- Data visualization charts.

## Author
**Student:** Menna Tullah Wael Abdallah  
**University:** Benha University  
**Faculty:** Faculty of Commerce  
**Department:** BIS English  
**Course:** Introduction to Applied Computing Using R  
**Academic Year:** 2026–2027

