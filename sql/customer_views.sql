DROP VIEW IF EXISTS churn_by_contract;

CREATE VIEW churn_by_contract AS
SELECT
    contract,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND((AVG(churn) * 100)::numeric, 2) AS churn_rate_percent,
    ROUND(AVG(monthly_charges)::numeric, 2) AS avg_monthly_charges,
    ROUND(AVG(tenure)::numeric, 2) AS avg_tenure
FROM customers_clean
GROUP BY contract
ORDER BY churn_rate_percent DESC;


DROP VIEW IF EXISTS churn_by_payment_method;

CREATE VIEW churn_by_payment_method AS
SELECT
    payment_method,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND((AVG(churn) * 100)::numeric, 2) AS churn_rate_percent,
    ROUND(AVG(monthly_charges)::numeric, 2) AS avg_monthly_charges,
    ROUND(AVG(tenure)::numeric, 2) AS avg_tenure
FROM customers_clean
GROUP BY payment_method
ORDER BY churn_rate_percent DESC;


DROP VIEW IF EXISTS churn_by_internet_service;

CREATE VIEW churn_by_internet_service AS
SELECT
    internet_service,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND((AVG(churn) * 100)::numeric, 2) AS churn_rate_percent,
    ROUND(AVG(monthly_charges)::numeric, 2) AS avg_monthly_charges,
    ROUND(AVG(tenure)::numeric, 2) AS avg_tenure
FROM customers_clean
GROUP BY internet_service
ORDER BY churn_rate_percent DESC;


DROP VIEW IF EXISTS churn_by_tenure_group;

CREATE VIEW churn_by_tenure_group AS
WITH tenure_segments AS (
    SELECT
        CASE
            WHEN tenure BETWEEN 0 AND 12 THEN '0-12 months'
            WHEN tenure BETWEEN 13 AND 24 THEN '13-24 months'
            WHEN tenure BETWEEN 25 AND 48 THEN '25-48 months'
            ELSE '49+ months'
        END AS tenure_group,
        tenure,
        monthly_charges,
        churn
    FROM customers_clean
)

SELECT
    tenure_group,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND((AVG(churn) * 100)::numeric, 2) AS churn_rate_percent,
    ROUND(AVG(monthly_charges)::numeric, 2) AS avg_monthly_charges,
    ROUND(AVG(tenure)::numeric, 2) AS avg_tenure
FROM tenure_segments
GROUP BY tenure_group
ORDER BY
    CASE
        WHEN tenure_group = '0-12 months' THEN 1
        WHEN tenure_group = '13-24 months' THEN 2
        WHEN tenure_group = '25-48 months' THEN 3
        ELSE 4
    END;