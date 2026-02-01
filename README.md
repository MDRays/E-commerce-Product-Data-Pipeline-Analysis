# **E-commerce Product Data Pipeline & Analysis (Blibli)**

## **Project Overview**
This project demonstrates an end-to-end ETL (Extract, Transform, Load) pipeline designed to scrape, process, and analyze e-commerce product data from Blibli. I developed this workflow to showcase how automated data collection and analysis can be used to monitor market pricing and competitor performance.

## **Key Objectives**
* **Automate** data collection from dynamic e-commerce web pages using web scraping.
* **Clean and standardize** raw datasets to ensure they are ready for professional analysis.
* **Implement** a structured storage system using PostgreSQL.
* **Derive business insights** through SQL-based analytical reporting.

---

## **Technology Stack**
* **Language**: Python 
* **Web Scraping**: Selenium, BeautifulSoup.
* **Data Manipulation**: Pandas.
* **Database**: PostgreSQL.
* **Environment**: Jupyter Notebook.

---

## **The ETL Pipeline**

### **1. Extraction (Web Scraping)**
* Developed a scraper using **Selenium** and **BeautifulSoup** to extract data from dynamic product listings.
* Targeted key attributes: Product Name, Price, Seller Name, Total Units Sold, and Ratings.
* The raw data was captured directly from search results for specific commodities (e.g., "Mie Sedap").

### **2. Transformation (Data Cleaning)**
Using **Pandas**, I performed extensive data refining in the `coda_P0M1_Raihan_Alfain.ipynb` notebook:
* **Numeric Parsing**: Converted currency strings (IDR) into clean numeric formats for calculation.
* **Standardization**: Normalized "units sold" text (e.g., converting "rb" or "k" into thousands) to allow for quantitative comparison.
* **Data Quality**: Performed deduplication and standardized seller names to maintain a unique and accurate product list.
* **Final Output**: Exported the curated data into `P0M1_blibli_miesedap_bersih_final.csv`.

### **3. Loading (Database Storage)**
* Designed a PostgreSQL table schema to store the transformed data.
* Loaded the dataset into the database using proper data types (INT, NUMERIC, VARCHAR) to support efficient querying.

---

## **Data Analysis & Insights**
I used the SQL queries in `coda_P0M1_Raihan_Alfain.sql` to answer business-relevant questions:
* **Price Benchmarking**: Identified the cheapest items in the dataset to understand market entry points.
* **Sales Performance**: Ranked sellers by total units sold to identify market leaders.
* **Statistical Exploration**: Conducted reporting on product distribution and ratings.

---

## **How to Use This Repository**
1.  **Run the Scraper/Cleaner**: Open `coda_P0M1_Raihan_Alfain.ipynb` to see the extraction and transformation logic.
2.  **View Cleaned Data**: Access the final dataset in `P0M1_blibli_miesedap_bersih_final.csv`.
3.  **Execute Analysis**: Import the data into a PostgreSQL instance and run the queries found in `coda_P0M1_Raihan_Alfain.sql`.

---

*“This project represents a significant milestone in my journey of bridging economic logic with modern data engineering practices. I am committed to continuous learning and refining these technical skills.”*.
