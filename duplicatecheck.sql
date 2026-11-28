#checks for duplication

    SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customerID) AS unique_customerIDs
FROM project.telco_customer_churn_cleaned;

    SELECT
    customerID,
    COUNT(*) AS IDcount
FROM project.telco_customer_churn
GROUP BY customerID
HAVING COUNT(*) > 1;
