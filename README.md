# 📊 Data Science Portfolio — Amgoth Abhishek

[![Python](https://img.shields.io/badge/Python-3.8%2B-blue?logo=python)](https://www.python.org/)
[![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-orange?logo=jupyter)](https://jupyter.org/)
[![scikit-learn](https://img.shields.io/badge/scikit--learn-ML-green?logo=scikit-learn)](https://scikit-learn.org/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> End-to-end Data Science projects covering fraud detection on imbalanced data, customer churn analytics, and loan approval prediction — each with full EDA, preprocessing, modelling, and evaluation.

---

## 📂 Projects

| # | Project | Domain | Techniques | Notebook |
|---|---------|--------|------------|----------|
| 1 | [Credit Card Fraud Detection](#1-credit-card-fraud-detection) | Finance / Security | Logistic Regression, ROC-AUC, Threshold Tuning | [📓 Open](credit-card-fraud-detection/Credit_Card_Fraud_Detection.ipynb) |
| 2 | [Customer Churn Prediction](#2-customer-churn-prediction) | Telecom / CRM | EDA, Classification, Retention Analysis | [📓 Open](customer-churn-prediction/) |
| 3 | [Loan Approval Prediction](#3-loan-approval-prediction) | Banking / Finance | Logistic Regression, Label Encoding, EDA | [📓 Open](loan-approval-prediction/Loan_Approval_Prediction.ipynb) |

---

## 1. Credit Card Fraud Detection

**📁 Folder:** [`credit-card-fraud-detection/`](credit-card-fraud-detection/)

### Overview
Detects fraudulent credit card transactions on a highly imbalanced dataset. The model is evaluated with fraud-specific metrics and the classification threshold is tuned to maximise recall (catching fraud is more important than minimising false alarms).

### Key Highlights
- Imbalanced dataset handling (fraud ~0.17% of transactions)
- Feature scaling on `Amount`; V1–V28 are PCA-transformed and already scaled
- Stratified train/test split to preserve class proportions
- Logistic Regression with threshold tuning (0.5 → 0.3) to improve fraud recall
- ROC-AUC: **0.94** — strong class separation
- Visualisations: ROC Curve, Precision-Recall Curve, Confusion Matrix

### Tech Stack
`Python` · `Pandas` · `NumPy` · `Matplotlib` · `Seaborn` · `scikit-learn`

### How to Run
```bash
cd credit-card-fraud-detection
jupyter notebook Credit_Card_Fraud_Detection.ipynb
```
> **Dataset required:** `creditcard.csv` — available on [Kaggle](https://www.kaggle.com/datasets/mlg-ulb/creditcardfraud). Place it in this folder.

---

## 2. Customer Churn Prediction

**📁 Folder:** [`customer-churn-prediction/`](customer-churn-prediction/)

### Overview
Analyses a telecom customer dataset (7,043 records, 21 features) to predict which customers are likely to churn, enabling targeted retention strategies.

### Key Highlights
- Dataset: 7,043 customers, 20 features + `Churn` target
- Features include contract type, monthly charges, tenure, internet services, payment method
- EDA to identify churn drivers (contract type, tenure, monthly charges)
- Preprocessing: label encoding, handling class imbalance

### Tech Stack
`Python` · `Pandas` · `NumPy` · `Matplotlib` · `Seaborn` · `scikit-learn`

### How to Run
```bash
cd customer-churn-prediction
jupyter notebook Customer_Churn_Prediction.ipynb
```
> **Dataset included:** `Customer-Churn.csv` is already present in this folder ✅

---

## 3. Loan Approval Prediction

**📁 Folder:** [`loan-approval-prediction/`](loan-approval-prediction/)

### Overview
Predicts whether a loan application will be approved or rejected using applicant financial and demographic information. Built for banking/fintech use cases to automate lending decisions.

### Key Highlights
- Missing value imputation: median for `LoanAmount`, mode for categorical columns
- Feature engineering: `TotalIncome` = ApplicantIncome + CoapplicantIncome
- Log transformation on `LoanAmount` to reduce right-skew
- Label encoding for all categorical variables
- Logistic Regression with sigmoid output (>0.5 → Approved)
- Evaluation: Accuracy, Confusion Matrix, Classification Report

### Tech Stack
`Python` · `Pandas` · `NumPy` · `Matplotlib` · `Seaborn` · `scikit-learn`

### How to Run
```bash
cd loan-approval-prediction
jupyter notebook Loan_Approval_Prediction.ipynb
```
> **Dataset required:** `imbalanced_dataset.csv` — place it in this folder before running.

---

## 🚀 Quick Start (All Projects)

### Option A — Local Setup
```bash
# 1. Clone the repo
git clone https://github.com/abishekamgoth/ds-portfolio.git
cd ds-portfolio

# 2. Create and activate virtual environment
python -m venv venv
source venv/bin/activate        # Windows: venv\Scripts\activate

# 3. Install dependencies
pip install -r requirements.txt

# 4. Launch Jupyter
jupyter notebook
```

### Option B — Docker
```bash
docker build -t ds-portfolio .
docker run -p 8888:8888 -v $(pwd):/workspace ds-portfolio
# Open the URL shown in terminal
```

---

## 🛠️ Requirements

See [`requirements.txt`](requirements.txt). Core packages: `pandas`, `numpy`, `matplotlib`, `seaborn`, `scikit-learn`, `jupyter`.

---

## 👤 Author

**Amgoth Abhishek**  
B.Tech — Artificial Intelligence & Data Science, IIIT Sri City (2023–2027)

[![LinkedIn](https://img.shields.io/badge/LinkedIn-abhishek--amgoth-blue?logo=linkedin)](https://linkedin.com/in/abhishek-amgoth)
[![GitHub](https://img.shields.io/badge/GitHub-abishekamgoth-black?logo=github)](https://github.com/abishekamgoth)
[![Email](https://img.shields.io/badge/Email-abhishek.am23%40iiits.in-red?logo=gmail)](mailto:abhishek.am23@iiits.in)

---

## 📄 License

This project is licensed under the [MIT License](LICENSE).
