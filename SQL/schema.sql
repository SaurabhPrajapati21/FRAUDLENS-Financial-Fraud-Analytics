-- ============================================================================
-- FRAUDLENS: Financial Fraud Detection & Risk Analytics Schema
-- ============================================================================

CREATE DATABASE IF NOT EXISTS financial_fraud_analytics;
USE financial_fraud_analytics;

DROP TABLE IF EXISTS fraud_predictions;
DROP TABLE IF EXISTS customer_fraud_summary;
DROP TABLE IF EXISTS transactions;

CREATE TABLE transactions (
    transaction_id VARCHAR(20) PRIMARY KEY,
    customer_id INT NOT NULL,
    transaction_date DATETIME NOT NULL,
    transaction_type VARCHAR(50),
    channel VARCHAR(30),
    country VARCHAR(50),
    amount DECIMAL(15,2) NOT NULL,
    is_fraud TINYINT NOT NULL,
    transaction_year INT,
    transaction_month INT,
    transaction_day INT,
    day_of_week INT,
    day_name VARCHAR(20),
    is_weekend TINYINT,
    is_high_value TINYINT,
    is_international TINYINT,
    is_digital TINYINT,
    is_atm TINYINT,
    log_amount DECIMAL(15,6),
    transaction_count_24h DECIMAL(15,4),
    previous_transaction_date DATETIME NULL,
    minutes_since_previous_transaction DECIMAL(15,4),
    is_rapid_transaction TINYINT,
    amount_z_score DECIMAL(15,6),
    is_amount_anomaly TINYINT,
    risk_score INT,
    behavioural_risk_score INT
);

CREATE TABLE customer_fraud_summary (
    customer_id INT PRIMARY KEY,
    total_transactions INT,
    total_value DECIMAL(15,2),
    average_transaction_value DECIMAL(15,2),
    maximum_transaction DECIMAL(15,2),
    fraud_transactions INT,
    fraud_rate DECIMAL(10,2)
);

CREATE TABLE fraud_predictions (
    transaction_id VARCHAR(20) PRIMARY KEY,
    fraud_probability DECIMAL(10,6),
    fraud_prediction TINYINT,
    risk_category VARCHAR(30),
    model_version VARCHAR(50),
    FOREIGN KEY (transaction_id) REFERENCES transactions(transaction_id)
);
