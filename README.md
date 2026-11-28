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

## Dataset Source

The dataset is provided in CSV format and contains 7,043 rows (customer records) and 21 columns (attributes). It was obtained from Kaggle and is publicly available through the following link:
https://www.kaggle.com/datasets/blastchar/telco-customer-churn

## Tools

MySQL: Used for data importation, data quality assessment, data cleaning, data type conversion, transformation and exploratory data analysis (EDA).

Microsoft Excel: Used exclusively for data visualisation, including PivotTables, PivotCharts and the development of a one-page customer churn dashboard.

## Data Cleaning

The data cleaning process was performed in MySQL to improve data quality, ensure consistency and prepare the dataset for analysis.

The original imported table, project.telco_customer_churn, was retained as the source table. A separate table, project.telco_customer_churn_cleaned, was created to hold the cleaned and transformed data.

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

## Customer Churn Visualization and Dashboard Development

## Data Representation

After completing the data cleaning and analysis in MySQL, the cleaned dataset and SQL analysis results were exported to Microsoft Excel for visualisation.

Excel was used to present the findings through charts and the project dashboard, covering Demographics, Customer Account and Services.

**Interpretation:** In this analysis, **No** represents customers who stayed with the company (Retained), while **Yes** represents customers who left the company (Churned).

From the SQL analysis, out of 7,043 customers, **1,869 (26.54%) churned**, while **5,174 (73.46%) were retained**. The results were presented visually in Excel to make the customer churn distribution easier to understand.

<img width="1919" height="737" alt="image" src="https://github.com/user-attachments/assets/ea57e01d-804b-40ee-9e37-9d79b25b24ea" />




