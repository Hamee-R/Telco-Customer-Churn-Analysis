# Telco Customer Churn Analysis: Customer Retention Insights
#### Data Cleaning & Analysis: MySQL | Data Visualisation: Microsoft Excel

## Introduction

The Telco Customer Churn dataset contains information on 7,043 customers across 21 columns, covering customer demographics, account information, subscribed services, billing details and churn status. The dataset includes attributes such as CustomerID, Gender, SeniorCitizen, Partner, Dependents, Tenure, PhoneService, MultipleLines, InternetService, OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV, StreamingMovies, Contract, PaperlessBilling, PaymentMethod, MonthlyCharges, TotalCharges and Churn.

The dataset provides information about customers who have either stayed with or discontinued the telecommunications company's services. It offers an opportunity to examine customer behaviour, identify patterns associated with churn and understand the characteristics of customers who are more likely to leave.

## Objectives

The primary objective of this project is to analyse the Telco Customer Churn dataset to identify patterns and factors associated with customer retention and attrition.

The specific objectives are to:

1. Examine the overall number and percentage of customers who have churned and those who have remained.

2. Analyse customer churn across demographic categories such as gender, senior citizenship, partner status and dependents.

3. Investigate the relationship between customer account characteristics, including tenure, contract type, paperless billing and payment method, and churn.

4. Examine how subscribed services, such as internet service, online security, technical support and streaming services, relate to customer churn.

5. Identify customer groups with higher churn rates and provide data-driven recommendations to improve customer retention.

6. Provide actionable, data-driven retention recommendations and present findings in a one-page Excel dashboard.
   
## Dataset Source

The dataset is provided in CSV format and contains 7,043 rows (customer records) and 21 columns (attributes). It was obtained from Kaggle and is publicly available through the following link:
https://www.kaggle.com/datasets/blastchar/telco-customer-churn

## Tools

MySQL: Used for data importation, data quality assessment, data cleaning, data type conversion, transformation and exploratory data analysis (EDA).

Microsoft Excel: Used exclusively for data visualisation, including PivotTables, PivotCharts and the development of a one-page customer churn dashboard.

## Data Cleaning

The data cleaning process was performed in MySQL to improve data quality, ensure consistency and prepare the dataset for analysis.

The original imported table, project.telco_customer_churn, was retained as the source table. A separate table, project.telco_customer_churn_cleaned, was created to hold the cleaned and transformed data.

* **Duplicate Check:** Verified uniqueness of `customerID` (`7,043` total records matching `7,043` distinct `customerID` values, with zero duplicates).
* **Missing / Blank Values (`TotalCharges`):** Identified **11 rows** where `TotalCharges` was blank/empty. All 11 records had `tenure = 0` (new customers with no accumulated billing yet), so blank values were converted to `0.00` (`DECIMAL(10,2)`).
* **Whitespace Trimming:** Applied `TRIM()` across text and numeric-string fields before casting so leading/trailing spaces did not distort grouping or type conversion.
* **Data Type Conversion:** Stored text fields as `VARCHAR`, `tenure` as `INT`, and `MonthlyCharges` and `TotalCharges` as `DECIMAL(10,2)`.
* **Value Standardization & Feature Engineering:**
  * Converted `SeniorCitizen` from `0` / `1` to `No` / `Yes`.
  * Standardized `Contract` labels: `Month-to-month` → `Monthly`, `One year` → `Annually`, `Two year` → `Biennially`.
  * Created `TenureGroup` using `CASE`: `0–12` months = `Short`, `13–24` months = `Intermediate`, `25+` months = `Long`.

## Exploratory Data Analysis (EDA)

Exploratory Data Analysis (EDA) techniques are applied to examine the dataset, understand the distribution of customer characteristics and identify patterns and relationships between the variables and customer churn.

The analysis is conducted using SQL queries involving functions and clauses such as SELECT, WHERE, GROUP BY, ORDER BY, COUNT and AVG. The findings are organised into three major areas:

Demographics: Analysis of churn across gender, senior citizenship, partner status and dependents.

Customer Account: Examination of tenure groups, contract types, paperless billing and payment methods in relation to churn.

Services: Investigation of churn patterns across phone services, internet subscriptions, online security, online backup, device protection, technical support and streaming services.

The results of the analysis will be used to identify key churn patterns, highlight areas of concern and develop recommendations for improving customer retention.


## Checking for empty rows and blanks:

11 Blank rows were detected. All 11 affected customers had zero tenure, resulting in missing accumulated charges.

<img width="1359" height="829" alt="image" src="https://github.com/user-attachments/assets/2ab1a442-b35c-4a82-922b-e0807fafefee" />


## Checking for duplicates

This check was performed to identify any recurring values in the customerID column. Since each customer should have a unique identifier, duplicate customer IDs were checked to ensure that every record represents a distinct customer.
Any duplicates identified would need to be investigated and removed to maintain data accuracy and consistency.

<img width="1353" height="819" alt="image" src="https://github.com/user-attachments/assets/86b37cd4-3e70-48fb-955d-193054efc2e5" />


### Creation of the Cleaned Dataset

A separate table, `telco_customer_churn_cleaned`, was created in MySQL to store the cleaned dataset while preserving the original imported table.

The cleaned dataset contains 22 columns: the original 21 attributes and the additional TenureGroup column.

The cleaned table uses appropriate data types for each column. Text attributes were assigned VARCHAR data types, tenure was stored as INT, and MonthlyCharges and TotalCharges were converted to DECIMAL(10,2).

The cleaning process also included trimming unnecessary spaces, converting SeniorCitizen values from 0/1 to No/Yes, replacing the 11 blank TotalCharges entries with 0.00 because all 11 affected customers had zero tenure, creating tenure categories and standardising contract values.

<img width="1347" height="856" alt="image" src="https://github.com/user-attachments/assets/23309c9f-f173-494d-b15e-ffc8bced61d7" />

### Validation of the Cleaned Dataset

After the cleaning process, SQL queries were used to validate the resulting table, confirm the number of records,columns and new data types.

<img width="1348" height="682" alt="image" src="https://github.com/user-attachments/assets/8dddc543-b888-4342-a56e-9ae3551b1d47" />

<img width="1349" height="832" alt="image" src="https://github.com/user-attachments/assets/bbeac4fd-42d7-4279-86ec-f8a0757968cf" />

<img width="1343" height="827" alt="image" src="https://github.com/user-attachments/assets/7798fbab-9043-4d1b-a3ba-f3568d85a54b" />


## SQL-Based Customer Churn Analysis
The analysis examined the distribution of churned customers across three major categories: Demographics, Customer Account and Services. Customer counts and percentage distributions were calculated for each column to identify the categories most represented among the 1,869 customers who churned.

###  Overall churn count and churn rate (%)
The overall churn analysis was conducted to determine the number of customers who discontinued the company's services compared to those who remained. The analysis also calculated the percentage distribution of both customer groups within the total customer population.
The dataset contains 7,043 customers, out of which 1,869 customers churned, while 5,174 customers were retained.

<img width="1343" height="826" alt="image" src="https://github.com/user-attachments/assets/e33b944f-738a-412c-9316-24663e4ca054" />

### Demographics
The analysis covered **Gender, SeniorCitizen, Partner and Dependents** to examine the demographic distribution of customers who discontinued the company's services.

<img width="1335" height="828" alt="image" src="https://github.com/user-attachments/assets/a8fd046f-1939-4fe2-903e-9eec81acaf80" />

### Customer Account
The analysis covered **TenureGroup, Contract, PaperlessBilling and PaymentMethod** to examine the account characteristics and payment preferences of churned customers.

<img width="1339" height="816" alt="image" src="https://github.com/user-attachments/assets/cb6bbc63-f3ea-4fa2-8693-93aa10c18606" />

<img width="1341" height="815" alt="image" src="https://github.com/user-attachments/assets/d9ae17be-158b-4f45-be3a-c99107c63d5f" />


### Services
The analysis covered **PhoneService, MultipleLines, InternetService, OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV and StreamingMovies** to examine the service subscriptions of customers who churned.


<img width="1336" height="814" alt="image" src="https://github.com/user-attachments/assets/64b4f177-d519-489e-8e68-caed43cb5af8" />


For each column, the number of churned customers and their percentage contribution to the total churn population were calculated to identify the categories most represented among customers who left.

## Data Representation

After completing the data cleaning and analysis in MySQL, the cleaned dataset and SQL analysis results were exported to Microsoft Excel for visualisation.

Excel was used to present the findings through charts and the project dashboard, covering Demographics, Customer Account and Services.

**Interpretation:** In this analysis, **No** represents customers who stayed with the company (Retained), while **Yes** represents customers who left the company (Churned).

From the SQL analysis, out of 7,043 customers, **1,869 (26.54%) churned**, while **5,174 (73.46%) were retained**. The results were presented visually in Excel to make the customer churn distribution easier to understand.

<img width="1919" height="737" alt="image" src="https://github.com/user-attachments/assets/ea57e01d-804b-40ee-9e37-9d79b25b24ea" />


## Demographics

Gender: Churn was almost evenly distributed between females, with 939 (50.24%), and males, with 930 (49.76%).

Partner: Customers without partners accounted for 1,200 (64.21%) of churned customers, compared to 669 (35.79%) who had partners.

Dependents: Most churned customers, 1,543 (82.56%), had no dependents, while 326 (17.44%) had dependents.

Senior Citizens: Non-senior citizens accounted for 1,393 (74.53%) of churned customers, while senior citizens accounted for 476 (25.47%).

<img width="1167" height="705" alt="image" src="https://github.com/user-attachments/assets/ce6944f8-b588-402c-a57b-e844a2c75d51" />

<img width="1140" height="705" alt="image" src="https://github.com/user-attachments/assets/240b8ed1-4609-41a2-aed2-81d57932d089" />


## Customer Account

Contract: Monthly contract customers made up the largest share of churn, with 1,655 (88.55%), compared to Annually (166; 8.88%) and Biennially (48; 2.57%).

Tenure Group: Customers in the Short tenure group accounted for 1,037 (55.48%) of churn, followed by Long tenure customers (538; 28.79%) and Intermediate tenure customers (294; 15.73%).

Paperless Billing: A larger proportion of churned customers used paperless billing, accounting for 1,400 (74.91%), while 469 (25.09%) did not.

Payment Method: Electronic check users accounted for the largest share of churn, with 1,071 (57.30%). This was followed by mailed check (308; 16.48%), automatic bank transfer (258; 13.80%) and automatic credit card payment (232; 12.41%).

<img width="1217" height="704" alt="image" src="https://github.com/user-attachments/assets/851525d4-c752-490d-8e54-f86751afddcc" />

<img width="1262" height="741" alt="image" src="https://github.com/user-attachments/assets/c1665188-dd10-4cc1-a8f1-2d89b5ab9817" />

## Services

Internet Service: Fiber optic customers represented the largest share of churned customers, with 1,297 (69.40%), followed by DSL customers (459; 24.56%). Customers without internet service accounted for 113 (6.05%).

Phone Service: Most churned customers, 1,699 (90.90%), subscribed to phone service, while 170 (9.10%) did not.

Multiple Lines: Customers with multiple lines accounted for 850 (45.48%), while those without multiple lines accounted for 849 (45.43%). The remaining 170 (9.10%) had no phone service.

Online Security: A total of 1,461 (78.17%) churned customers did not subscribe to online security, while 295 (15.78%) did. The remaining 113 (6.05%) had no internet service.

Online Backup: Customers without online backup accounted for 1,233 (65.97%), while 523 (27.98%) subscribed to it. Another 113 (6.05%) had no internet service.

Device Protection: A total of 1,211 (64.79%) churned customers did not have device protection, compared to 545 (29.16%) who subscribed to it. The remaining 113 (6.05%) had no internet service.

Tech Support: Customers without tech support accounted for 1,446 (77.37%) of churned customers, while 310 (16.59%) subscribed to the service. Another 113 (6.05%) had no internet service.

Streaming TV and Movies: Customers were almost evenly distributed between those without and with streaming subscriptions. For Streaming TV, 942 (50.40%) did not subscribe, while 814 (43.55%) did. For Streaming Movies, 938 (50.19%) did not subscribe, while 818 (43.77%) did. In both categories, 113 (6.05%) had no internet service.

<img width="1194" height="736" alt="image" src="https://github.com/user-attachments/assets/35e9c91b-62fa-4e9f-adc0-3a47e35530f5" />

<img width="1166" height="697" alt="image" src="https://github.com/user-attachments/assets/3f8bc86a-c32e-448f-a2be-2ce5cb0b4b7f" />

<img width="1154" height="703" alt="image" src="https://github.com/user-attachments/assets/281f5ff2-f33d-4971-8bcc-7cb6a910edeb" />


### Average Monthly Charges: Churned vs Retained

The analysis compared the average monthly charges of customers who left the company with those who stayed. The results showed that churned customers paid an average of **₦74.44 per month**, while retained customers paid **₦61.27 per month**.

This represents a difference of **₦13.17** between the two groups, with churned customers paying more on average.

*Note: The original dataset does not specify a currency. Nigerian naira (₦) is used here as an assumption for presentation purposes; the original values were not converted.*

<img width="714" height="354" alt="image" src="https://github.com/user-attachments/assets/922a59ec-95eb-45ce-9658-0ab08d24d5d8" />

## **Overall Observation**
The results show that monthly contract customers, customers in the Short tenure group, electronic check users and customers without certain additional services accounted for notable proportions of the churned population. These findings highlight areas the company could investigate further when developing customer retention strategies.

## Recommendations

Based on the findings, the following recommendations are suggested:

1. **Encourage Long-Term Contracts:** Offer discounts and benefits to encourage customers on monthly contracts to move to annual or biennial plans, as they accounted for 88.55% of churned customers.

2. **Focus on New Customers:** Improve customer onboarding, follow-ups and support, especially during the first 12 months, as short-tenure customers accounted for 55.48% of churn.

3. **Review Payment Methods:** Investigate possible issues with electronic check payments, which accounted for 57.30% of churned customers, and encourage convenient payment options.

4. **Improve Service Quality:** Review the quality and pricing of fiber optic internet, which represented 69.40% of churned customers. Also, encourage customers to explore additional services such as online security and tech support.

5. **Review Monthly Charges:** Since churned customers had higher average monthly charges (₦74.44) than retained customers (₦61.27), the company should review its pricing and service packages to ensure customers receive good value.

## Conclusion

This project analysed 7,043 Telco customer records using MySQL for data cleaning and analysis, and Microsoft Excel for visualisation.

The analysis showed that 1,869 customers (26.54%) left the company, while 5,174 (73.46%) stayed. Monthly contract customers, short-tenure customers, electronic check users and fiber optic internet users accounted for large shares of the customers who churned.

The findings provide useful insights into customer behaviour and highlight areas the company can review to improve its services and retain more customers.

**Note:** The original dataset does not specify a currency. The naira symbol is used as an assumption for presentation purposes; no currency conversion was performed.

## DASHBOARD

<img width="1037" height="630" alt="image" src="https://github.com/user-attachments/assets/b1ca4a8a-bfc7-4c09-80bd-28b3a31d6fed" />

**THANK YOU**

