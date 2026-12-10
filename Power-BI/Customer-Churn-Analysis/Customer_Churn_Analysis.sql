USE CustomerChurnDB;

SELECT DATABASE();

SELECT COUNT(*) 
FROM customers;
SELECT *
FROM customers
LIMIT 10;

DESCRIBE customers;
SELECT
    Churn,
    COUNT(*) AS Customer_Count
FROM customers
GROUP BY Churn;
SELECT DISTINCT gender FROM customers;

SELECT DISTINCT Contract FROM customers;

SELECT DISTINCT InternetService FROM customers;

SELECT DISTINCT PaymentMethod FROM customers;

SELECT DISTINCT Churn FROM customers;
SELECT
    customerID,
    COUNT(*) AS Duplicate_Count
FROM customers
GROUP BY customerID
HAVING COUNT(*) > 1;
SELECT
    COUNT(*) AS Total_Rows,
    SUM(gender IS NULL) AS Missing_Gender,
    SUM(tenure IS NULL) AS Missing_Tenure,
    SUM(MonthlyCharges IS NULL) AS Missing_MonthlyCharges,
    SUM(TotalCharges IS NULL) AS Missing_TotalCharges,
    SUM(Churn IS NULL) AS Missing_Churn
FROM customers;
SELECT COUNT(*) AS Blank_TotalCharges
FROM customers
WHERE TRIM(TotalCharges) = '';
SELECT *
FROM customers
WHERE
    tenure < 0
    OR MonthlyCharges < 0
    OR SeniorCitizen NOT IN (0, 1)
    OR Churn NOT IN ('Yes', 'No');
    CREATE OR REPLACE VIEW vw_clean_customers AS
SELECT
    customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents,
    tenure,
    PhoneService,
    MultipleLines,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    DeviceProtection,
    TechSupport,
    StreamingTV,
    StreamingMovies,
    Contract,
    PaperlessBilling,
    PaymentMethod,
    MonthlyCharges,

    CAST(
        NULLIF(TRIM(TotalCharges), '')
        AS DECIMAL(10,2)
    ) AS TotalCharges,

    Churn

FROM customers;
SELECT *
FROM customers
LIMIT 20;
SELECT *
FROM customers
WHERE TotalCharges IS NULL;
SELECT COUNT(*) AS Total_Customers
FROM customers;
SELECT COUNT(*) AS Churned_Customers
FROM customers
WHERE Churn = 'Yes';
SELECT COUNT(*) AS Retained_Customers
FROM customers
WHERE Churn = 'No';
SELECT
    ROUND(
        SUM(CASE WHEN Churn = 'Yes' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate_Percentage
FROM customers;
SELECT
    ROUND(
        SUM(CASE WHEN Churn = 'No' THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS Retention_Rate_Percentage
FROM customers;
SELECT
    gender,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers
GROUP BY gender;

SELECT
    Contract,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers
GROUP BY Contract
ORDER BY Churn_Rate DESC;
SELECT
    InternetService,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers
GROUP BY InternetService
ORDER BY Churn_Rate DESC;
SELECT
    PaymentMethod,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers
GROUP BY PaymentMethod
ORDER BY Churn_Rate DESC;
SELECT
    SeniorCitizen,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers
GROUP BY SeniorCitizen;

SELECT
    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS Tenure_Group,

    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers

GROUP BY Tenure_Group

ORDER BY MIN(tenure);

SELECT
    Churn,
    ROUND(AVG(tenure), 2) AS Average_Tenure
FROM customers
GROUP BY Churn;
SELECT
    Churn,
    ROUND(AVG(MonthlyCharges), 2) AS Average_Monthly_Charges
FROM customers
GROUP BY Churn;
SELECT
    SUM(MonthlyCharges) AS Churned_Monthly_Revenue
FROM customers
WHERE Churn = 'Yes';
SELECT
    Contract,
    ROUND(SUM(MonthlyCharges), 2) AS Total_Monthly_Charges
FROM customers
GROUP BY Contract
ORDER BY Total_Monthly_Charges DESC;
SELECT
    Churn,
    ROUND(AVG(TotalCharges), 2) AS Average_Total_Charges
FROM customers
GROUP BY Churn;
SELECT
    TechSupport,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers
GROUP BY TechSupport
ORDER BY Churn_Rate DESC;
SELECT
    OnlineSecurity,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers
GROUP BY OnlineSecurity
ORDER BY Churn_Rate DESC;
SELECT
    PaperlessBilling,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers
GROUP BY PaperlessBilling;
SELECT
    customerID,
    tenure,
    Contract,
    MonthlyCharges,
    InternetService,
    Churn
FROM customers
WHERE
    Contract = 'Month-to-month'
    AND tenure <= 12
    AND MonthlyCharges > 70
    AND Churn = 'Yes'
ORDER BY MonthlyCharges DESC;
SELECT
    Contract,
    InternetService,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers
GROUP BY Contract, InternetService
ORDER BY Churn_Rate DESC;
SELECT
    customerID,
    gender,
    tenure,
    Contract,
    MonthlyCharges,
    TotalCharges
FROM customers
WHERE Churn = 'Yes'
ORDER BY MonthlyCharges DESC
LIMIT 10;
SELECT
    PhoneService,
    OnlineSecurity,
    OnlineBackup,
    TechSupport,
    COUNT(*) AS Total_Customers,
    SUM(Churn = 'Yes') AS Churned_Customers,

    ROUND(
        SUM(Churn = 'Yes') * 100.0 / COUNT(*),
        2
    ) AS Churn_Rate

FROM customers
GROUP BY
    PhoneService,
    OnlineSecurity,
    OnlineBackup,
    TechSupport
ORDER BY Churn_Rate DESC;
CREATE OR REPLACE VIEW vw_churn_analysis AS

SELECT
    customerID,
    gender,
    SeniorCitizen,
    Partner,
    Dependents,
    tenure,

    CASE
        WHEN tenure <= 12 THEN '0-12 Months'
        WHEN tenure <= 24 THEN '13-24 Months'
        WHEN tenure <= 48 THEN '25-48 Months'
        ELSE '49-72 Months'
    END AS Tenure_Group,

    PhoneService,
    InternetService,
    OnlineSecurity,
    OnlineBackup,
    TechSupport,
    Contract,
    PaymentMethod,
    PaperlessBilling,
    MonthlyCharges,
    TotalCharges,
    Churn

FROM customers;
