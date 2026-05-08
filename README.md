# Customer Retention Analytics Dashboard

## Project Overview

This project analyzes customer churn behavior for a telecommunications company using PostgreSQL, SQL, Python, and Power BI. The objective was to identify key drivers of customer churn, segment high-risk customer groups, and develop executive-style dashboards for retention analysis and predictive analytics.

The project combines:
- SQL-based data transformation
- PostgreSQL database integration
- Power BI dashboard development
- DAX measures and KPI reporting
- Predictive customer risk segmentation

---

# Tech Stack

- Python
- PostgreSQL
- SQL
- Power BI
- Pandas
- Jupyter Notebook
- DAX
- Git/GitHub

---

# Data Pipeline

```
Raw CSV Dataset
        ↓
Python + Pandas Cleaning
        ↓
PostgreSQL Database
        ↓
SQL Views & Feature Engineering
        ↓
Power BI Dashboards
        ↓
Predictive Customer Risk Analysis
```

---

# Dashboard Pages

## 1. Executive Overview
Focus:
- Overall churn KPIs
- Contract churn analysis
- Internet service churn analysis
- Tenure segmentation

Key insights:
- Month-to-month customers exhibited the highest churn rates.
- Customers with shorter tenure were significantly more likely to churn.
- Fiber optic customers demonstrated elevated churn behavior.

---

## 2. Customer Risk Segmentation
Focus:
- Payment method analysis
- High-risk customer groups
- Behavioral churn segmentation

Key insights:
- Electronic check customers showed elevated churn risk.
- Fiber optic customers represented a major high-risk segment.
- Automatic payment methods correlated with lower churn behavior.

---

## 3. Predictive Analytics
Focus:
- Predictive risk scoring
- Customer segmentation
- Behavioral risk profiling

Key insights:
- High-risk customers typically combined low tenure with high monthly charges.
- Predictive segmentation identified vulnerable customer groups for proactive retention targeting.
- Risk scoring supported executive-level customer retention analysis.

---

# Project Structure

```
customer-retention-analytics/
├── assets/
├── data/
├── notebooks/
├── powerbi/
├── sql/
├── .gitignore
├── README.md
└── requirements.txt
```

# Screenshots

## Executive Overview
![Executive Overview](assets/Executive%20Overview%20Screenshot.png)

## Customer Risk Segmentation
![Customer Risk Segmentation](assets/Customer%20Risk%20Segmentation%20Screenshot.png)

## Predictive Analytics
![Predictive Analytics](assets/Predictive%20Analytics%20Screenshot.png)

---

# Key Skills Demonstrated

- Data Cleaning & Transformation
- SQL Feature Engineering
- PostgreSQL Database Integration
- Business Intelligence Dashboarding
- DAX Measure Development
- Predictive Analytics & Segmentation
- Executive Data Storytelling

---

# Future Improvements

Potential future enhancements include:
- Machine learning churn prediction models
- Automated dashboard refresh pipelines
- Customer lifetime value analysis
- Advanced retention forecasting