# Retail Transaction ETL Pipeline

## Project Overview

This project transforms raw retail transaction data into clean and structured sales information to support business analysis and decision-making. The processed data is loaded into PostgreSQL and summarized into analytical tables that help identify revenue trends, top-performing product categories, payment method performance, peak sales days, and discount patterns.

## Business Objective

The main objective of this project is to prepare raw retail transaction data into an analysis-ready format. The final output helps stakeholders understand sales performance, monitor revenue trends, compare product categories, evaluate payment methods, and identify daily sales patterns.

## Tools and Technologies

- Python
- Pandas
- PostgreSQL
- SQLAlchemy
- psycopg2
- python-dotenv
- Jupyter Notebook
- pgAdmin
- SQL

## Project Structure

```text
retail-etl-pipeline/
├── data/
│   ├── raw/
│   │   └── Retail_Transaction_Dataset.csv
│   └── processed/
│       └── clean_retail_transactions.csv
│
├── notebooks/
│   └── retail_etl_pipeline.ipynb
│
├── sql/
│   ├── daily_sales_summary.sql
│   ├── monthly_sales_summary.sql
│   ├── category_sales_summary.sql
│   ├── payment_method_summary.sql
│   └── analysis_queries.sql
│
├── reports/
│   └── retail_sales_analysis_report.pdf
│
├── requirements.txt
└── README.md
```

## Dataset Overview

The dataset contains retail transaction records with information such as customer ID, product ID, quantity, price, transaction date, payment method, store location, product category, discount percentage, and total amount.

Dataset summary:

```text
Dataset Name       : Retail Transaction Dataset
Total Rows         : 100,000
Total Columns      : 10
Missing Values     : 0
Duplicate Rows     : 0
Transaction Period : April 2023 - April 2024
```

## ETL Process

### 1. Extract

The raw retail transaction dataset was loaded from a CSV file into a Pandas DataFrame for initial inspection and processing.

### 2. Transform

The data was cleaned and prepared through several transformation steps:

- Renamed columns into snake_case format
- Added a transaction_id column
- Converted transaction_date into datetime format
- Created derived date columns such as transaction_date_only, transaction_month, and transaction_year
- Standardized categorical values such as payment_method and product_category
- Cleaned store_location values
- Extracted store_state from store_location
- Filled missing store_state values with unknown
- Validated total_amount by comparing it with calculated transaction values
- Saved the cleaned data into a processed CSV file

### 3. Load

The raw and cleaned datasets were loaded into PostgreSQL tables. SQL scripts were then used to create summary tables for business analysis.

## Database Tables

| Table Name | Description |
|---|---|
| raw_retail_transactions | Stores the original raw transaction data from the CSV file without transformation. |
| clean_retail_transactions | Stores the cleaned and transformed transaction data used for analysis. |
| daily_sales_summary | Stores daily aggregated sales metrics, including total transactions, total quantity sold, total revenue, and average transaction amount. |
| monthly_sales_summary | Stores monthly sales performance metrics to analyze revenue trends over time. |
| category_sales_summary | Stores sales performance by product category to identify top-performing categories. |
| payment_method_summary | Stores sales performance by payment method to compare transaction behavior across payment types. |

## SQL Summary Tables

Summary tables were created using SQL scripts stored in the `sql/` folder.

| SQL File | Output Table | Description |
|---|---|---|
| daily_sales_summary.sql | daily_sales_summary | Creates daily sales aggregation. |
| monthly_sales_summary.sql | monthly_sales_summary | Creates monthly sales aggregation. |
| category_sales_summary.sql | category_sales_summary | Creates product category sales aggregation. |
| payment_method_summary.sql | payment_method_summary | Creates payment method sales aggregation. |
| analysis_queries.sql | Analysis Results | Stores SQL queries used for business analysis. |

## Analysis Summary

The analysis was performed using SQL queries stored in:

```text
sql/analysis_queries.sql
```

The analysis covers:

- Overall sales performance
- Monthly sales performance
- Product category performance
- Payment method performance
- Top 10 sales days
- Lowest 10 sales days
- Store state performance
- Discount analysis by product category

## Key Business Insights

- The dataset contains 100,000 transactions with total revenue of 24,833,495.51.
- July 2023 generated the highest monthly revenue, with total revenue of 2,132,550.52.
- Books generated the highest revenue among product categories, although the revenue difference across categories was relatively small.
- PayPal generated the highest revenue among payment methods, but payment method performance was also evenly distributed.
- December 1, 2023 was the highest-performing sales day, with total revenue of 83,049.52.
- Average discount percentages were relatively similar across product categories, suggesting that discount levels were consistent across categories.
- The relatively balanced revenue across product categories and payment methods suggests that sales performance is not highly dependent on a single category or payment type.

## Report

The final analysis report is available in:

```text
reports/retail_sales_analysis_report.pdf
```

The report contains the project overview, dataset overview, ETL process summary, database tables, analysis results, business insights, and conclusion.

## How to Run the Project

### 1. Clone the repository

```bash
git clone <repository-url>
cd retail-etl-pipeline
```

### 2. Create a virtual environment

```bash
python -m venv venv
```

### 3. Activate the virtual environment

For Windows:

```bash
venv\Scripts\activate
```

### 4. Install dependencies

```bash
pip install -r requirements.txt
```

### 5. Create a PostgreSQL database

Create a PostgreSQL database named:

```text
retail_dw
```

### 6. Create a `.env` file

Create a `.env` file in the root project directory:

```env
DB_HOST=localhost
DB_PORT=5432
DB_NAME=retail_dw
DB_USER=postgres
DB_PASSWORD=your_password
```

Replace `your_password` with your PostgreSQL password.

### 7. Run the Jupyter Notebook

Open and run the notebook:

```text
notebooks/retail_etl_pipeline.ipynb
```

The notebook will:

- Load the raw CSV dataset
- Explore the dataset
- Clean and transform the data
- Save the cleaned dataset
- Connect to PostgreSQL
- Load raw and cleaned data into PostgreSQL
- Run SQL scripts to create summary tables
- Validate the loaded tables

## Project Outcome

This project successfully transforms raw retail transaction data into clean, structured, and analysis-ready information stored in PostgreSQL. The generated summary tables support business analysis by identifying revenue trends, product category performance, payment method behavior, peak sales days, and discount patterns. Overall, the pipeline provides a reusable foundation for retail sales reporting and decision-making.

## Notes

The `.env` file contains database credentials and should not be uploaded to GitHub.

Recommended files and folders to exclude from Git:

```text
.env
venv/
__pycache__/
.ipynb_checkpoints/
```