DROP TABLE IF EXISTS customer_features;

CREATE TABLE customer_features AS
SELECT
    customer_id,
    gender,
    senior_citizen,
    partner,
    dependents,
    tenure,
    contract,
    internet_service,
    payment_method,
    paperless_billing,
    monthly_charges,
    total_charges,
    churn,

    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN '0-12 months'
        WHEN tenure BETWEEN 13 AND 24 THEN '13-24 months'
        WHEN tenure BETWEEN 25 AND 48 THEN '25-48 months'
        ELSE '49+ months'
    END AS tenure_group,

    CASE
        WHEN contract = 'Month-to-month' THEN 1
        ELSE 0
    END AS is_month_to_month,

    CASE
        WHEN internet_service = 'Fiber optic' THEN 1
        ELSE 0
    END AS has_fiber_optic,

    CASE
        WHEN payment_method = 'Electronic check' THEN 1
        ELSE 0
    END AS uses_electronic_check

FROM customers_clean;