# **Electric Vehicle Population Data Engineering Project**



1. ### **Project Overview**

This project explores Electric Vehicle (EV) population data using MySQL and SQL.



The objective is to understand EV adoption patterns, identify data quality issues, and derive meaningful business insights through SQL analysis.



### 2\. Business Objectives

* Analyze electric vehicle adoption trends.
* Identify leading EV manufacturers and models.
* Explore geographical EV distribution.
* Analyze electric vehicle range.
* Investigate missing values and duplicate records.
* Generate insights using SQL queries.



### 3\. Dataset

* **Dataset:** Electric Vehicle Population Data
* **Format:** CSV
* **File size:** Approximately 73.9 MB
* **Source:** Data.gov
* **Total records imported:** 303,439

The original CSV is maintained locally and is excluded from GitHub using .gitignore.



### 4\. Technology Stack

* MySQL
* MySQL Workbench
* SQL
* Git
* GitHub



### 5\. Project Structure



EV\_population\_project/
EV_population_project/
│
├── README.md
├── .gitignore
├── sql/
│   └── 01_data_exploration.sql
├── data/
├── documentation/
└── screenshots/
    ├── 01_sample_records.png
    ├── 02_null_check_key_columns.png
    ├── 03_DOL_duplicate_check.png
    ├── 04_non_zero_electric_range.png
    ├── 05_zero_electric_range.png
    └── 06_cafv_electric_range_analysis.png


### 6\. Project Workflow



* Dataset exploration
* Database and table structure inspection
* Data profiling and quality assessment
* SQL-based data analysis
* Business insights and findings
* Documentation and GitHub publication



### 7\. Project Status

**Current Phase:** Data Exploration and Data Quality Assessment
**Status:** Initial data exploration and SQL profiling completed.

Completed activities
* Imported the EV population dataset into MySQL.
* Explored database and table structures.
* Verified the total number of records.
* Investigated NULL and blank values.
* Examined VIN prefixes and DOL Vehicle ID uniqueness.
* Analyzed zero Electric Range values.
* Investigated the relationship between Electric Vehicle Type, CAFV eligibility, and Electric Range.

Initial data quality observations

* Total records: 303,439
* Blank Vehicle Location values: 10
* No additional blank or whitespace-only values detected in the other 9 checked text columns.
* No duplicate DOL Vehicle ID values found.
* Repeated VIN prefixes were identified because the dataset contains only the first 10 characters of the VIN.

Initial analysis findings

1. Records with zero Electric Range: 200,310
2. All 200,310 zero-range records are Battery Electric Vehicles (BEVs).
3. All these zero-range BEV records have CAFV eligibility marked as unknown.
4. All Plug-in Hybrid Electric Vehicle (PHEV) records have non-zero Electric Range.

These are observed relationships in the dataset. The underlying reason for zero Electric Range values requires confirmation from the dataset documentation.

#### Current progress

The next phase will focus on SQL-based business analysis to identify EV adoption patterns, manufacturer performance and geographical distribution.

### 8\. Future Enhancements

* Advanced SQL concepts such as CTEs and window functions.
* Python and Pandas for data processing.
* Power BI for interactive dashboards.
* Data engineering concepts and pipeline development.
* AWS cloud services and data processing workflows.



