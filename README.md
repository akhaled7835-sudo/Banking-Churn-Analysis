# Banking Churn Analysis Dashboard (End-to-End) 🏦

An end-to-end data analysis project designed to investigate **bank customer churn**, uncover the main drivers behind customer attrition, and provide actionable business insights using **Excel, Python, SQL, and Power BI**.

![Banking Churn Dashboard](Final%20Dashboard%20Of%20Bank.png)

## 🎯 Business Problem
Banks continuously lose customers (Customer Churn) without clearly understanding the root causes, which directly impacts transaction volume and total credit limits. The main objective of this project is to answer:
* Who are the customers most likely to leave?
* How does churn correlate with income range, card type, and marital status?

## 🛠️ Tech Stack & Workflow
1. **Excel:** Initial data collection and exploratory review.
2. **Python (`Final Project.ipynb`):** Data cleaning, handling missing values, and fixing inconsistencies to ensure high data quality.
3. **SQL (`Final Project Bank.sql`):** Storing the cleaned dataset in a structured relational database for reliable querying and analysis.
4. **Power BI (`Bank Final.pbix`):** Connecting directly to SQL to build an interactive dashboard featuring:
   * **KPI Cards:** Tracking Total Customers (**10.13K**), Existing Customers (**8,500**), Total Transaction Amount (**45M**), and Total Credit Limit (**88.40M**).
   * **Interactive Slicers:** Filtering by Churn Status, Income Range, Card Type, Gender, and Education Level.
   * **Analytical Visuals:** Churn by Income Range, Customer Distribution by Card Type, Average Credit Limit by Card Type, and Churn by Card Type & Marital Status.

## 💡 Key Insights & Recommendations
* **Blue Card** accounts for the vast majority of customers (**93.18%** / **9.44K**) and has the highest number of churned customers (**1.5K**), while having the lowest average credit limit (**7K** compared to **30K** for Platinum).
* Customers earning **less than $40K** represent the largest group of churned customers (approx. **0.6K**).
* **Recommendation:** Focus retention campaigns and tailored offers on **Blue Card holders** and **customers in the <$40K income bracket** to reduce attrition and protect transaction volume.

## 🖼️ Workflow Preview

### 1. Data Cleaning with Python
![Python Cleaning 1](PY1.png)
![Python Cleaning 2](PY2.png)

### 2. Data Storage in SQL
![SQL Database 1](DB1.png)
![SQL Database 2](DB2.png)

## 📂 Project Files
* `Final Dashboard Of Bank.png`: Final dashboard screenshot.
* `Bank Final.pbix`: Interactive Power BI dashboard file.
* `Bank_Churn_Dashboard.html`: HTML export of the dashboard.
* `Final Project.ipynb`: Python notebook for data cleaning and preparation.
* `Final Project Bank.sql`: SQL scripts for database creation and queries.
