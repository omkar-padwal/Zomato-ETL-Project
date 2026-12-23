# Zomato Restaurant Analysis – End-to-End ETL Project

## Project Overview

This project analyses restaurant data from Bengaluru and Pune using Python, MySQL, and Power BI.

The objective is to clean and transform raw restaurant datasets, load the processed data into a MySQL database, perform SQL analysis, and build an interactive Power BI dashboard to explore restaurant ratings, pricing, and city-wise performance.

## Tools and Technologies

- Python
- Pandas
- NumPy
- MySQL and MySQL Workbench
- Power BI
- Jupyter Notebook

## Project Workflow

1. **Data Collection:** Collected restaurant datasets for Bengaluru and Pune.
2. **Data Cleaning:** Cleaned the datasets in `zomato_Elt.ipynb` by handling missing values, duplicate records, inconsistent values, and data types.
3. **Data Transformation:** Combined the datasets, created the `Price_Per_Person` column, and assigned pricing tiers.
4. **ETL Pipeline:** Used Python in `main.ipynb` to perform the ETL workflow.
5. **Database Loading:** Loaded the cleaned restaurant data into a MySQL database.
6. **SQL Analysis:** Used 20 SQL queries to analyse restaurant counts, ratings, pricing, votes, and localities.
7. **Data Visualization:** Created an interactive Power BI dashboard.

## Dataset Information

- **Cities:** Bengaluru and Pune
- **Final cleaned records:** 32,726
- **Final columns:** 11

### Main Dataset Columns

- `Restaurant_Name`
- `City`
- `Locality`
- `Rating`
- `Votes`
- `Average_Cost`
- `Cuisine`
- `Online_Order`
- `Table_Booking`
- `Price_Per_Person`
- `Pricing_Tier`

## Data Cleaning and Transformation

The data cleaning and preprocessing work was completed in `zomato_Elt.ipynb`.

The main tasks included:

- Standardising column names.
- Combining Bengaluru and Pune datasets.
- Handling missing values.
- Converting rating, votes, and average cost fields into suitable numeric formats.
- Removing duplicate rows.
- Cleaning text columns.
- Creating `Price_Per_Person` using average cost divided by two.
- Creating pricing categories.

## Pricing Categories

| Pricing Tier | Price Per Person |
|---|---|
| Budget | Up to ₹300 |
| Mid-Range | Above ₹300 and up to ₹700 |
| Premium | Above ₹700 |
| Unknown | Price information unavailable |

## SQL Analysis

Created and completed 20 SQL queries using MySQL to explore:

- Total restaurant count.
- City-wise restaurant distribution.
- Average restaurant ratings by city.
- Restaurant pricing comparisons.
- Restaurants with high ratings.
- Pricing tier distribution.
- Locality-wise restaurant analysis.
- Restaurant votes and rankings.

## Power BI Dashboard

Built a Power BI dashboard to explore restaurant data from Bengaluru and Pune.

The dashboard includes:

- Total restaurant count.
- Total votes.
- Average restaurant rating.
- Average price per person.
- City-wise restaurant comparison.
- Average price per person by city.
- Pricing tier analysis.
- Top localities by restaurant count.
- Online order analysis by rating.
- Table booking analysis by rating.

The dashboard includes interactive filters to explore the data by city and pricing tier.

## Project Folder Structure

```text
Zomato_ETL_Project/
│
├── data/
│   ├── bengaluru_zomato.csv
│   └── pune_zomato.csv
│
├── output/
│   └── cleaned_zomato_data.csv
│
├── zomato_Elt.ipynb
├── main.ipynb
├── zomato_analysis.sql
├── ZOMATO_DASHBOARD.pbix
└── README.md
```

## Project Outcome

This project demonstrates an end-to-end restaurant data analysis workflow using Python, MySQL, and Power BI. It covers data cleaning, data transformation, ETL processing, database loading, SQL querying, and interactive data visualization.

## Author

Omkar Padwal
