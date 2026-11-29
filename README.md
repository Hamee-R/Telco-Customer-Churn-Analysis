# Telco Customer Churn Analysis: Customer Retention Insights
#### Data Cleaning & Analysis: MySQL | Data Visualisation: Microsoft Excel

## Introduction

The Telco Customer Churn dataset contains information on 7,043 customers across 21 columns, covering customer demographics, account information, subscribed services, billing details and churn status. The dataset includes attributes such as CustomerID, Gender, SeniorCitizen, Partner, Dependents, Tenure, PhoneService, MultipleLines, InternetService, OnlineSecurity, OnlineBackup, DeviceProtection, TechSupport, StreamingTV, StreamingMovies, Contract, PaperlessBilling, PaymentMethod, MonthlyCharges, TotalCharges and Churn.

The dataset provides information about customers who have either stayed with or discontinued the telecommunications company's services. It offers an opportunity to examine customer behaviour, identify patterns associated with churn and understand the characteristics of customers who are more likely to leave.

## Objectives

The objectives of this project are to:

1. Determine the number and percentage of customers who left and those who stayed.

2. Examine churn across customer demographics, account information and subscribed services.

3. Compare the average monthly charges of churned and retained customers.

4. Identify customer categories that account for a larger share of churn.

5. Provide recommendations to support customer retention.

6. Present the findings through an Excel dashboard.
   
## Dataset Source

The dataset is provided in CSV format and contains 7,043 rows (customer records) and 21 columns (attributes). It was obtained from Kaggle and is publicly available through the following link:
https://www.kaggle.com/datasets/blastchar/telco-customer-churn

## Tools

MySQL: Used for data importation, data quality assessment, data cleaning, data type conversion, transformation and exploratory data analysis (EDA).

Microsoft Excel: Used exclusively for data visualisation, including PivotTables, PivotCharts and the development of a one-page customer churn dashboard.

## Data Cleaning

Data cleaning was performed entirely in MySQL. The original table, project.telco_customer_churn, was preserved, while a separate table, project.telco_customer_churn_cleaned, was created for the cleaned data.

The following operations were performed:

## **Checking for duplicates**

The customerID column was checked for recurring values to ensure that each customer had a unique identifier. No duplicate customer IDs were found.

<img width="1353" height="819" alt="image" src="https://github.com/user-attachments/assets/86b37cd4-3e70-48fb-955d-193054efc2e5" />

## Handling Missing Values and Whitespace Trimming

11 blank entries were identified in the TotalCharges column. All 11 affected customers had zero tenure. Rather than deleting these records, the missing values were replaced with 0.00 to retain the complete customer population.

The TRIM() function was applied to text values to remove unnecessary leading and trailing spaces.

<img width="1359" height="829" alt="image" src="https://github.com/user-attachments/assets/2ab1a442-b35c-4a82-922b-e0807fafefee" />

<img width="1358" height="459" alt="image" src="https://github.com/user-attachments/assets/1a222ed6-a87c-43f5-becb-bf0d514d82de" />


## **Data Type Conversion** 

Appropriate data types were assigned in the cleaned table:

Text columns were stored as VARCHAR.

tenure was stored as INT.

MonthlyCharges and TotalCharges were converted to DECIMAL(10,2).

## **Standardising Values and Creating New Categories**

The following transformations were performed using SQL CASE statements:

SeniorCitizen: Converted 0 to No and 1 to Yes.

Contract: Month-to-month was renamed Monthly, One year was renamed Annually, and Two year was renamed Biennially.

TenureGroup: A new column was created using the following categories:
`0–12` months = `Short`, `13–24` months = `Intermediate`, `25+` months = `Long`.


### Creation and Validation of the Cleaned Table

All transformations were applied when transferring the original records into project.telco_customer_churn_cleaned.

The final table contains 22 columns: the original 21 attributes and the newly created TenureGroup column.

<img width="1342" height="541" alt="image" src="https://github.com/user-attachments/assets/7c518a99-6957-40f4-93cb-52dc9c2aaeba" />

<img width="1347" height="856" alt="image" src="https://github.com/user-attachments/assets/23309c9f-f173-494d-b15e-ffc8bced61d7" />

The cleaned table was checked to confirm the total records, unique customer IDs, column count and data types.

<img width="1348" height="682" alt="image" src="https://github.com/user-attachments/assets/8dddc543-b888-4342-a56e-9ae3551b1d47" />

<img width="1349" height="832" alt="image" src="https://github.com/user-attachments/assets/bbeac4fd-42d7-4279-86ec-f8a0757968cf" />

<img width="1343" height="827" alt="image" src="https://github.com/user-attachments/assets/7798fbab-9043-4d1b-a3ba-f3568d85a54b" />


## SQL-Based Exploratory Data Analysis (EDA)

The analysis was performed in MySQL using SELECT, WHERE, GROUP BY, ORDER BY, COUNT(), AVG(), SUM() and conditional statements.

The analysis covered the following areas:

###  Overall churn count and churn rate (%)
The overall churn analysis was conducted to determine the number of customers who discontinued the company's services compared to those who remained. The analysis also calculated the percentage distribution of both customer groups within the total customer population.
The dataset contains 7,043 customers, out of which 1,869(26.54%) customers churned, while 5,174(73.46%) customers were retained.

<img width="1343" height="826" alt="image" src="https://github.com/user-attachments/assets/e33b944f-738a-412c-9316-24663e4ca054" />

### Demographics

Customer demographics were examined to understand how the 1,869 customers who left the company were distributed across Gender, SeniorCitizen, Partner and Dependents.

Category Findings among churned customers

Gender

Female: 939 (50.24%); Male: 930 (49.76%)

Partner

No: 1,200 (64.21%); Yes: 669 (35.79%)

Dependents

No: 1,543 (82.56%); Yes: 326 (17.44%)

SeniorCitizen

No: 1,393 (74.53%); Yes: 476 (25.47%)


**Key Finding:** Churn was almost evenly distributed between male and female customers. However, non-senior citizens accounted for a larger share of churned customers (74.53%). Similarly, customers without partners (64.21%) and dependents (82.56%) represented larger proportions of the customers who left.

<img width="1335" height="828" alt="image" src="https://github.com/user-attachments/assets/a8fd046f-1939-4fe2-903e-9eec81acaf80" />

<img width="1260" height="287" alt="image" src="https://github.com/user-attachments/assets/c712c85a-4287-440d-9447-1552ba444451" />

<img width="556" height="565" alt="image" src="https://github.com/user-attachments/assets/dafcf6c0-65e0-44ce-8ea9-b76a2d4dd5f1" />

<img width="1167" height="705" alt="image" src="https://github.com/user-attachments/assets/ce6944f8-b588-402c-a57b-e844a2c75d51" />

<img width="1140" height="705" alt="image" src="https://github.com/user-attachments/assets/240b8ed1-4609-41a2-aed2-81d57932d089" />


### Customer Account

The analysis explored how contract type, length of service, billing preference and payment method were represented among customers who left the company.

Category findings among churned customers

Contract

Monthly: 1,655 (88.55%); Annually: 166 (8.88%); Biennially: 48 (2.57%)

TenureGroup

Short: 1,037 (55.48%); Intermediate: 294 (15.73%); Long: 538 (28.79%)

PaperlessBilling

Yes: 1,400 (74.91%); No: 469 (25.09%)

PaymentMethod

Electronic check: 1,071 (57.30%); Mailed check: 308 (16.48%); Bank transfer: 258 (13.80%); Credit card: 232 (12.41%)

**Key Finding**: Monthly contract customers (88.55%), short-tenure customers (55.48%), paperless billing users (74.91%) and electronic check users (57.30%) accounted for the largest shares of churned customers in their respective categories.

<img width="1339" height="816" alt="image" src="https://github.com/user-attachments/assets/cb6bbc63-f3ea-4fa2-8693-93aa10c18606" />

<img width="1341" height="815" alt="image" src="https://github.com/user-attachments/assets/d9ae17be-158b-4f45-be3a-c99107c63d5f" />

<img width="461" height="299" alt="image" src="https://github.com/user-attachments/assets/d450324d-9aea-492e-8a62-64c8fec3f96e" />

<img width="1217" height="704" alt="image" src="https://github.com/user-attachments/assets/851525d4-c752-490d-8e54-f86751afddcc" />

<img width="1262" height="741" alt="image" src="https://github.com/user-attachments/assets/c1665188-dd10-4cc1-a8f1-2d89b5ab9817" />

### Services

The analysis looked at the different services subscribed to by customers who left the company, including phone, internet, security, backup, device protection, technical support and streaming services.

The major findings include:

Internet Service: Fiber optic customers accounted for 1,297 (69.40%) of churned customers, followed by DSL customers with 459 (24.56%). Customers without internet service accounted for 113 (6.05%).

Phone Service and Multiple Lines: A total of 1,699 (90.90%) churned customers had phone service. Multiple-line customers accounted for 850 (45.48%), while those without multiple lines accounted for 849 (45.43%).

Online Security: 1,461 (78.17%) of churned customers did not subscribe to online security, while 295 (15.78%) did.

Online Backup: 1,233 (65.97%) did not subscribe to online backup, compared with 523 (27.98%) who did.

Device Protection: 1,211 (64.79%) did not have device protection, while 545 (29.16%) subscribed to it.

Tech Support: 1,446 (77.37%) did not subscribe to tech support, while 310 (16.59%) did.

Streaming Services: Customers were almost evenly distributed between subscribers and non-subscribers. For Streaming TV, 942 (50.40%) did not subscribe, while 814 (43.55%) did. For Streaming Movies, 938 (50.19%) did not subscribe, while 818 (43.77%) did.

For the internet-related additional services, 113 (6.05%) customers had no internet service.

<img width="1336" height="814" alt="image" src="https://github.com/user-attachments/assets/64b4f177-d519-489e-8e68-caed43cb5af8" />

<img width="452" height="233" alt="image" src="https://github.com/user-attachments/assets/4be87bc4-11d7-4d5b-ba6a-dfd481d1c2e5" />

<img width="1194" height="736" alt="image" src="https://github.com/user-attachments/assets/35e9c91b-62fa-4e9f-adc0-3a47e35530f5" />

<img width="1166" height="697" alt="image" src="https://github.com/user-attachments/assets/3f8bc86a-c32e-448f-a2be-2ce5cb0b4b7f" />

<img width="1154" height="703" alt="image" src="https://github.com/user-attachments/assets/281f5ff2-f33d-4971-8bcc-7cb6a910edeb" />

### Average Monthly Charges: Churned vs Retained

The average monthly charges of churned and retained customers were compared using SQL AVG() and conditional aggregation.

Customer Status on Average Monthly Charges

Churned

₦74.44

Retained

₦61.27

Churned customers had an average monthly charge that was ₦13.17 higher than that of retained customers.

Note: The original dataset does not specify a currency. The naira symbol is used as a presentation assumption; no currency conversion was performed.


<img width="714" height="354" alt="image" src="https://github.com/user-attachments/assets/922a59ec-95eb-45ce-9658-0ab08d24d5d8" />


## Data Representation

The cleaned dataset and SQL analysis results were exported from MySQL into Microsoft Excel for visualisation.

PivotTables and PivotCharts were used to present the findings across the three main analysis areas:

Overall Churn: Shows the proportion of customers who stayed and those who left.

Demographics: Presents churn distribution by gender, senior citizenship, partner status and dependents.

Customer Account: Displays churn distribution by tenure group, contract type, paperless billing and payment method.

Services: Presents churn distribution across the different phone, internet, security, backup, protection, support and streaming services.

Average Monthly Charges: Compares the average charges of churned and retained customers.

Interpretation: Throughout the analysis, Yes represents customers who left the company (Churned), while No represents customers who stayed (Retained). For relevant service columns, No internet service and No phone service indicate customers who did not subscribe to the corresponding service.

The category percentages represent each category's contribution to the total 1,869 churned customers, rather than the individual churn rate within each category.

<img width="1919" height="737" alt="image" src="https://github.com/user-attachments/assets/ea57e01d-804b-40ee-9e37-9d79b25b24ea" />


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


## DASHBOARD

A one-page Excel dashboard was developed to provide a visual summary of the analysis.

It brings together the overall churn figures and charts covering Demographics, Customer Account, Services and Average Monthly Charges.

<img width="1037" height="630" alt="image" src="https://github.com/user-attachments/assets/b1ca4a8a-bfc7-4c09-80bd-28b3a31d6fed" />



**THANK YOU**

