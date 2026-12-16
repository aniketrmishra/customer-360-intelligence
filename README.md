# Customer 360° Intelligence Platform

### Customer Churn Analysis, Predictive Modelling & Retention Intelligence

An end-to-end customer analytics project combining SQL, Python, machine learning, PostgreSQL and Power BI to analyse customer churn, identify high-risk customer segments and develop data-driven retention recommendations.

## Project Overview

This project uses the IBM Telco Customer Churn dataset, containing 7,043 customer records, to explore customer behaviour and predict potential churn.

The workflow covers data preparation, SQL analysis, exploratory data analysis, machine learning, customer segmentation and interactive business intelligence reporting.

## Business Objectives

- Analyse customer churn patterns.
- Identify customer segments with elevated churn rates.
- Develop predictive models to estimate churn risk.
- Compare machine learning model performance.
- Build an interactive Power BI dashboard.
- Recommend targeted customer retention strategies.

## Technology Stack

| Technology | Application |
|---|---|
| Python | Data analysis and modelling |
| Pandas & NumPy | Data preparation |
| Scikit-learn | Machine learning |
| PostgreSQL | Database management and SQL analysis |
| Power BI | Interactive dashboards |
| Matplotlib & Seaborn | Data visualisation |

## Key Findings

- Total customers analysed: **7,043**
- Overall churn rate: **26.54%**
- Customers with 0–12 months tenure: **47.44% churn rate**
- Month-to-month contract customers: **42.71% churn rate**
- Electronic check users: **45.29% churn rate**

## Machine Learning Models

Three classification algorithms were developed and evaluated:

- Logistic Regression
- Random Forest
- Gradient Boosting

### Model Performance

| Metric | Logistic Regression | Random Forest | Gradient Boosting |
|---|---:|---:|---:|
| Accuracy | 74.52% | 75.51% | 74.73% |
| Precision | 51.31% | 52.71% | 51.59% |
| Recall | 78.34% | 75.40% | 78.07% |
| F1-Score | 62.01% | 62.05% | 62.13% |
| ROC-AUC | 0.8395 | 0.8365 | 0.8433 |
| PR-AUC | 0.6493 | 0.6567 | 0.6659 |

Gradient Boosting was provisionally selected based on its strongest F1-score, ROC-AUC and PR-AUC.


## Power BI Dashboard

The interactive Power BI report is organised into four pages:

1. **Executive Overview** – Overall churn KPIs and key customer churn patterns.
2. **Customer Segmentation** – Customer profiles and churn behaviour across different segments.
3. **Churn Prediction** – Machine learning predictions and customer churn risk analysis.
4. **Retention Strategy** – Business recommendations and targeted retention opportunities.

### Dashboard Preview

**1. Executive Overview**

![Executive Overview](screenshots/01-executive-overview.png)

**2. Customer Segmentation**

![Customer Segmentation](screenshots/02-customer-segmentation.png)

**3. Churn Prediction**

![Churn Prediction](screenshots/03-churn-prediction.png)

**4. Retention Strategy**

![Retention Strategy](screenshots/04-retention-strategy.png)


1. Executive Overview
2. Customer Segmentation
3. Churn Prediction
4. Retention Strategy

## Project Structure

The repository is organised into data, SQL scripts, Python notebooks, models, Power BI reports, documentation and screenshots.

## Dataset

Source: [IBM Telco Customer Churn Dataset – Kaggle](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)

The dataset is publicly available and is used here as a historical analytical case study.

## Limitations

- Model evaluation uses a single stratified train-test split.
- Predicted probabilities are not fully calibrated.
- Customer-level risk scores include training observations.
- Observed relationships do not establish causation.
- The solution is an analytical prototype, not a live production system.

## Author

**Aniket Mishra**

Customer Analytics | Predictive Modelling | Business Intelligence

