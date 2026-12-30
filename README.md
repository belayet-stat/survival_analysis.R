# Survival Analysis of Lung Cancer Patients in R

**Author:** Md. Belayet Hossain (M.Sc. in Statistics)  
**Domain:** Biostatistics & Time-to-Event Modeling

## Project Overview
This project analyzes the survival time of patients with advanced lung cancer using the NCCTG Lung Cancer dataset (`lung`) from the `survival` package in R. The objective is to evaluate survival probabilities across genders and identify key prognostic risk factors.

## Methodology
* **Kaplan-Meier Estimator:** Estimated non-parametric survival functions stratified by gender and conducted a Log-Rank test.
* **Cox Proportional Hazards Model:** Assessed the simultaneous impact of age, gender, and ECOG performance score (`ph.ecog`) on patient hazard rates.

## Key Statistical Findings
* **Gender Difference:** Females demonstrated significantly higher survival probabilities compared to males (Log-Rank test, *p* = 0.0013), with a 42% lower hazard rate (HR = 0.58, 95% CI: 0.42–0.80).
* **Physical Performance:** Higher ECOG performance scores were strongly associated with increased risk of mortality (HR = 1.59, *p* < 0.001).

![Kaplan-Meier Survival Curve](km_plot.png)

## Tools & Packages
* **Language:** R
* **Packages:** `survival`, `survminer`, `dplyr`
*
