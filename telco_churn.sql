#selecting from imported table to see content
SELECT *
FROM project.telco_customer_churn;

#column count
SELECT
    COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'project'
AND TABLE_NAME = 'telco_customer_churn';

#row count
SELECT COUNT(*) AS imported_records
FROM project.telco_customer_churn;

#checking data type
DESCRIBE project.telco_customer_churn;


#duplicate check
SELECT
    customerID,
    COUNT(*) AS IDcount
FROM project.telco_customer_churn
GROUP BY customerID
HAVING COUNT(*) > 1;

#duplicate check
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customerID) AS unique_customerIDs
FROM project.telco_customer_churn_cleaned;


#blank checks
SELECT
    COUNT(*) AS total_records,
    SUM(customerID IS NULL OR TRIM(customerID) = '') AS missing_customerID,
    SUM(gender IS NULL OR TRIM(gender) = '') AS missing_gender,
    SUM(SeniorCitizen IS NULL) AS missing_SeniorCitizen,
    SUM(Partner IS NULL OR TRIM(Partner) = '') AS missing_Partner,
    SUM(Dependents IS NULL OR TRIM(Dependents) = '') AS missing_Dependents,
    SUM(tenure IS NULL) AS missing_tenure,
    SUM(PhoneService IS NULL OR TRIM(PhoneService) = '') AS missing_PhoneService,
    SUM(MultipleLines IS NULL OR TRIM(MultipleLines) = '') AS missing_MultipleLines,
    SUM(InternetService IS NULL OR TRIM(InternetService) = '') AS missing_InternetService,
    SUM(OnlineSecurity IS NULL OR TRIM(OnlineSecurity) = '') AS missing_OnlineSecurity,
    SUM(OnlineBackup IS NULL OR TRIM(OnlineBackup) = '') AS missing_OnlineBackup,
    SUM(DeviceProtection IS NULL OR TRIM(DeviceProtection) = '') AS missing_DeviceProtection,
    SUM(TechSupport IS NULL OR TRIM(TechSupport) = '') AS missing_TechSupport,
    SUM(StreamingTV IS NULL OR TRIM(StreamingTV) = '') AS missing_StreamingTV,
    SUM(StreamingMovies IS NULL OR TRIM(StreamingMovies) = '') AS missing_StreamingMovies,
    SUM(Contract IS NULL OR TRIM(Contract) = '') AS missing_Contract,
    SUM(PaperlessBilling IS NULL OR TRIM(PaperlessBilling) = '') AS missing_PaperlessBilling,
    SUM(PaymentMethod IS NULL OR TRIM(PaymentMethod) = '') AS missing_PaymentMethod,
    SUM(MonthlyCharges IS NULL OR TRIM(MonthlyCharges) = '') AS missing_MonthlyCharges,
    SUM(TotalCharges IS NULL OR TRIM(TotalCharges) = '') AS missing_TotalCharges,
    SUM(Churn IS NULL OR TRIM(Churn) = '') AS missing_Churn
FROM project.telco_customer_churn;



#checking for extra spaces
SELECT
    COUNT(*) AS records_with_extra_spaces
FROM project.telco_customer_churn
WHERE customerID <> TRIM(customerID)
   OR gender <> TRIM(gender)
   OR Partner <> TRIM(Partner)
   OR Dependents <> TRIM(Dependents)
   OR Contract <> TRIM(Contract)
   OR PaymentMethod <> TRIM(PaymentMethod);
   
   #all 11 affected customers had zero tenure
SELECT
    customerID,
    tenure,
    MonthlyCharges,
    TotalCharges
FROM project.telco_customer_churn
WHERE tenure = 0;

#checking actual empty column
SELECT
    customerID,
    tenure,
    TotalCharges
FROM project.telco_customer_churn
WHERE TotalCharges IS NULL
   OR TRIM(TotalCharges) = '';
   
#creating a cleaned table copy of the data with more suitable data types
CREATE TABLE project.telco_customer_churn_cleaned (
    customerID VARCHAR(20),
    gender VARCHAR(10),
    SeniorCitizen VARCHAR(3),
    Partner VARCHAR(3),
    Dependents VARCHAR(3),
    tenure INT,
    PhoneService VARCHAR(3),
    MultipleLines VARCHAR(25),
    InternetService VARCHAR(20),
    OnlineSecurity VARCHAR(25),
    OnlineBackup VARCHAR(25),
    DeviceProtection VARCHAR(25),
    TechSupport VARCHAR(25),
    StreamingTV VARCHAR(25),
    StreamingMovies VARCHAR(25),
    Contract VARCHAR(15),
    PaperlessBilling VARCHAR(3),
    PaymentMethod VARCHAR(40),
    MonthlyCharges DECIMAL(10,2),
    TotalCharges DECIMAL(10,2),
    Churn VARCHAR(3),
    TenureGroup VARCHAR(15)
);

#validating the data types in cleaned table
describe project.telco_customer_churn_cleaned;

#populating table, substituting values, trimming whitespaces, treating missing accumulated charges as zero because all 11 affected customers had zero tenure, 
INSERT INTO project.telco_customer_churn_cleaned (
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
    TotalCharges,
    Churn,
    TenureGroup
)
SELECT
    TRIM(customerID),
    TRIM(gender),
    CASE
        WHEN SeniorCitizen = 1 THEN 'Yes'
        WHEN SeniorCitizen = 0 THEN 'No'
        ELSE NULL
    END,
    TRIM(Partner),
    TRIM(Dependents),
    tenure,
    TRIM(PhoneService),
    TRIM(MultipleLines),
    TRIM(InternetService),
    TRIM(OnlineSecurity),
    TRIM(OnlineBackup),
    TRIM(DeviceProtection),
    TRIM(TechSupport),
    TRIM(StreamingTV),
    TRIM(StreamingMovies),
    CASE
        WHEN TRIM(Contract) = 'Month-to-month' THEN 'Monthly'
        WHEN TRIM(Contract) = 'One year' THEN 'Annually'
        WHEN TRIM(Contract) = 'Two year' THEN 'Biennially'
        ELSE TRIM(Contract)
    END,
    TRIM(PaperlessBilling),
    TRIM(PaymentMethod),
    CAST(TRIM(MonthlyCharges) AS DECIMAL(10,2)),
    CASE
        WHEN TotalCharges IS NULL
             OR TRIM(TotalCharges) = ''
        THEN 0.00
        ELSE CAST(TRIM(TotalCharges) AS DECIMAL(10,2))
    END,
    TRIM(Churn),
    CASE
        WHEN tenure BETWEEN 0 AND 12 THEN 'Short'
        WHEN tenure BETWEEN 13 AND 24 THEN 'Intermediate'
        WHEN tenure >= 25 THEN 'Long'
        ELSE NULL
    END
FROM project.telco_customer_churn;

#checking new column count because of the new column inserted
SELECT COUNT(*) AS total_columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'project'
AND TABLE_NAME = 'telco_customer_churn_cleaned';

#counting table rows
select count(*) as total_records from project.telco_customer_churn_cleaned;

#adding primary key
ALTER TABLE project.telco_customer_churn_cleaned
ADD PRIMARY KEY (customerID);

#confirming row count for renamed values 
SELECT
    SeniorCitizen,
    COUNT(*) AS customer_count
FROM project.telco_customer_churn_cleaned
GROUP BY SeniorCitizen;

#checking counts of renamed values
SELECT
    Contract,
    COUNT(*) AS customer_count
FROM project.telco_customer_churn_cleaned
GROUP BY Contract;

#checking completeness of new column values
SELECT
    TenureGroup,
    COUNT(*) AS customer_count
FROM project.telco_customer_churn_cleaned
GROUP BY TenureGroup;

select count(TenureGroup) from project.telco_customer_churn_cleaned;

#checking for substituted values for initial blanks and completeness
SELECT TotalCharges,
    COUNT(*) AS zero_totalcharges
FROM project.telco_customer_churn_cleaned
WHERE tenure = 0
AND TotalCharges = 0.00;

#checks for duplicate
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT customerID) AS unique_customerIDs
FROM project.telco_customer_churn_cleaned;

#substituted/renamed columns
select customerID, SeniorCitizen, Contract, MonthlyCharges, TotalCharges, tenuregroup from project.telco_customer_churn_cleaned;

#cleaned dataset
select * from project.telco_customer_churn_cleaned;

#Overall churn count and churn rate (%)
select count(churn) from project.telco_customer_churn_cleaned;

select churn, count(churn) from project.telco_customer_churn_cleaned group by 1 order by 2 desc;

select churn, count(*) as count_of_churn, round((count(*) * 100)/(select count(*) from 
project.telco_customer_churn_cleaned),2) as percentage from project.telco_customer_churn_cleaned group by 1 order by 2 desc;

SELECT COUNT(*) AS total_customers,
       SUM(Churn = 'Yes') AS churned_customers,
       SUM(Churn = 'No') AS retained_customers,
       ROUND(SUM(Churn = 'Yes') * 100.0 / COUNT(*), 2) AS percentage_churned,
       ROUND(SUM(Churn = 'No') * 100.0 / COUNT(*), 2) AS percentage_retained
FROM project.telco_customer_churn_cleaned;

#churn by gender
select gender, count(churn) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#percentage churn by gender
select gender, count(churn) as churn_count, round(count(*) * 100/ (select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes' ),2) as churned_gender_percentage 
from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;

#senior citizens churn 
select SeniorCitizen, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#senior citizens churn percentage
select SeniorCitizen, count(*) as churn_count, round((count(*) * 100.0 )/ (select count(*) from project.telco_customer_churn_cleaned where churn = 'yes'), 2) 
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;

#partner churn
select Partner, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#partner churn percentage
select Partner, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;

#Dependents churn
select Dependents, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Dependents churn percentage
select Dependents, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;

#Churn by tenure group
select tenuregroup, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by tenure group 
select tenuregroup, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;

#Churn by Contract
select Contract, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by Contract 
select Contract, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;

#Churn by PaperlessBilling
select PaperlessBilling, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by PaperlessBilling 
select PaperlessBilling, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;




#Churn by PaymentMethod
select PaymentMethod, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by PaymentMethod 
select PaymentMethod, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;


#Churn by PhoneService
select PhoneService, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by PhoneService 
select PhoneService, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;


#Churn by InternetService
select InternetService, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by InternetService 
select InternetService, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;


#Churn by TechSupport
select TechSupport, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by TechSupport 
select TechSupport, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;


#Churn by StreamingTV
select StreamingTV, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by StreamingTV 
select StreamingTV, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;

#Churn by StreamingMovies
select StreamingMovies, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by StreamingMovies 
select StreamingMovies, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;


#Churn by OnlineSecurity
select OnlineSecurity, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by OnlineSecurity 
select OnlineSecurity, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;


#Churn by MultipleLines
select MultipleLines, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by MultipleLines 
select MultipleLines, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;


#Churn by OnlineBackup
select OnlineBackup, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by OnlineBackup 
select OnlineBackup, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;

#Churn by DeviceProtection
select DeviceProtection, count(*) as churn_count from project.telco_customer_churn_cleaned where churn = 'Yes' group by 1 order by 2 desc;
#Percentage Churn by DeviceProtection 
select DeviceProtection, count(*) as churn_count, round(count(*) * 100/(select count(*) from project.telco_customer_churn_cleaned where churn = 'Yes'),2)
as churned_percentage from project.telco_customer_churn_cleaned where churn = 'yes' group by 1 order by 2 desc;

#Average monthly charges
select AVG(MonthlyCharges) as Averagecharge from project.telco_customer_churn_cleaned where churn = 'Yes';

#Average monthly charges for churned vs retained customers
SELECT
    COUNT(*) AS total_customers,
    ROUND(
        AVG(CASE
            WHEN Churn = 'Yes' THEN MonthlyCharges
        END), 2
    ) AS avg_monthly_charges_churned,
    ROUND(
        AVG(CASE
            WHEN Churn = 'No' THEN MonthlyCharges
        END), 2
    ) AS avg_monthly_charges_retained
FROM project.telco_customer_churn_cleaned;


-- COMBINED CUSTOMER CHURN CATEGORY ANALYSIS
-- Percentage denominator: all 1,869 churned customers

WITH churn_category_data AS (

    -- DEMOGRAPHICS
    SELECT 'Demographics' AS Analysis_Area,
           'Gender' AS Variable,
           gender AS Category
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Demographics', 'SeniorCitizen', SeniorCitizen
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Demographics', 'Partner', Partner
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Demographics', 'Dependents', Dependents
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    -- CUSTOMER ACCOUNT
    SELECT 'Customer Account', 'TenureGroup', TenureGroup
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Customer Account', 'Contract', Contract
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Customer Account', 'PaperlessBilling', PaperlessBilling
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Customer Account', 'PaymentMethod', PaymentMethod
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    -- SERVICES
    SELECT 'Services', 'PhoneService', PhoneService
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Services', 'MultipleLines', MultipleLines
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Services', 'InternetService', InternetService
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Services', 'OnlineSecurity', OnlineSecurity
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Services', 'OnlineBackup', OnlineBackup
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Services', 'DeviceProtection', DeviceProtection
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Services', 'TechSupport', TechSupport
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Services', 'StreamingTV', StreamingTV
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'

    UNION ALL

    SELECT 'Services', 'StreamingMovies', StreamingMovies
    FROM project.telco_customer_churn_cleaned
    WHERE Churn = 'Yes'
)

SELECT
    Analysis_Area,
    Variable,
    Category,
    COUNT(*) AS Churned_Customers,

    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*)
         FROM project.telco_customer_churn_cleaned
         WHERE Churn = 'Yes'),
        2
    ) AS Percentage_of_Churned_Customers

FROM churn_category_data

GROUP BY Analysis_Area, Variable, Category

ORDER BY Analysis_Area, Variable, Churned_Customers DESC;

