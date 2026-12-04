# Banking Customer Churn & Retention Analytics

> **Project Status:** Core data cleaning, MySQL analysis, Python statistical testing, supporting churn modeling, and ROI recommendations are **complete**. The interactive Power BI dashboard (`4` pages) is currently **in progress** (theme, dimension tables, and scored retention target list are prepared in `powerbi/` and `data/powerbi/`).

---

## 1. Business Problem
A retail bank operating across France, Germany, and Spain is experiencing elevated customer attrition (**20.37% overall churn**), draining **24.26% of total deposit balances** (`185.59M` out of `764.86M currency units`). Because retention budgets (Relationship Manager outreach, promotional savings rates, product reviews) are limited, leadership needs to know:
- **Who** is leaving and **where** deposit losses concentrate,
- **Why** customers exit (statistical drivers vs. non-drivers), and
- **Which currently retained, high-value customers** to target first for maximum ROI.

---

## 2. Dataset Overview
- **Source:** Kaggle *Bank Customer Churn / Churn Modelling* dataset (`Churn_Modelling.csv`)
- **Size:** `10,000` unique retail banking customers (`0` missing values, `0` duplicate `CustomerId`s)
- **Raw Features (`14` columns):** `RowNumber`, `CustomerId`, `Surname`, `CreditScore`, `Geography`, `Gender`, `Age`, `Tenure`, `Balance`, `NumOfProducts`, `HasCrCard`, `IsActiveMember`, `EstimatedSalary`, `Exited`
- **Engineered Features (`7` added in `churn_cleaned.csv`):** `age_group`, `tenure_band`, `zero_balance_flag`, `balance_band`, `credit_score_band`, `salary_band`, `product_segment`

---

## 3. Analytical Approach & Tools

| Stage | Status | Tools Used | Deliverable |
| :--- | :--- | :--- | :--- |
| **1. Business Framing & KPIs** | Complete | Domain KPI Framework | Churn, retention, deposit exposure & Revenue-at-Risk proxy |
| **2. Data Audit & Feature Engineering** | Complete | Python (`pandas`, `numpy`) | [phase2_data_cleaning.py](scripts/phase2_data_cleaning.py) → generates `data/processed/churn_cleaned.csv` locally |
| **3. Exploratory SQL Analysis** | Complete | MySQL 8.0 (CTEs, Window Functions, `CASE`) | [phase3_churn_analysis.sql](sql/phase3_churn_analysis.sql) (`16` queries) |
| **4. Statistical Testing & Supporting Model** | Complete | Python (`scipy`, `matplotlib`, `seaborn`, `scikit-learn`) | [04_eda_statistical_analysis.ipynb](notebooks/04_eda_statistical_analysis.ipynb) + `7` PNG charts |
| **5. Power BI Dashboard** | **In Progress** | Power BI Desktop, DAX | [theme.json](powerbi/theme.json), [phase5_prepare_powerbi.py](scripts/phase5_prepare_powerbi.py), `data/powerbi/` |
| **6. Insights & ROI Recommendations** | Complete | Financial Impact Modeling | [06_insights_and_recommendations.md](docs/06_insights_and_recommendations.md) |

---

## 4. Key Findings (Verified from Data)

1. **Germany Drives 52.79% of All Lost Deposits:** Germany represents `25.09%` of customers (`2,509`), yet accounts for **`39.96%` of churners** (`32.44%` churn rate vs. `16.15%` in France and `16.67%` in Spain) and **`97.97M currency units` in lost deposits**. Every German customer holds a funded balance (`0` zero-balance accounts).
2. **Ages 46–65 Churn at Nearly 50%:** `Age` is the strongest continuous driver (`t = 30.42`, `p < 0.0001`, `Cohen's d = 0.74`). Ages `46–55` (`50.57%`) and `56–65` (`48.32%`) combine for **`49.92%` churn**, losing `82.54M currency units` (`44.47%` of lost deposits).
3. **The Product Depth Paradox (U-Shaped Risk):** `NumOfProducts` is the strongest categorical driver (`Chi² = 1,503.63`, `Cramér's V = 0.388`, `p < 0.0001`). **2 products** is the retention sweet spot (**`7.58%` churn**), whereas **1 product** loses `129.67M currency units` (`27.71%` churn) and **3–4 products** collapse (`82.71%` and `100.00%` churn).
4. **Inactivity Doubles Attrition; Credit Cards Don't Protect:** Inactive members churn at **`26.85%`** vs. **`14.27%`** for active members (`p < 0.0001`), while `HasCrCard` is statistically insignificant (`20.18%` vs. `20.81%`, `p = 0.492`). Funded accounts (`>= 100K currency units`) represent **`85.93%` (`159.49M currency units`)** of all lost deposits.
5. **Tenure, Salary & Credit Score Are Non-Drivers:** `Tenure` (`p = 0.166`), `EstimatedSalary` (`p = 0.229`), and `credit_score_band` (`p = 0.063`) show no meaningful business impact.
6. **Model Validation & ROI Impact:** A shallow Random Forest (`max_depth=6`, `ROC-AUC = 0.862`, `Accuracy = 85.95%`) confirms the top drivers (`Age`, `NumOfProducts`, `IsActiveMember`, `Geography_Germany`, `Balance`). Targeting `4` mutually exclusive high-risk segments (`1,713` customers and `976` churners — `17.1%` of base, `60.4%` of lost deposits) breaks even at **`13.34%` churn reduction** under a gated promo model and delivers **`+50.0%` Year-1 ROI** (`+192,053 currency units` net) at `20%` churn reduction.

---

## 5. Visual Highlights & Dashboard Placeholders

### Python EDA & Statistical Visuals (Completed)
| Churn by Key Drivers | Multi-Segment Heatmap |
| :---: | :---: |
| ![Churn by Key Segments](images/03_churn_by_key_segments.png) | ![Segment Heatmap](images/05_segment_heatmap_geo_age_activity.png) |

| Deposit Exposure | Supporting Model Drivers |
| :---: | :---: |
| ![Balance and Deposit Exposure](images/04_balance_and_deposit_exposure.png) | ![Model Feature Importance](images/07_model_feature_importance.png) |

### Power BI Dashboard Screenshots (*In Progress*)
*The 4-page Power BI report is currently being built using `data/processed/churn_cleaned.csv`, `data/powerbi/`, and `powerbi/theme.json`. Screenshots will be added below once finalized:*

- **Page 1 – Executive Summary:** *(Screenshot placeholder – in progress)* `<!-- ![Executive Summary](images/pbi_page1_executive_summary.png) -->`
- **Page 2 – Customer Profile:** *(Screenshot placeholder – in progress)* `<!-- ![Customer Profile](images/pbi_page2_customer_profile.png) -->`
- **Page 3 – Tenure, Balance & Activity:** *(Screenshot placeholder – in progress)* `<!-- ![Tenure Balance Activity](images/pbi_page3_tenure_balance_activity.png) -->`
- **Page 4 – Retention Opportunities:** *(Screenshot placeholder – in progress)* `<!-- ![Retention Opportunities](images/pbi_page4_retention_opportunities.png) -->`

---

## 6. Project Structure
```text
├── .gitignore                              # Excludes venv, caches, checkpoints, Power BI temp files & raw CSV
├── README.md
├── requirements.txt                        # Pinned minimum Python dependencies
│   (Churn_Modelling.csv)                   # Raw Kaggle dataset — download locally per Step 1 (git-ignored)
├── data/                                   # Local only (git-ignored; generated via scripts below)
│   ├── processed/
│   │   └── churn_cleaned.csv               # Generated by scripts/phase2_data_cleaning.py
│   └── powerbi/                            # Generated by scripts/phase5_prepare_powerbi.py
│       ├── dim_age_group.csv
│       ├── dim_balance_band.csv
│       ├── dim_credit_score_band.csv
│       ├── dim_product_segment.csv
│       └── retention_opportunities.csv
├── docs/
│   ├── 06_insights_and_recommendations.md  # Top 5 findings, ROI sensitivity model & limitations
│   └── 07_portfolio_packaging.md           # Resume bullets, LinkedIn copy, pitch & interview Q&A
├── images/                                 # 7 publication-ready PNG charts from Phase 4
├── notebooks/
│   └── 04_eda_statistical_analysis.ipynb   # Univariate, bivariate, stats tests & supporting models
├── powerbi/
│   └── theme.json                          # Custom banking color palette & visual theme
├── scripts/
│   ├── phase2_data_cleaning.py             # Automated data quality audit & feature engineering
│   └── phase5_prepare_powerbi.py           # Generates Power BI sort tables & risk-scored target list
└── sql/
    └── phase3_churn_analysis.sql           # MySQL 8.0 DDL + 16 basic-to-advanced queries
```

---

## 7. How to Run (Step-by-Step from Project Root)

### Prerequisites
- **Python 3.10+** (for data prep, EDA, hypothesis testing, and Power BI exports)
- **MySQL 8.0+** (optional, to run the SQL script against a live MySQL instance)
- **Power BI Desktop** (optional, for the in-progress interactive dashboard)

### Step 1: Download the Dataset & Clone the Repository
1. Download `Churn_Modelling.csv` from Kaggle: https://www.kaggle.com/datasets/shrutimechlearn/churn-modelling
2. Clone this repository and place `Churn_Modelling.csv` directly in the **project root** (the same folder as `README.md` and `requirements.txt`).

### Step 2: Create a Clean Virtual Environment & Install Dependencies
Run all commands from the **project root**:

**Windows (PowerShell):**
```powershell
git clone <your-repo-url>
cd <repo-folder>
# Place Churn_Modelling.csv in this project root folder
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
```

**macOS / Linux:**
```bash
git clone <your-repo-url>
cd <repo-folder>
# Place Churn_Modelling.csv in this project root folder
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

### Step 3: Clean Raw Data & Engineer Features
Generates `data/processed/churn_cleaned.csv` (`10,000` rows × `20` columns):
```bash
python scripts/phase2_data_cleaning.py
```

### Step 4: Execute the EDA & Statistical Notebook ("Run All")
Executes all exploratory charts, hypothesis tests, and supporting models, saving all `7` PNGs to `images/`:
```bash
jupyter nbconvert --to notebook --execute notebooks/04_eda_statistical_analysis.ipynb --inplace
```
*(Or open interactively with `jupyter notebook notebooks/04_eda_statistical_analysis.ipynb` and click **Kernel → Restart & Run All**.)*

### Step 5: Generate Power BI Helper & Retention Target Tables
Generates the `4` dimension sort CSVs and `retention_opportunities.csv` in `data/powerbi/`:
```bash
python scripts/phase5_prepare_powerbi.py
```

### Step 6: Run MySQL Queries (Optional)
1. Start MySQL 8.0+ from the project root with local file loading enabled:
   ```bash
   mysql --local-infile=1 -u root -p
   ```
2. Run the table DDL and `LOAD DATA LOCAL INFILE 'data/processed/churn_cleaned.csv'` section in [phase3_churn_analysis.sql](sql/phase3_churn_analysis.sql), then execute queries `Q1`–`Q16`. *(Note: All `16` queries were also verified in Python `sqlite3` against `churn_cleaned.csv`.)*

---

## 8. Data Source & Licensing
- **Dataset:** *Churn Modelling* (`Churn_Modelling.csv`), hosted on Kaggle by `shrutimechlearn`: https://www.kaggle.com/datasets/shrutimechlearn/churn-modelling
- **Redistribution Policy:** The dataset's license on Kaggle is listed as **Unknown**. To respect licensing boundaries, neither the raw dataset (`Churn_Modelling.csv`) nor derived CSV files (`data/processed/`, `data/powerbi/`) are redistributed in this repository. Follow **Step 1** and **Steps 3–5** above to download the source file from Kaggle and regenerate all derived data files locally.

---

## 9. Limitations
- **Post-Hoc Segment Selection:** Priority target segments were identified after observing historical churn; expected lift (`10%–30%`) requires A/B pilot or holdout validation before scaling.
- **Public Teaching Dataset:** `Churn_Modelling.csv` is a static, anonymized benchmark dataset lacking account dates, transaction logs, customer complaints, or competitor rates.
- **Illustrative Financial Assumptions:** The `2.50%` NIM, `50 currency units` product fee, `150 currency units` outreach cost, and `+0.50%` promotional rate uptake (`25%`) are illustrative assumptions that must be calibrated with Finance before deployment.
