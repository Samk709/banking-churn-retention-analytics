-- ============================================================================
-- Phase 3: SQL Analysis (MySQL 8.0+)
-- Project: Banking Customer Churn & Retention Analytics
-- Source:  data/processed/churn_cleaned.csv (10,000 rows, 20 columns)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 0. DATABASE & TABLE CREATION (DDL)
-- ----------------------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS bank_churn_db;
USE bank_churn_db;

DROP TABLE IF EXISTS customer_churn;

CREATE TABLE customer_churn (
    CustomerId         BIGINT        NOT NULL,
    Surname            VARCHAR(100)  NOT NULL,
    CreditScore        INT           NOT NULL,
    Geography          VARCHAR(50)   NOT NULL,
    Gender             VARCHAR(20)   NOT NULL,
    Age                INT           NOT NULL,
    Tenure             INT           NOT NULL,
    Balance            DECIMAL(12,2) NOT NULL,
    NumOfProducts      INT           NOT NULL,
    HasCrCard          TINYINT       NOT NULL,
    IsActiveMember     TINYINT       NOT NULL,
    EstimatedSalary    DECIMAL(12,2) NOT NULL,
    Exited             TINYINT       NOT NULL,
    age_group          VARCHAR(20)   NOT NULL,
    tenure_band        VARCHAR(30)   NOT NULL,
    zero_balance_flag  TINYINT       NOT NULL,
    balance_band       VARCHAR(30)   NOT NULL,
    credit_score_band  VARCHAR(30)   NOT NULL,
    salary_band        VARCHAR(30)   NOT NULL,
    product_segment    VARCHAR(30)   NOT NULL,
    PRIMARY KEY (CustomerId),
    INDEX idx_geography (Geography),
    INDEX idx_age_group (age_group),
    INDEX idx_exited_active (Exited, IsActiveMember)
);

-- Load cleaned CSV into MySQL (run from project root, enable local_infile if needed):
-- mysql --local-infile=1 -u root -p < sql/phase3_churn_analysis.sql
-- SET GLOBAL local_infile = 1;
-- LOAD DATA LOCAL INFILE 'data/processed/churn_cleaned.csv'
-- INTO TABLE customer_churn
-- FIELDS TERMINATED BY ','
-- ENCLOSED BY '"'
-- LINES TERMINATED BY '\n'
-- IGNORE 1 ROWS;


-- ============================================================================
-- BASIC QUERIES (Portfolio Baseline & Core Dimensions)
-- ============================================================================

-- Q1: Overall Portfolio Churn, Retention & Deposit Exposure Baseline
SELECT
    COUNT(*)                                                                AS total_customers,
    SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END)                             AS retained_customers,
    SUM(Exited)                                                             AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                                AS churn_rate_pct,
    ROUND(100.0 * SUM(CASE WHEN Exited = 0 THEN 1 ELSE 0 END) / COUNT(*), 2) AS retention_rate_pct,
    ROUND(SUM(Balance), 2)                                                  AS total_deposits,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2)             AS churned_deposits,
    ROUND(100.0 * SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END) / SUM(Balance), 2) AS pct_deposits_lost
FROM customer_churn;


-- Q2: Churned vs. Retained Financial Profile & Revenue-at-Risk Proxy
-- Proxy Assumptions: 2.5% annual Net Interest Margin (NIM) on deposits + 50/yr fee per product
SELECT
    CASE WHEN Exited = 1 THEN 'Churned' ELSE 'Retained' END AS customer_status,
    COUNT(*)                                                AS customers,
    ROUND(AVG(Balance), 2)                                  AS avg_balance,
    ROUND(AVG(CASE WHEN Balance > 0 THEN Balance END), 2)   AS avg_funded_balance,
    ROUND(AVG(EstimatedSalary), 2)                          AS avg_salary,
    ROUND(AVG(CreditScore), 1)                              AS avg_credit_score,
    SUM(NumOfProducts)                                      AS total_products,
    ROUND(SUM(Balance) * 0.025 + SUM(NumOfProducts) * 50, 2) AS annual_revenue_proxy
FROM customer_churn
GROUP BY Exited
ORDER BY Exited DESC;


-- Q3: Churn Rate & Deposit Exposure by Geography
SELECT
    Geography,
    COUNT(*)                                                    AS total_customers,
    SUM(Exited)                                                 AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                    AS churn_rate_pct,
    ROUND(AVG(Balance), 2)                                      AS avg_balance,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2) AS churned_deposits
FROM customer_churn
GROUP BY Geography
ORDER BY churn_rate_pct DESC;


-- Q4: Churn Rate by Geography & Gender
SELECT
    Geography,
    Gender,
    COUNT(*)                                                    AS total_customers,
    SUM(Exited)                                                 AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                    AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2) AS churned_deposits
FROM customer_churn
GROUP BY Geography, Gender
ORDER BY churn_rate_pct DESC;


-- Q5: Churn Rate & Deposit Loss by Age Group
SELECT
    age_group,
    COUNT(*)                                                    AS total_customers,
    SUM(Exited)                                                 AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                    AS churn_rate_pct,
    ROUND(AVG(Balance), 2)                                      AS avg_balance,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2) AS churned_deposits
FROM customer_churn
GROUP BY age_group
ORDER BY churn_rate_pct DESC;


-- Q6: Churn Rate across Customer Tenure Bands
SELECT
    tenure_band,
    COUNT(*)                                                    AS total_customers,
    SUM(Exited)                                                 AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                    AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2) AS churned_deposits
FROM customer_churn
GROUP BY tenure_band
ORDER BY tenure_band;


-- ============================================================================
-- INTERMEDIATE QUERIES (Behavioral Drivers, CASE Segmentation & High-Balance)
-- ============================================================================

-- Q7: Product Depth Paradox (NumOfProducts & Product Segment)
SELECT
    NumOfProducts,
    product_segment,
    COUNT(*)                                                    AS total_customers,
    SUM(Exited)                                                 AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                    AS churn_rate_pct,
    ROUND(AVG(Balance), 2)                                      AS avg_balance,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2) AS churned_deposits
FROM customer_churn
GROUP BY NumOfProducts, product_segment
ORDER BY NumOfProducts;


-- Q8: Engagement Matrix (Active Membership x Credit Card Ownership)
SELECT
    CASE WHEN IsActiveMember = 1 THEN 'Active' ELSE 'Inactive' END AS activity_status,
    CASE WHEN HasCrCard = 1 THEN 'Has Card' ELSE 'No Card' END     AS card_status,
    COUNT(*)                                                       AS total_customers,
    SUM(Exited)                                                    AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                       AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2)    AS churned_deposits
FROM customer_churn
GROUP BY IsActiveMember, HasCrCard
ORDER BY churn_rate_pct DESC;


-- Q9: Zero-Balance vs. Funded Deposit Tiers
SELECT
    balance_band,
    COUNT(*)                                                    AS total_customers,
    SUM(Exited)                                                 AS churned_customers,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                    AS churn_rate_pct,
    ROUND(AVG(Balance), 2)                                      AS avg_balance,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2) AS churned_deposits
FROM customer_churn
GROUP BY balance_band
ORDER BY churned_deposits DESC;


-- Q10: CASE-Based Strategic Customer Value Tiers
WITH total_loss AS (
    SELECT SUM(Balance) AS total_churned_deposits
    FROM customer_churn
    WHERE Exited = 1
),
tiered_customers AS (
    SELECT
        CASE
            WHEN Balance >= 140000 THEN 'Tier 1: High-Value (140K+)'
            WHEN Balance >= 100000 THEN 'Tier 2: Upper-Core (100K-140K)'
            WHEN Balance > 0       THEN 'Tier 3: Funded (<100K)'
            ELSE                        'Tier 4: Zero-Balance (0)'
        END AS value_tier,
        Exited,
        Balance
    FROM customer_churn
)
SELECT
    tc.value_tier,
    COUNT(*)                                                                  AS total_customers,
    SUM(tc.Exited)                                                            AS churned_customers,
    ROUND(100.0 * SUM(tc.Exited) / COUNT(*), 2)                               AS churn_rate_pct,
    ROUND(SUM(CASE WHEN tc.Exited = 1 THEN tc.Balance ELSE 0 END), 2)         AS churned_deposits,
    ROUND(100.0 * SUM(CASE WHEN tc.Exited = 1 THEN tc.Balance ELSE 0 END) / MAX(tl.total_churned_deposits), 2) AS share_of_lost_deposits_pct
FROM tiered_customers tc
CROSS JOIN total_loss tl
GROUP BY tc.value_tier
ORDER BY tc.value_tier;


-- Q11: High-Balance Churners (Balance >= 100,000) Breakdown by Country & Activity
SELECT
    Geography,
    CASE WHEN IsActiveMember = 1 THEN 'Active' ELSE 'Inactive' END AS activity_status,
    COUNT(*)                                                       AS high_bal_customers,
    SUM(Exited)                                                    AS high_bal_churners,
    ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                       AS churn_rate_pct,
    ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2)    AS churned_deposits
FROM customer_churn
WHERE Balance >= 100000
GROUP BY Geography, IsActiveMember
ORDER BY churned_deposits DESC;


-- ============================================================================
-- ADVANCED QUERIES (CTEs, Window Functions, Ranking & Actionable Targeting)
-- ============================================================================

-- Q12: CTE + Window Functions — Country Share of Customers vs. Churn vs. Lost Deposits
WITH geo_stats AS (
    SELECT
        Geography,
        COUNT(*)                                                    AS customers,
        SUM(Exited)                                                 AS churners,
        ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                    AS churn_rate_pct,
        ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2) AS churned_deposits
    FROM customer_churn
    GROUP BY Geography
)
SELECT
    Geography,
    customers,
    ROUND(100.0 * customers / SUM(customers) OVER (), 2)               AS pct_of_customers,
    churners,
    ROUND(100.0 * churners / SUM(churners) OVER (), 2)                 AS pct_of_churners,
    churn_rate_pct,
    churned_deposits,
    ROUND(100.0 * churned_deposits / SUM(churned_deposits) OVER (), 2) AS pct_of_lost_deposits
FROM geo_stats
ORDER BY pct_of_lost_deposits DESC;


-- Q13: CTE + DENSE_RANK — Ranking Highest-Risk Multi-Attribute Segments (min 30 customers)
WITH segment_risk AS (
    SELECT
        Geography,
        age_group,
        CASE WHEN IsActiveMember = 1 THEN 'Active' ELSE 'Inactive' END AS activity_status,
        COUNT(*)                                                       AS customers,
        SUM(Exited)                                                    AS churners,
        ROUND(100.0 * SUM(Exited) / COUNT(*), 2)                       AS churn_rate_pct,
        ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2)    AS churned_deposits
    FROM customer_churn
    GROUP BY Geography, age_group, IsActiveMember
    HAVING COUNT(*) >= 30
)
SELECT
    DENSE_RANK() OVER (ORDER BY churn_rate_pct DESC)   AS risk_rank,
    DENSE_RANK() OVER (ORDER BY churned_deposits DESC) AS deposit_loss_rank,
    Geography,
    age_group,
    activity_status,
    customers,
    churners,
    churn_rate_pct,
    churned_deposits
FROM segment_risk
ORDER BY risk_rank
LIMIT 12;


-- Q14: ROW_NUMBER Partitioned Window — Top 3 Highest-Balance Churned Customers per Country
WITH ranked_churners AS (
    SELECT
        Geography,
        CustomerId,
        Age,
        Gender,
        NumOfProducts,
        IsActiveMember,
        Balance,
        ROW_NUMBER() OVER (PARTITION BY Geography ORDER BY Balance DESC) AS country_bal_rank
    FROM customer_churn
    WHERE Exited = 1
)
SELECT
    Geography,
    country_bal_rank,
    CustomerId,
    Age,
    Gender,
    NumOfProducts,
    IsActiveMember,
    Balance
FROM ranked_churners
WHERE country_bal_rank <= 3
ORDER BY Geography, country_bal_rank;


-- Q15: Pareto Cumulative Share of Lost Deposits across Risk Segments
WITH seg_deposits AS (
    SELECT
        Geography,
        product_segment,
        CASE WHEN IsActiveMember = 1 THEN 'Active' ELSE 'Inactive' END AS activity_status,
        SUM(Exited)                                                    AS churners,
        ROUND(SUM(CASE WHEN Exited = 1 THEN Balance ELSE 0 END), 2)    AS churned_deposits
    FROM customer_churn
    GROUP BY Geography, product_segment, IsActiveMember
),
ranked_pareto AS (
    SELECT
        *,
        SUM(churned_deposits) OVER () AS total_lost_deposits,
        SUM(churned_deposits) OVER (ORDER BY churned_deposits DESC ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_lost_deposits
    FROM seg_deposits
)
SELECT
    Geography,
    product_segment,
    activity_status,
    churners,
    churned_deposits,
    ROUND(100.0 * churned_deposits / total_lost_deposits, 2)     AS segment_share_pct,
    ROUND(100.0 * cumulative_lost_deposits / total_lost_deposits, 2) AS cumulative_share_pct
FROM ranked_pareto
ORDER BY churned_deposits DESC
LIMIT 10;


-- Q16: Actionable Retention Target Pool (Currently Retained High-Risk, High-Balance Customers)
WITH active_targets AS (
    SELECT
        CustomerId,
        Geography,
        Age,
        age_group,
        NumOfProducts,
        IsActiveMember,
        Balance,
        CASE
            WHEN Geography = 'Germany' AND Age BETWEEN 45 AND 60 AND IsActiveMember = 0 AND Balance >= 100000
                THEN 'P1: Germany Inactive Mid-Age High-Bal'
            WHEN NumOfProducts >= 3 AND Balance >= 100000
                THEN 'P2: Multi-Product (3+) High-Bal'
            WHEN Age BETWEEN 45 AND 60 AND IsActiveMember = 0 AND Balance >= 100000
                THEN 'P3: Non-Germany Inactive Mid-Age High-Bal'
            ELSE 'Other'
        END AS priority_tier
    FROM customer_churn
    WHERE Exited = 0
)
SELECT
    priority_tier,
    COUNT(*)                  AS retained_target_customers,
    ROUND(SUM(Balance), 2)    AS retained_balance_at_risk,
    ROUND(AVG(Balance), 2)    AS avg_balance,
    ROUND(SUM(Balance) * 0.025, 2) AS annual_nim_at_risk_proxy
FROM active_targets
WHERE priority_tier <> 'Other'
GROUP BY priority_tier
ORDER BY priority_tier;
