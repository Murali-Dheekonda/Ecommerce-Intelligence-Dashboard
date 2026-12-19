# E-Commerce Intelligence & Customer Analytics Dashboard (Olist)

End-to-end data analytics project built using **Python, SQL (SQLite), and Power BI (DAX)** to analyze ~100K real Brazilian e-commerce orders from the Olist dataset—uncovering revenue trends, delivery bottlenecks, customer retention, and seller performance.

---

## Key Business Metrics
- **Delivered GMV:** $15M
- **Delivered Orders:** 96K
- **Average Order Value (AOV):** $159.83
- **Average Review Score:** 4.2 / 5.0
- **Total Unique Customers:** 93,358
- **Repeat Purchase Rate:** 3.0%

---

## Dashboard Overview (4-Page Power BI Report)

### 1. Executive Overview
High-level KPIs, monthly revenue and order trends, top product categories, payment method share, and delivery snapshots.

### 2. Delivery & Review Analysis
Tracks on-time vs. late deliveries (8.1% late, 12.6 avg delivery days), late delivery % by state, and how delays impact customer review scores.

### 3. Customer Segments & RFM
Customer retention analysis and RFM (Recency, Frequency, Monetary) segmentation across 93,358 unique buyers.

### 4. Product & Seller Performance
Top 10 product categories by revenue, payment method breakdown (`credit_card` 75.24%, `boleto` 19.46%), and top seller states led by SP ($10.0M).

---

## Tech Stack
- **Python:** Pandas, NumPy, Matplotlib, Seaborn (EDA, data cleaning, RFM feature engineering)
- **SQL (SQLite):** Relational database modeling and business KPI queries
- **Power BI & DAX:** Star-schema data modeling, custom DAX measures, interactive cross-filtering

---

## Project Structure
```text
Ecommerce-Intelligence-Dashboard/
├── dashboards/
│   └── Ecommerce_Analytics_Dashboard.pbix   # Final 4-page Power BI report
├── notebooks/
│   ├── 01_data_understanding.ipynb          # Initial data profiling & quality checks
│   ├── 02_eda_all_tables.ipynb              # Exploratory data analysis
│   └── 03_data_cleaning.ipynb               # Cleaning & RFM table creation
├── sql/
│   └── business_analysis.sql                # SQL queries for KPIs & delivery impact
├── src/
│   └── build_database.py                    # Python script to load CSVs into SQLite
└── README.md



## How to Run Locally
1. Clone this repository:
   ```bash
  git clone https://github.com/Murali-Dheekonda/Ecommerce-Intelligence-Dashboard.git
   ```
2. Download the **Olist Brazilian E-Commerce dataset** from Kaggle and place the CSV files in `data/raw/`.
3. Run the notebooks in order (`01` → `02` → `03`) to generate cleaned datasets.
4. Run `python src/build_database.py` to build the SQLite database.
5. Open `dashboards/Ecommerce_Analytics_Dashboard.pbix` in Power BI Desktop to explore interactively.

---

## Author
**Murali Dheekonda**
- Data Analyst | Python • SQL • Power BI
