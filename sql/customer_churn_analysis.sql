-- Customer 360° Intelligence Platform
-- SQL analysis: Customer churn patterns
-- Database: PostgreSQL
-- Source table: public.telco_clean
--
-- Purpose:
-- Reproduce the descriptive churn analysis used in the project.
-- Churn rates are descriptive associations, not evidence of causation.

-- 1. Overall customer and churn summary
SELECT
    COUNT(*) AS total_customers,
    COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes') AS churned_customers,
    COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'no') AS retained_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes')
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_pct
FROM public.telco_clean;


-- 2. Churn by contract type
SELECT
    contract,
    COUNT(*) AS customers,
    COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes') AS churned_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes')
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_pct
FROM public.telco_clean
GROUP BY contract
ORDER BY churn_rate_pct DESC;


-- 3. Churn by tenure group
SELECT
    CASE
        WHEN tenure::INTEGER BETWEEN 0 AND 12 THEN '0-12 months'
        WHEN tenure::INTEGER BETWEEN 13 AND 24 THEN '13-24 months'
        WHEN tenure::INTEGER BETWEEN 25 AND 48 THEN '25-48 months'
        WHEN tenure::INTEGER BETWEEN 49 AND 72 THEN '49-72 months'
        ELSE 'Unknown'
    END AS tenure_group,
    COUNT(*) AS customers,
    COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes') AS churned_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes')
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_pct
FROM public.telco_clean
GROUP BY 1
ORDER BY
    CASE tenure_group
        WHEN '0-12 months' THEN 1
        WHEN '13-24 months' THEN 2
        WHEN '25-48 months' THEN 3
        WHEN '49-72 months' THEN 4
        ELSE 5
    END;


-- 4. Churn by payment method
SELECT
    payment_method,
    COUNT(*) AS customers,
    COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes') AS churned_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes')
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_pct
FROM public.telco_clean
GROUP BY payment_method
ORDER BY churn_rate_pct DESC;


-- 5. Churn by internet service
SELECT
    internet_service,
    COUNT(*) AS customers,
    COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes') AS churned_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes')
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_pct
FROM public.telco_clean
GROUP BY internet_service
ORDER BY churn_rate_pct DESC;


-- 6. Churn by senior citizen status
SELECT
    senior_citizen,
    COUNT(*) AS customers,
    COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes') AS churned_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes')
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_pct
FROM public.telco_clean
GROUP BY senior_citizen
ORDER BY senior_citizen;


-- 7. Churn by technical support availability
SELECT
    tech_support,
    COUNT(*) AS customers,
    COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes') AS churned_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes')
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_pct
FROM public.telco_clean
GROUP BY tech_support
ORDER BY churn_rate_pct DESC;


-- 8. Churn by online security availability
SELECT
    online_security,
    COUNT(*) AS customers,
    COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes') AS churned_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE LOWER(TRIM(churn)) = 'yes')
        / NULLIF(COUNT(*), 0),
        2
    ) AS churn_rate_pct
FROM public.telco_clean
GROUP BY online_security
ORDER BY churn_rate_pct DESC;
