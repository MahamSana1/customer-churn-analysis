-- 1. Total number of customers
SELECT COUNT(*) AS total_customers
FROM customers;

-- 2. View all column names and data types
PRAGMA table_info(customers);

-- 3. The first 10 records
SELECT *
FROM customers
LIMIT 10;

-- 4. Count customers by churn status
SELECT
    Churn,
    COUNT(*) AS total_customers
FROM customers
GROUP BY Churn;

-- 5. Calculate overall churn rate
SELECT
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers;

-- 6. Analyse churn by contract type

SELECT
    Contract,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY Contract
ORDER BY churn_rate DESC;

-- 7. Analyse churn by payment method

SELECT
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY PaymentMethod
ORDER BY churn_rate DESC;

-- 8. Analyse churn by internet service

SELECT
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY InternetService
ORDER BY churn_rate DESC;

-- 9. Analyse churn by customer tenure group

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate

FROM customers
GROUP BY tenure_group
ORDER BY MIN(tenure);

-- 10. Analyse churn by online security

SELECT
    OnlineSecurity,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate
FROM customers
GROUP BY OnlineSecurity
ORDER BY churn_rate DESC;

-- 11. Analyse churn by tech support

SELECT
    TechSupport,
    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate

FROM customers
GROUP BY TechSupport
ORDER BY churn_rate DESC;

-- 12. Analyse churn by online backup

SELECT
    OnlineBackup,
    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate

FROM customers
GROUP BY OnlineBackup
ORDER BY churn_rate DESC;

-- 13. Analyse churn by device protection

SELECT
    DeviceProtection,
    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate

FROM customers
GROUP BY DeviceProtection
ORDER BY churn_rate DESC;

-- 14. Analyse churn by paperless billing

SELECT
    PaperlessBilling,
    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate

FROM customers
GROUP BY PaperlessBilling
ORDER BY churn_rate DESC;

-- 15. Analyse churn by senior citizen status

SELECT
    SeniorCitizen,
    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate

FROM customers
GROUP BY SeniorCitizen
ORDER BY churn_rate DESC;

-- 16. Analyse churn by dependents

SELECT
    Dependents,
    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate

FROM customers
GROUP BY Dependents
ORDER BY churn_rate DESC;

-- 17. Analyse churn by partner status

SELECT
    Partner,
    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate

FROM customers
GROUP BY Partner
ORDER BY churn_rate DESC;

-- 18. Analyse churn by gender

SELECT
    gender,
    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS churn_rate

FROM customers
GROUP BY gender
ORDER BY churn_rate DESC;

-- 19. Compare monthly charges by churn status

SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(MonthlyCharges), 2) AS average_monthly_charges,
    ROUND(MIN(MonthlyCharges), 2) AS minimum_monthly_charges,
    ROUND(MAX(MonthlyCharges), 2) AS maximum_monthly_charges
FROM customers
GROUP BY Churn;

-- 20. Compare total charges by churn status

SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(TotalCharges), 2) AS average_total_charges,
    ROUND(MIN(TotalCharges), 2) AS minimum_total_charges,
    ROUND(MAX(TotalCharges), 2) AS maximum_total_charges
FROM customers
GROUP BY Churn;

-- 21. Compare average tenure by churn status

SELECT
    Churn,
    COUNT(*) AS total_customers,
    ROUND(AVG(tenure), 2) AS average_tenure,
    ROUND(MIN(tenure), 2) AS minimum_tenure,
    ROUND(MAX(tenure), 2) AS maximum_tenure
FROM customers
GROUP BY Churn;

-- 22. Analyse churn among customers with multiple risk factors

SELECT
    Contract,
    PaymentMethod,
    InternetService,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate
FROM customers
WHERE Contract = 'Month-to-month'
  AND PaymentMethod = 'Electronic check'
  AND InternetService = 'Fiber optic'
GROUP BY Contract, PaymentMethod, InternetService;

-- 23. Identify the 10 customers with the highest monthly charges

SELECT
    customerID,
    Contract,
    InternetService,
    MonthlyCharges,
    Churn
FROM customers
ORDER BY MonthlyCharges DESC
LIMIT 10;

-- 24. Identify high-paying churned customers

SELECT
    customerID,
    tenure,
    Contract,
    InternetService,
    MonthlyCharges,
    TotalCharges
FROM customers
WHERE Churn = 'Yes'
  AND MonthlyCharges > 90
ORDER BY MonthlyCharges DESC;

-- 25. Analyse churn by monthly charge groups

SELECT
    CASE
        WHEN MonthlyCharges < 35 THEN 'Low Charges'
        WHEN MonthlyCharges < 70 THEN 'Medium Charges'
        ELSE 'High Charges'
    END AS charge_group,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate

FROM customers
GROUP BY charge_group
ORDER BY
    CASE charge_group
        WHEN 'Low Charges' THEN 1
        WHEN 'Medium Charges' THEN 2
        ELSE 3
    END;


-- 26. Analyse churn by tenure group and contract type

SELECT
    Contract,

    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS tenure_group,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate

FROM customers

GROUP BY Contract, tenure_group
ORDER BY Contract, MIN(tenure);



-- 27. Identify common customer profiles

SELECT
    Contract,
    InternetService,
    PaymentMethod,
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,
    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate

FROM customers

GROUP BY
    Contract,
    InternetService,
    PaymentMethod

ORDER BY total_customers DESC

LIMIT 10;

-- 28. Find customer profiles with the highest churn rates

SELECT
    Contract,
    InternetService,
    PaymentMethod,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate

FROM customers

GROUP BY
    Contract,
    InternetService,
    PaymentMethod

HAVING COUNT(*) >= 100

ORDER BY churn_rate DESC

LIMIT 10;


-- 29. Categorise customers by contract type

SELECT
    Contract,

    CASE
        WHEN Contract = 'Month-to-month' THEN 'High Flexibility'
        WHEN Contract = 'One year' THEN 'Medium Commitment'
        WHEN Contract = 'Two year' THEN 'Long Commitment'
    END AS Contract_Category,

    COUNT(*) AS total_customers,

    SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        AS churned_customers,

    ROUND(
        100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS churn_rate

FROM customers

GROUP BY Contract

ORDER BY churn_rate DESC;

-- 30. Calculate churn rate using a CTE

WITH ChurnSummary AS (
    SELECT
        Contract,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            AS churned_customers
    FROM customers
    GROUP BY Contract
)

SELECT
    Contract,
    total_customers,
    churned_customers,

    ROUND(
        100.0 * churned_customers / total_customers, 2
    ) AS churn_rate

FROM ChurnSummary
ORDER BY churn_rate DESC;


-- 31. Churn analysis by tenure group using a CTE

WITH TenureSummary AS (
    SELECT
        CASE
            WHEN tenure <= 12 THEN '0-12 Months'
            WHEN tenure <= 24 THEN '13-24 Months'
            WHEN tenure <= 48 THEN '25-48 Months'
            ELSE '49-72 Months'
        END AS tenure_group,

        COUNT(*) AS total_customers,

        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            AS churned_customers

    FROM customers
    GROUP BY tenure_group
)

SELECT
    tenure_group,
    total_customers,
    churned_customers,

    ROUND(
        100.0 * churned_customers / total_customers, 2
    ) AS churn_rate

FROM TenureSummary
ORDER BY
    CASE tenure_group
        WHEN '0-12 Months' THEN 1
        WHEN '13-24 Months' THEN 2
        WHEN '25-48 Months' THEN 3
        WHEN '49-72 Months' THEN 4
    END;


-- 32. Calculate each contract's percentage of total customers

SELECT
    Contract,
    COUNT(*) AS total_customers,

    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2
    ) AS customer_percentage

FROM customers
GROUP BY Contract
ORDER BY customer_percentage DESC;

-- 33. Calculate cumulative percentage of customers by contract

WITH ContractSummary AS (
    SELECT
        Contract,
        COUNT(*) AS total_customers
    FROM customers
    GROUP BY Contract
)

SELECT
    Contract,
    total_customers,

    ROUND(
        100.0 * total_customers /
        SUM(total_customers) OVER (), 2
    ) AS customer_percentage,

    ROUND(
        100.0 * SUM(total_customers) OVER (
            ORDER BY total_customers DESC
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ) /
        SUM(total_customers) OVER (), 2
    ) AS cumulative_percentage

FROM ContractSummary
ORDER BY total_customers DESC;


-- 34. Rank contract types by churn rate

WITH ContractChurn AS (
    SELECT
        Contract,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            AS churned_customers,

        ROUND(
            100.0 * SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            / COUNT(*), 2
        ) AS churn_rate

    FROM customers
    GROUP BY Contract
)

SELECT
    Contract,
    total_customers,
    churned_customers,
    churn_rate,

    RANK() OVER (ORDER BY churn_rate DESC) AS churn_rank

FROM ContractChurn;

-- 35. Compare contract churn rates with overall churn rate

WITH ContractChurn AS (
    SELECT
        Contract,
        COUNT(*) AS total_customers,

        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
            AS churned_customers

    FROM customers
    GROUP BY Contract
),

OverallChurn AS (
    SELECT
        100.0 * SUM(
            CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END
        ) / COUNT(*) AS overall_churn_rate
    FROM customers
)

SELECT
    c.Contract,
    c.total_customers,
    c.churned_customers,

    ROUND(
        100.0 * c.churned_customers / c.total_customers, 2
    ) AS contract_churn_rate,

    ROUND(o.overall_churn_rate, 2) AS overall_churn_rate,

    ROUND(
        100.0 * c.churned_customers / c.total_customers
        - o.overall_churn_rate, 2
    ) AS difference_from_overall

FROM ContractChurn c
CROSS JOIN OverallChurn o
ORDER BY contract_churn_rate DESC;


-- 36. Identify customers in a high-churn profile

SELECT
    customerID,
    gender,
    tenure,
    Contract,
    InternetService,
    PaymentMethod,
    MonthlyCharges,
    Churn

FROM customers

WHERE Contract = 'Month-to-month'
AND InternetService = 'Fiber optic'
AND PaymentMethod = 'Electronic check'

ORDER BY MonthlyCharges DESC;