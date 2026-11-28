#Overall churn count 
select count(churn) from project.telco_customer_churn_cleaned;
select churn, count(churn) from project.telco_customer_churn_cleaned group by 1;

#churn rate (%)
select churn, count(*) as count_of_churn, round((count(*) * 100)/(select count(*) from project.telco_customer_churn_cleaned),2) as percentage from project.telco_customer_churn_cleaned group by 1;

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


#COMBINED CUSTOMER CHURN CATEGORY ANALYSIS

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

