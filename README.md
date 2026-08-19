# Automated Power BI Analytics & Data Cleaning Pipeline

## Overview
This repository contains the backend SQL processing scripts and frontend Power BI DAX measures used to automate an enterprise reporting workflow. 

By replacing legacy, manual data compilation methods (such as VLOOKUPs and manual Excel deduplication) with an automated SQL-to-Power BI pipeline, this solution **reduced weekly data compilation time by 10 hours** and significantly improved data accuracy by eliminating human entry errors.

## Repository Contents
* **`Enterprise_Data_Cleaning.sql`**: An advanced SQL script utilizing Common Table Expressions (CTEs) and Window Functions (`ROW_NUMBER() OVER PARTITION`) to extract, clean, deduplicate, and standardize raw transactional data.
* **`PowerBI_DAX_Measures.dax`**: A collection of robust DAX formulas used in the automated dashboard. Includes core financial metrics, Time Intelligence (YTD, YoY Growth), rolling averages, and data quality alert metrics.

## Technical Architecture
1. **Data Ingestion & Transformation:** Raw data is ingested into a SQL staging environment. The SQL script acts as a robust ETL layer, standardizing text, handling `NULL` values, enforcing data types, and filtering anomalous records before they hit the visualization layer.
2. **Data Modeling:** The cleaned data is imported into Power BI using a Star Schema structure, linking the transactional fact table to a standard Date Dimension table.
3. **Visualization & Analytics:** The DAX measures compute business logic dynamically on the fly, allowing stakeholders to filter by region, date, and product category without requiring manual report rebuilds.

## Key Skills Demonstrated
* **Advanced SQL:** CTEs, Window Functions, Conditional Logic (`CASE WHEN`), Date/Time manipulation.
* **Power BI / DAX:** Time Intelligence functions (`SAMEPERIODLASTYEAR`, `TOTALYTD`), measure optimization, context transition, and dynamic metric calculations.
* **Process Automation:** Transforming highly manual reporting processes into zero-touch automated pipelines.
