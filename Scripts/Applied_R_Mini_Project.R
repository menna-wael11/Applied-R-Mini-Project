
# ==========================================
# Applied R Mini Project
# Introduction to Applied Computing using R
# Academic Year: 2026/2027
# ==========================================


# ==========================================
# Step 1: Load Required Packages
# ==========================================

library(readr)
library(psych)

# Check package versions
packageVersion("readr")
packageVersion("psych")

# Check R version
R.version.string

# ==========================================
# Step 2: Check Working Directory
# ==========================================

getwd()

# List files in the project folder
list.files()

# ==========================================
# Step 3: Import Datasets
# ==========================================

# Import Numeric Dataset
numeric_data <- read_csv("Student_Tech_Spending_Numeric.csv")

# Import Categorical Dataset
categorical_data <- read_csv("Student_Career_Preferences_Categorical.csv")

# Display Numeric Dataset
print(numeric_data)

# Display Categorical Dataset
print(categorical_data)

# View Numeric Dataset
View(numeric_data)

# View Categorical Dataset
View(categorical_data)

# Get column names of Numeric Dataset
names(numeric_data)

# Get column names of Categorical Dataset
names(categorical_data)

# ==========================================
# Step 4: Check Student IDs
# ==========================================

# Check duplicated IDs
sum(duplicated(numeric_data$student_id))

sum(duplicated(categorical_data$student_id))

# Check common students
length(intersect(
  numeric_data$student_id,
  categorical_data$student_id
))

# ==========================================
# Step 5: Merge Both Datasets
# ==========================================

merged_data <- merge(
  numeric_data,
  categorical_data,
  by = "student_id"
)

# Check Merged Dataset

dim(merged_data)

names(merged_data)

View(merged_data)

print(merged_data)


# Save Merged Dataset
write_csv(
  merged_data,
  "Merged_Student_Data.csv"
)

# ==========================================
# Step 6: Check Missing Values
# ==========================================

colSums(is.na(merged_data))

# Total Missing Values
sum(is.na(merged_data))

# Summary of Numeric Variables
summary(merged_data)

# ==========================================
# Step 7: Exploratory Data Analysis (EDA)
# ==========================================

# Select Numeric Variables
numeric_variables <- c(
  "weekly_study_hours",
  "monthly_tech_spending_usd",
  "gpa",
  "online_courses_completed",
  "monthly_coffee_spending_usd"
)

# Mean
sapply(merged_data[numeric_variables], mean, na.rm = TRUE)

# Median
sapply(merged_data[numeric_variables], median, na.rm = TRUE)

# Variance
sapply(merged_data[numeric_variables], var, na.rm = TRUE)

# Standard Deviation
sapply(merged_data[numeric_variables], sd, na.rm = TRUE)

# Interquartile Range
sapply(merged_data[numeric_variables], IQR, na.rm = TRUE)

# Range
sapply(merged_data[numeric_variables], range, na.rm = TRUE)

# Five Number Summary
summary(merged_data[numeric_variables])

# Descriptive Statistics using psych
describe(merged_data[numeric_variables])

# ==========================================
# Step 8: Data Visualization
# ==========================================

# Save all charts in one PDF file
pdf(
  "Plots/All_Charts.pdf",
  width = 9,
  height = 6
)

# Histogram of Weekly Study Hours
hist(
  merged_data$weekly_study_hours,
  main = "Distribution of Weekly Study Hours",
  xlab = "Weekly Study Hours",
  ylab = "Frequency"
)

# Histogram of Monthly Tech Spending
hist(
  merged_data$monthly_tech_spending_usd,
  main = "Distribution of Monthly Tech Spending",
  xlab = "Monthly Tech Spending (USD)",
  ylab = "Frequency"
)

# Histogram of GPA
hist(
  merged_data$gpa,
  main = "Distribution of GPA",
  xlab = "GPA",
  ylab = "Frequency"
)

# Boxplot of Weekly Study Hours
boxplot(
  merged_data$weekly_study_hours,
  main = "Boxplot of Weekly Study Hours",
  ylab = "Weekly Study Hours"
)

# Boxplot of Monthly Tech Spending
boxplot(
  merged_data$monthly_tech_spending_usd,
  main = "Boxplot of Monthly Tech Spending",
  ylab = "Monthly Tech Spending (USD)"
)

# Boxplot of GPA
boxplot(
  merged_data$gpa,
  main = "Boxplot of GPA",
  ylab = "GPA"
)


# Bar Chart of Preferred Track 
track_counts <- rev(sort(
  table(merged_data$preferred_track),
  decreasing = TRUE
))

par(mar = c(5, 14, 4, 2) + 0.1)

barplot(
  track_counts,
  horiz = TRUE,
  main = "Students' Preferred Career Tracks",
  xlab = "Number of Students",
  xlim = c(0, max(track_counts) + 8),
  las = 1,
  cex.names = 0.9
)

par(mar = c(5, 4, 4, 2) + 0.1)


# Bar Chart of Internship Completion
internship_status <- ifelse(
  is.na(merged_data$internship_completed),
  "Missing",
  as.character(merged_data$internship_completed)
)

internship_counts <- table(
  factor(
    internship_status,
    levels = c("No", "Yes", "Missing")
  )
)

barplot(
  internship_counts,
  main = "Internship Completion Status",
  xlab = "Internship Status",
  ylab = "Number of Students",
  ylim = c(0, max(internship_counts) + 8)
)


# Bar Chart of R Proficiency
barplot(
  table(merged_data$r_proficiency_level),
  main = "R Proficiency Levels",
  xlab = "R Proficiency Level",
  ylab = "Number of Students"
)

# Close PDF device and save all charts
dev.off()

# ==========================================
# Step 9: Contingency Table and Proportions
# ==========================================

# Remove rows with missing values in the two variables
chi_data <- merged_data[complete.cases(
  merged_data[, c("preferred_track", "internship_completed")]
), ]

# Create the contingency table
contingency_table <- xtabs(
  ~ preferred_track + internship_completed,
  data = chi_data
)

# Display the observed frequencies
contingency_table

# Row Proportions
prop.table(contingency_table, margin = 1)

# Column Proportions
prop.table(contingency_table, margin = 2)

# ==========================================
# Step 10: Chi-Square Test
# ==========================================

chi_result <- chisq.test(contingency_table)

# Check Expected Frequencies
chi_result$expected

# Check if all expected frequencies are greater than 5
all(chi_result$expected >= 5)

# Display test results
chi_result

# Observed Frequencies
chi_result$observed

# Expected Frequencies
chi_result$expected

# Pearson Residuals
chi_result$residuals

# ==========================================
# Step 11: Calculate Cramer's V
# ==========================================

n <- sum(contingency_table)

cramers_v <- sqrt(
  as.numeric(chi_result$statistic) /
    (n * min(nrow(contingency_table) - 1,
             ncol(contingency_table) - 1))
)

cramers_v

# ==========================================
# Step 12: Interpretation of Results
# ==========================================

# Significance Level
alpha <- 0.05

# Decision
if (chi_result$p.value < alpha) {
  print("Reject the Null Hypothesis")
} else {
  print("Fail to Reject the Null Hypothesis")
}

# APA Interpretation:
# A Pearson's Chi-Square test of independence
# showed no statistically significant association
# between preferred career track and internship
# completion, X-squared(3, N = 99) = 4.58,
# p = .205. Cramer's V = 0.215.



