# 💳 Credit Card Fraud Detection

[![Python](https://img.shields.io/badge/Python-3.8%2B-blue)](https://www.python.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-Logistic%20Regression-green)](https://scikit-learn.org/)

## 📌 Overview
Detects fraudulent credit card transactions on a real-world, highly imbalanced dataset. Rather than chasing overall accuracy, the model is tuned for **high fraud recall** — because a missed fraud costs far more than a false alarm.

## 📂 Files
| File | Description |
|------|-------------|
| `Credit_Card_Fraud_Detection.ipynb` | Full pipeline notebook (untouched ✅) |
| `creditcard.csv` | *(Not included)* — download from Kaggle |

> **Dataset:** [Kaggle — Credit Card Fraud Detection](https://www.kaggle.com/datasets/mlg-ulb/creditcardfraud)  
> Place `creditcard.csv` in this folder before running.

## 🔄 Pipeline

```
Raw Transactions (284,807 rows)
    │
    ▼
EDA: Class distribution (fraud vs normal)
    │
    ▼
Feature Scaling: StandardScaler on Amount
(V1–V28 are already PCA-scaled)
    │
    ▼
Stratified Train/Test Split (70% / 30%)
    │
    ▼
Logistic Regression (max_iter=1000)
    │
    ▼
Threshold Tuning: 0.5 → 0.3 (boost fraud recall)
    │
    ▼
Evaluation:
  ├─ Confusion Matrix
  ├─ Classification Report (Precision, Recall, F1)
  ├─ ROC Curve + AUC Score
  └─ Precision-Recall Curve
```

## 📈 Results

| Metric | Value |
|--------|-------|
| ROC-AUC | **0.94** |
| Precision (fraud) | 0.84 (threshold=0.5) |
| Recall (fraud) | 0.65 → improved at threshold=0.3 |
| True Negatives | 85,277 |
| True Positives (fraud caught) | 96 / 148 |

> Lowering threshold from 0.5 → 0.3 improves fraud recall at the cost of more false positives — the right trade-off for banking use cases.

## 🛠️ Tech Stack
| Library | Purpose |
|---------|---------|
| `pandas` / `numpy` | Data handling |
| `matplotlib` / `seaborn` | Visualizations |
| `scikit-learn` | Scaling, modelling, metrics |

## ▶️ How to Run
```bash
cd credit-card-fraud-detection
pip install -r ../requirements.txt
jupyter notebook Credit_Card_Fraud_Detection.ipynb
```

---
[← Back to Portfolio](../README.md)
