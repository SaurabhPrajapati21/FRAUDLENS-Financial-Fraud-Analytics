# FRAUDLENS — Financial Fraud Detection & Transaction Risk Analytics

An end-to-end financial transaction analytics project using **Python, MySQL and Power BI**, supported by machine learning, to identify suspicious transaction patterns, analyse fraud trends and monitor financial risk.

## 1. Dashboard Preview

### Executive Fraud Overview

![Executive Dashboard](Images/Dashboard_Overview.png)

### Fraud Risk & Investigation

![Fraud Risk Dashboard](Images/Dashboard_ML_Triage.png)

## 2. Business Problem

Financial institutions process large volumes of transactions, making it difficult to identify suspicious activities and monitor potential fraud exposure.

FRAUDLENS analyses transaction data to identify fraud patterns, understand transaction behaviour, estimate risk and support investigation prioritisation.

### Key Business Questions

- What is the overall transaction volume and fraud rate?
- Which countries and transaction channels show higher fraud activity?
- What transaction patterns indicate suspicious behaviour?
- Which transactions should be prioritised for investigation?
- How does fraud activity change over time?
- What is the potential financial exposure?

## 3. Dataset & Financial Exposure

| Metric | Result |
|---|---:|
| Total Transactions Analysed | 200,000 |
| Unique Transaction IDs | 200,000 |
| Confirmed Fraudulent Transactions | 5,831 |
| Overall Fraud Rate | 2.92% |
| Confirmed Fraudulent Exposure | $1,522,842.51 |
| Model-Flagged Potential Exposure | $6,780,000+ |
| Statistical Anomaly Cutoff | Absolute Z-score ≥ 3 |

*The dataset contains simulated financial transactions. Confirmed fraudulent exposure is calculated from the dataset's fraud labels. Model-flagged potential exposure represents transactions identified for further investigation, not confirmed financial losses.*

## 4. Technology Stack

| Tool | Purpose |
|---|---|
| Python | Data cleaning, EDA and feature engineering |
| Pandas & NumPy | Data manipulation |
| Matplotlib | Data visualisation |
| MySQL | Database management and SQL analysis |
| Scikit-learn | Fraud classification |
| Power BI | Interactive dashboards and business reporting |
| DAX | Dashboard calculations |

## 5. Project Workflow

1. **Data Preparation:** Clean, validate and transform transaction data using Python.
2. **Exploratory Data Analysis:** Analyse transaction trends, fraud distribution and customer behaviour.
3. **SQL Analysis:** Use MySQL, joins, CTEs and window functions to extract business insights.
4. **Feature Engineering:** Create transaction and customer behavioural features.
5. **Anomaly Detection:** Identify statistically unusual transaction amounts using Z-scores.
6. **Machine Learning:** Apply Random Forest-based classification to estimate transaction fraud risk.
7. **Power BI:** Develop interactive dashboards for fraud monitoring and investigation.

## 6. Machine Learning Model Performance

| Evaluation Metric | Model | Result |
|---|---|---:|
| Customer-Level F1 Score | Balanced Random Forest | 0.4800 |
| Customer-Level Recall | Balanced Random Forest | 64.86% |
| Highest ROC-AUC | Random Forest | 0.7415 |
| Random Forest Precision | Random Forest | 38.60% |

**Random Forest Configuration:**
- Estimators: 300
- Maximum depth: 12
- Minimum samples split: 10
- Minimum samples leaf: 5
- Class weights: Balanced

Probability thresholds were evaluated between 0.10 and 0.90.

*Customer-level and transaction-level model results refer to different prediction tasks and should not be compared as if they were the same evaluation.*

## 7. Machine Learning Visualisations

### ROC Curve — Fraud Detection

![ROC Curve](Images/ROC%20Curve%20%E2%80%94%20Fraud%20Detection.png)

### Precision-Recall Curve — Fraud Detection

![Precision Recall Curve](Images/Precision-Recall%20Curve%20%E2%80%94%20Fraud%20Detection.png)

## 8. Model Feature Importance

### Random Forest Feature Importance

![Random Forest Feature Importance](Images/Random%20Forest%20Feature%20Importance.png)

### Transaction-Level Fraud Model Feature Importance

![Transaction-Level Feature Importance](Images/Transaction-Level%20Fraud%20Model%20Feature%20Importance.png)

## 9. Transaction Risk Distribution

Risk categorisation based on estimated fraud probabilities across 200,000 transactions.

| Risk Category | Probability Range | Transaction Count | Share |
|---|---:|---:|---:|
| Low Risk | 0%–<25% | 134,114 | 67.06% |
| Medium Risk | 25%–<50% | 503 | 0.25% |
| High Risk | 50%–<75% | 55,975 | 27.99% |
| Critical Risk | 75%–100% | 9,408 | 4.70% |
| **Total** | | **200,000** | **100%** |

These categories support risk segmentation and investigation prioritisation. A high-risk prediction does not independently confirm fraud.

## 10. Key Analysis Areas

- Overall transaction volume and fraud rate.
- Fraud trends over time.
- Fraud distribution by country and transaction channel.
- High-value and unusual transactions.
- Customer transaction behaviour.
- Transaction risk categorisation.
- Financial exposure analysis.
- High-risk transaction investigation.

## 11. Project Structure

## 12. Project Outputs

```text
FRAUDLENS/
├── Dataset/
│   ├── Raw/
│   │   └── financial_transactions_raw.csv
│   └── Processed/
│       ├── financial_transactions_processed.csv
│       ├── financial_transactions_mysql.csv
│       ├── customer_ml_features.csv
│       ├── fraud_transaction_predictions.csv
│       ├── daily_fraud_monitoring.csv
│       └── fraud_model_feature_importance.csv
├── Images/
│   ├── Dashboard_Overview.png
│   ├── Dashboard_ML_Triage.png
│   ├── ROC Curve — Fraud Detection.png
│   ├── Precision-Recall Curve — Fraud Detection.png
│   ├── Random Forest Feature Importance.png
│   └── Transaction-Level Fraud Model Feature Importance.png
├── Notebooks/
│   └── Fraud_Detection_ML.ipynb
├── PowerBI/
│   ├── FRAUDLENS_Dashboard.pbix
│   └── FRAUDLENS_Theme.json
├── SQL/
│   ├── schema.sql
│   └── business_queries.sql
├── .gitignore
├── requirements.txt
└── README.md

## 13. Skills Demonstrated

**Data Analytics:** Data Cleaning, EDA, Feature Engineering, Statistical Analysis, Business Insights.

**Python:** Pandas, NumPy, Matplotlib, Scikit-learn.

**SQL:** MySQL, Joins, CTEs, Aggregations, Window Functions.

**Power BI:** Dashboard Development, DAX, KPI Reporting, Data Visualisation.

**Machine Learning:** Random Forest, Classification, Model Evaluation, Feature Importance.

## 14. Dataset Disclaimer

This project uses simulated financial transaction data for educational and analytical purposes. It does not contain real banking customer records.

Model predictions are analytical estimates and should not be treated as confirmed fraud decisions.


## Author

**Saurabh Prajapati**

Aspiring Data Analyst

GitHub: https://github.com/SaurabhPrajapati21