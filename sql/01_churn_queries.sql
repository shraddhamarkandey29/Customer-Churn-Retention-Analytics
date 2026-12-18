-- Customer Churn & Retention Analytics
-- File: sql/01_churn_queries.sql
-- Dataset: data/processed/telco_churn_cleaned.csv (7,043 rows)

-- 1. Create Table (PostgreSQL)
CREATE TABLE IF NOT EXISTS telco_churn (
    customerID        VARCHAR(20) PRIMARY KEY,
    gender            VARCHAR(10),
    SeniorCitizen     INT,
    Partner           VARCHAR(5),
    Dependents        VARCHAR(5),
    tenure            INT,
    PhoneService      VARCHAR(5),
    MultipleLines     VARCHAR(25),
    InternetService   VARCHAR(20),
    OnlineSecurity    VARCHAR(25),
    OnlineBackup      VARCHAR(25),
    DeviceProtection  VARCHAR(25),
    TechSupport       VARCHAR(25),
    StreamingTV       VARCHAR(25),
    StreamingMovies   VARCHAR(25),
    Contract          VARCHAR(20),
    PaperlessBilling  VARCHAR(5),
    PaymentMethod     VARCHAR(30),
    MonthlyCharges    DECIMAL(10, 2),
    TotalCharges      DECIMAL(12, 2),
    Churn             VARCHAR(5)
);

-- Note: Load CSV in pgAdmin (Import/Export Data) or via psql:
-- \copy telco_churn FROM 'data/processed/telco_churn_cleaned.csv' WITH (FORMAT csv, HEADER true);

-- 2. Overall Churn Rate & Customer Count
SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2) AS pct_share
FROM telco_churn
GROUP BY Churn;

-- 3. Monthly Revenue at Risk (Lost MRR due to Churn)
SELECT
    Churn,
    COUNT(*) AS customers,
    ROUND(SUM(MonthlyCharges), 2) AS total_monthly_revenue,
    ROUND(AVG(MonthlyCharges), 2) AS avg_monthly_charge
FROM telco_churn
GROUP BY Churn;

-- 4. Churn Rate by Contract Type
SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn
GROUP BY Contract
ORDER BY churn_rate_pct DESC;

-- 5. Churn Rate by Internet Service & Tech Support
SELECT
    InternetService,
    TechSupport,
    COUNT(*) AS total_customers,
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*),
        2
    ) AS churn_rate_pct
FROM telco_churn
GROUP BY InternetService, TechSupport
ORDER BY churn_rate_pct DESC;

-- 6. High-Risk Active Customers (Target list for Retention Team)
-- Criteria: Active ('No'), Month-to-month, Fiber optic, No TechSupport, Electronic check
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    TotalCharges
FROM telco_churn
WHERE Churn = 'No'
  AND Contract = 'Month-to-month'
  AND InternetService = 'Fiber optic'
  AND TechSupport = 'No'
  AND PaymentMethod = 'Electronic check'
ORDER BY MonthlyCharges DESC;