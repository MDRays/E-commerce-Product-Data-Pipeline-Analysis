# E-commerce-Product-Data-Pipeline-Analysis
- Built an end-to-end ETL pipeline to scrape product data from Blibli (5 pages; 133 records) using Selenium and BeautifulSoup.
- Cleaned and standardized raw fields in Pandas, including currency parsing (IDR), “units sold” normalization (e.g., rb → thousands), seller-name cleaning, and deduplication (product + price).
- Loaded curated data into PostgreSQL using a raw-to-final table design with proper data types and casting (INT, NUMERIC), enabling downstream analysis.
- Wrote SQL queries to validate the load and generate insights (top cheapest products, top sellers by total units sold).
