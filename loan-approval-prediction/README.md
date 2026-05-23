# 🏦 Loan Approval Prediction

[![Python](https://img.shields.io/badge/Python-3.8%2B-blue)](https://www.python.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-Logistic%20Regression-green)](https://scikit-learn.org/)

## 📌 Overview
Predicts whether a bank loan application will be **Approved** or **Rejected** based on applicant details such as income, credit history, loan amount, employment type, and dependents. This helps financial institutions automate and speed up lending decisions.

## 📂 Files
| File | Description |
|------|-------------|
| `Loan_Approval_Prediction.ipynb` | Full pipeline notebook (untouched ✅) |
| `imbalanced_dataset.csv` | *(Not included)* — see below |

> **Dataset:** Place `imbalanced_dataset.csv` in this folder before running.  
> The dataset should contain columns like `LoanAmount`, `Loan_Amount_Term`, `Credit_History`, `Gender`, `Married`, `Dependents`, `Self_Employed`, `ApplicantIncome`, `CoapplicantIncome`, `Loan_Status`.

## 🔄 Pipeline

```
Raw Loan Applications
    │
    ▼
Data Inspection: shape, info, null check
    │
    ▼
Missing Value Imputation
  ├─ LoanAmount      → Median (right-skewed numerical)
  ├─ Loan_Amount_Term → Mode
  ├─ Credit_History  → Mode
  └─ Gender, Married, Dependents, Self_Employed → Mode (loop)
    │
    ▼
EDA
  ├─ LoanAmount distribution (histplot + KDE)
  └─ Credit History vs Loan Approval (countplot)
    │
    ▼
Feature Engineering
  └─ TotalIncome = ApplicantIncome + CoapplicantIncome
    │
    ▼
Log Transformation on LoanAmount (reduce right-skew)
    │
    ▼
Label Encoding (all categorical columns → numeric)
    │
    ▼
Train / Test Split (70% / 30%)
    │
    ▼
Logistic Regression (sigmoid → P > 0.5 = Approved)
    │
    ▼
Evaluation: Accuracy · Confusion Matrix · Classification Report
```

## 🏗️ Key Design Decisions

| Decision | Reason |
|----------|--------|
| Median imputation for `LoanAmount` | Data is right-skewed; median is more robust than mean |
| Mode imputation for categoricals | Most frequent value preserves data distribution |
| Log transform on `LoanAmount` | Reduces skew; improves Logistic Regression performance |
| `TotalIncome` feature | Combined household income is a stronger loan signal than individual income |
| Label Encoding | Converts all string categories to numbers required by sklearn |

## 🛠️ Tech Stack
| Library | Purpose |
|---------|---------|
| `pandas` / `numpy` | Data loading, imputation, feature engineering |
| `matplotlib` / `seaborn` | Distribution and categorical visualizations |
| `scikit-learn` | Encoding, splitting, modelling, metrics |

## ▶️ How to Run
```bash
cd loan-approval-prediction
pip install -r ../requirements.txt
jupyter notebook Loan_Approval_Prediction.ipynb
```

---
[← Back to Portfolio](../README.md)
