# Stock Market Performance & Risk Analytics Dashboard

End-to-end financial analytics project built with Python, PostgreSQL, SQL and Power BI.

## Project Overview

This project analyzes multi-company stock market performance during 2023 using an automated ETL pipeline and interactive Power BI dashboard.

The dashboard focuses on:

- Multi-asset price trend analysis
- Trading volume comparison
- Highest closing price benchmarking
- Sector-based filtering
- Time-based performance tracking
- Executive business insights

---

## Tech Stack

- Python
- Pandas
- yfinance API
- PostgreSQL
- SQL
- Power BI

---

## Data Pipeline

1. Download historical stock data using Python and yfinance  
2. Clean and transform data using Pandas  
3. Export structured dataset to CSV  
4. Load data into PostgreSQL tables  
5. Run SQL analytics queries and aggregations  
6. Build interactive dashboard in Power BI

---

## Companies Included

- Microsoft (MSFT)
- NVIDIA (NVDA)
- Tesla (TSLA)
- Amazon (AMZN)
- JPMorgan (JPM)

---

## Dashboard Features

### KPI Cards

- Minimum Closing Price
- Average Daily Volume
- Maximum Closing Price
- Total Trading Volume

### Visualizations

- Stock Price Trend by Company
- Average Trading Volume by Company
- Highest Closing Price by Company

### Filters

- Sector slicer
- Date range slicer
- Quick time buttons (1M / 3M / 6M / YTD / ALL)

---

## Dashboard Preview

![Dashboard Preview](Dashboard/Stock_Market_Risk_Dashboard_Preview.png)

---

## Key Insights

- Microsoft reached the highest closing price in the selected period.
- NVIDIA generated the strongest average trading activity.
- Tesla showed elevated price volatility.
- Technology sector outperformed in price growth metrics.

## Author

Portfolio project created for job applications by Pelc, Krzysztof.

## Repository Structure

```text
dashboard/
sql/
python/
README.md
requirements.txt
