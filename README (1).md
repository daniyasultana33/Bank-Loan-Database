# 🏦 Bank Loan Performance Report

An interactive analytics project designed to track, analyze, and visualize loan lending performance, MTD/MoM trends, regional/term breakdowns, and borrower risk across Python, SQL, and Power BI.


## Dashboard Preview
![Page 1](Screenshots_bankloan/pg-1.png)
![Page 2](Screenshots_bankloan/pg-2.png)
![Page 3](Screenshots_bankloan/pg-3.png)

## 📊 Key Performance Indicators (KPIs)

* **Total Loan Applications:** Count of all applications (`id`), tracked across Overall, MTD, PMTD, and MoM % change
* **Total Funded Amount:** Total disbursed principal (`loan_amount`) in millions, with MTD/PMTD/MoM tracking
* **Total Amount Received:** Total borrower repayments (`total_payment`) in millions, with MTD/PMTD/MoM tracking
* **Average Interest Rate & DTI:** Portfolio-wide mean `int_rate` and Debt-to-Income (`dti`) ratio
* **Good vs. Bad Loans:** Split between **Good Loans** (`Fully Paid`, `Current`) and **Bad Loans** (`Charged Off`) by count, funding, and recovery share

## 📈 Key Visualizations & Insights

* **Monthly Trends (Area Charts):** Tracks monthly movement in **Total Received Amount** and **Total Loan Applications** over time to spot growth and repayment patterns.
* **Regional Analysis by State (Horizontal Bar Charts):** Ranks states by **Total Funded Amount** and **Total Loan Applications** to highlight top-volume lending markets.
* **Loan Term Distribution (Donut Charts):** Compares `36 months` vs. `60 months` loans across total funded amount and application volume.
* **Borrower & Purpose Breakdown (Bar & Treemap Charts):** Breaks down funding and applications by **Employment Length** (`emp_length`), **Loan Purpose** (`purpose`), and **Home Ownership** (`home_ownership`).
## 🛠️ Tools & Technologies Used

* **Python (Pandas, Matplotlib, Plotly):** Data manipulation, KPI calculations, and chart generation in Jupyter Notebook.
* **SQL (MySQL):** Querying `bankloan` / `financial_loan` records and validating KPI aggregations.
* **Power BI Desktop:** Data modeling, DAX measures, and interactive dashboard reporting.
* **Git & GitHub:** Version control and project documentation.d

## 📁 Repository Structure

```text
├── data/                   # Loan dataset (financial_loan)
├── screenshots/            # Dashboard and chart visual assets
├── sql/                    # SQL scripts for KPIs and segmentation
├── bank_loan_analysis.ipynb # Jupyter Notebook with analysis & charts
└── README.md               # Project documentation