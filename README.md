# Customer Churn Analysis

## Project Overview

This project focuses on analysing customer churn using the Telco Customer Churn dataset. The aim was to understand how customer behaviour, subscription plans, payment methods, and service usage relate to customers leaving the company.

I used Python and SQL to explore the dataset, identify patterns, and compare churn rates across different customer groups. I also created visualisations and a dashboard to present the main findings.

## Dataset

The dataset contains information about 7,043 customers and includes 21 columns covering:

- Customer demographics
- Account information
- Internet and phone services
- Contract types
- Payment methods
- Monthly and total charges
- Customer churn status

**Dataset Source:** The dataset used in this project was obtained from Kaggle: [Telco Customer Churn Dataset](https://www.kaggle.com/datasets/blastchar/telco-customer-churn).

## Tools and Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- Seaborn
- SQL
- SQLite
- Jupyter Notebook
- Visual Studio Code

## Project Structure

```text
Customer-Churn/
│
├── data/
│   ├── raw/
│   │   └── Telco-Customer-Churn.csv
│   └── processed/
│       └── Customer-Churn-Cleaned.csv
│
├── notebooks/
│   └── Customer_churn1.ipynb
│
├── sql/
│   └── churn-analysis.sql
│
├── visuals/
│   ├── customer_churn_dashboard.png
│   ├── customer_churn_distribution.png
│   ├── tenure_by_churn.png
│   ├── churn_rate_by_tenure_group.png
│   ├── churn_rate_by_contract_type.png
│   ├── churn_rate_by_payment_method.png
│   ├── monthly_charges_by_churn.png
│   ├── correlation_heatmap.png
│   ├── churn_rate_by_internet_service.png
│   ├── churn_rate_by_online_security.png
│   ├── churn_rate_by_tech_support.png
│   ├── churn_rate_by_online_backup.png
│   ├── churn_rate_by_device_protection.png
│   ├── churn_rate_by_paperless_billing.png
│   ├── churn_rate_by_senior_citizen.png
│   ├── churn_rate_by_dependents.png
│   ├── churn_rate_by_partner.png
│   └── churn_rate_by_gender.png
│
├── customer_churn.db
└── README.md
```

## Data Cleaning

Before starting the analysis, I checked the dataset for missing values, blank entries, and duplicate records.

The following steps were performed:

- Converted `TotalCharges` from text to numeric format.
- Identified 11 blank values in `TotalCharges`.
- Retained these records because they belonged to customers with zero tenure.
- Checked for duplicate rows and customer IDs.
- Reviewed data types and numerical values to make sure they were suitable for analysis.
- Exported the cleaned dataset for further use.

## Exploratory Data Analysis

I explored different customer characteristics to understand how they were related to churn.

The analysis included:

- Overall customer churn and retention rates.
- Customer tenure and churn.
- Contract types and payment methods.
- Monthly charges and total charges.
- Internet service and additional services.
- Customer demographics, including senior citizen status and dependents.

I used charts and summary tables to compare churn rates across these groups.

## Statistical Analysis

I used Chi-square tests to examine whether churn was associated with selected categorical variables.

The analysis covered:

- Contract type
- Payment method
- Internet service

I also calculated Cramér's V to understand the strength of these associations.

The results showed statistically significant associations between all three variables and customer churn.

## SQL Analysis

I imported the cleaned dataset into an SQLite database and stored it in a table named `customers`.

I then used SQL queries in Visual Studio Code to explore the data further.

Some of the queries covered:

- Total customers and churn distribution.
- Churn rates by contract type and payment method.
- Churn rates by internet service and tenure groups.
- Average monthly and total charges.
- Customer profiles with different combinations of services.
- Customer groups with higher churn rates.

The SQL queries are available in the `sql` folder.

## Key Findings

The analysis highlighted several differences between customers who left and those who stayed.

- The overall churn rate was **26.54%**.
- Month-to-month customers had a churn rate of **42.71%**.
- Customers with two-year contracts had a much lower churn rate of **2.83%**.
- Customers with 12 months or less of tenure had the highest churn rate at **47.44%**.
- Electronic check users had a churn rate of **45.29%**.
- Fiber optic customers had a churn rate of **41.89%**.
- Customers who churned had higher average monthly charges than customers who stayed.

These findings helped identify customer groups that may need more attention when planning retention activities.

## Customer Churn Dashboard

I created a dashboard to bring the main results together in one place.

It includes four key indicators:

- Total Customers: 7,043
- Churned Customers: 1,869
- Churn Rate: 26.54%
- Retention Rate: 73.46%

It also contains charts showing churn distribution and churn rates by contract type, payment method, and tenure group.

![Customer Churn Dashboard](visuals/customer_churn_dashboard.png)

## Additional Visualisations

### Customer Churn Distribution
![Churn Distribution](visuals/customer_churn_distribution.png)

### Churn Rate by Contract Type
![Contract Type](visuals/churn_rate_by_contract_type.png)

### Churn Rate by Tenure Group
![Tenure Group](visuals/churn_rate_by_tenure_group.png)

### Churn Rate by Payment Method
![Payment Method](visuals/churn_rate_by_payment_method.png)

### Monthly Charges by Churn
![Monthly Charges](visuals/monthly_charges_by_churn.png)

### Correlation Heatmap
![Correlation Heatmap](visuals/correlation_heatmap.png)
## Conclusion

This project gave me an opportunity to work with a customer dataset and practise different steps involved in data analysis. I used Python for cleaning and exploring the data, SQL for querying the database, and visualisations to present the results.

The analysis helped me understand how churn patterns differ across customer groups. It also gave me practical experience in working with data, checking relationships between variables, and presenting findings in a way that is easier to understand.