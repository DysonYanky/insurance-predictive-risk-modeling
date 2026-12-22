# Insurance Claims & Predictive Risk Modeling

**Author:** Dyson Yanky  
The Ohio State University | Actuarial Science  
SOA Exam FM Passed

## Project Overview

This independent actuarial project uses R and statistical modeling to estimate auto insurance claim probabilities, evaluate policyholder risk and compare predictive model performance.

## Data

- 1,000 simulated insurance policies
- 800 training observations
- 200 testing observations
- Policyholder age, annual mileage and prior accidents
- High-risk and standard-risk classifications

## Technical Methods

- Data cleaning and exploratory analysis
- Logistic regression
- Generalized linear models
- Training and testing data separation
- Probability estimation
- Brier score evaluation
- Risk segmentation
- Statistical visualization

## Model Performance

| Model | Brier Score |
|---|---:|
| Baseline Model | 0.141102 |
| Original Logistic Regression | 0.143048 |
| Risk Group Model | 0.138494 |

The risk group model achieved approximately a 1.85% reduction in Brier score compared with the baseline model.

Lower Brier scores indicate better probability predictions.

## Model Performance Visualization

![Model Performance](Model_Performance.png)

## Accident Risk Analysis

![Accident Analysis](Accident_Analysis.png)

## Project Files

- [R Modeling Script](Insurance_Claims_Analysis.R)
- [Final Project Report](Insurance_Claims_Analysis_Report.pdf)

## Tools

R, RStudio, logistic regression, statistical modeling and data visualization.

## Limitations

All policyholder data are simulated. Risk classifications reflect the assumptions used to generate the data.

Model comparisons use the same testing dataset and have not been independently validated on real insurance claims.

The original input dataset is required to reproduce the analysis.

## Career Applications

Actuarial science, insurance pricing, predictive analytics, underwriting and quantitative risk management.
