# 📉 Customer Churn Prediction

[![Python](https://img.shields.io/badge/Python-3.8%2B-blue)](https://www.python.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-Classification-green)](https://scikit-learn.org/)

## 📌 Overview
Predicts which telecom customers are likely to cancel their subscription (churn). Understanding churn drivers helps businesses design targeted retention campaigns and reduce revenue loss.

## 📂 Files
| File | Description |
|------|-------------|
| `Customer_Churn_Prediction.ipynb` | Analysis & modelling notebook |
| `Customer-Churn.csv` | Dataset — **already included** ✅ |

## 📊 Dataset Summary
| Property | Value |
|----------|-------|
| Records | 7,043 customers |
| Features | 20 input features + 1 target (`Churn`) |
| Target | `Yes` = churned, `No` = retained |

### Key Features
| Feature | Description |
|---------|-------------|
| `tenure` | Months with the company |
| `Contract` | Month-to-month / One year / Two year |
| `MonthlyCharges` | Monthly bill amount |
| `TotalCharges` | Total amount charged |
| `InternetService` | DSL / Fibre / None |
| `PaymentMethod` | Electronic check / Credit card / etc. |
| `Churn` | **Target variable** |

## 🔄 Pipeline

```
Raw Customer Data (7,043 rows × 21 cols)
    │
    ▼
Data Inspection & EDA
  ├─ Churn distribution
  ├─ Churn by Contract type
  ├─ Churn by tenure and charges
    │
    ▼
Preprocessing
  ├─ Handle missing values
  ├─ Encode categorical features
  └─ Feature scaling
    │
    ▼
Train / Test Split
    │
    ▼
Classification Model
    │
    ▼
Evaluation: Accuracy · Confusion Matrix · Classification Report
```

## 🛠️ Tech Stack
| Library | Purpose |
|---------|---------|
| `pandas` / `numpy` | Data loading and wrangling |
| `matplotlib` / `seaborn` | EDA visualizations |
| `scikit-learn` | Preprocessing, modelling, metrics |

## ▶️ How to Run
```bash
cd customer-churn-prediction
pip install -r ../requirements.txt
jupyter notebook Customer_Churn_Prediction.ipynb
```

> The dataset `Customer-Churn.csv` is already in this folder — no external download needed.

---
[← Back to Portfolio](../README.md)
