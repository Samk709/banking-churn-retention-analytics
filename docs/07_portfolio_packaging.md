# Phase 7: Portfolio Packaging & Interview Readiness Kit

This guide packages your completed work honestly and professionally—highlighting everything you have **executed and verified** (data cleaning, MySQL analysis, statistical testing, supporting churn modeling, and ROI modeling) while keeping the Power BI dashboard accurately labeled as **in progress** until you finish building the `.pbix` file.

---

## 1. GitHub Repository & Pre-Publish Checklist
- [x] `README.md`, `requirements.txt`, and `.gitignore` created in project root with problem framing, exact metrics, embedded Python charts, Power BI screenshot placeholders, and limitations.
- [x] `scripts/phase2_data_cleaning.py` and `scripts/phase5_prepare_powerbi.py` committed (dataset CSVs in `Churn_Modelling.csv`, `data/processed/`, and `data/powerbi/` are git-ignored and generated locally).
- [x] `sql/phase3_churn_analysis.sql` (`16` MySQL queries) committed.
- [x] `notebooks/04_eda_statistical_analysis.ipynb` + `7` PNG charts in `images/` committed.
- [x] `docs/06_insights_and_recommendations.md` committed.
- [ ] **To do before removing "In Progress":** Build the 4-page `.pbix` report using Phase 5's guide, save screenshots (`pbi_page1_executive_summary.png`, etc.) into `images/`, uncomment the image links in `README.md`, and update the Power BI status badge to **Complete**.

---

## 2. Resume Bullet Points (Completed Work Only — Quantified & Honest)

Pick **3 or 4 bullets** depending on space on your resume:

* **Retail Banking Customer Churn & Retention Analytics** *(Python, MySQL, scikit-learn)*
  * **Data Prep & SQL Analytics:** Audited and cleaned `10,000` retail banking records in Python (engineering `7` life-stage, deposit, and product segments) and ran and analyzed `16` MySQL queries using CTEs, `CASE` tiering, and window functions (`DENSE_RANK`, `ROW_NUMBER`, cumulative Pareto `SUM() OVER`), uncovering that `20.37%` customer churn drains **`24.26%` (`185.59M` currency units) of total deposits**.
  * **Statistical Hypothesis Testing:** Validated churn drivers using Chi-Square tests (with Cramér's V) and Welch's t-tests (with Cohen's d), proving `NumOfProducts` (`V = 0.388`) and `Age` (`d = 0.739`) drive attrition while disproving `Tenure` (`p = 0.166`), `EstimatedSalary` (`p = 0.229`), and `HasCrCard` (`p = 0.492`) as retention levers.
  * **Supporting Predictive Modeling:** Built Logistic Regression and shallow Random Forest (`ROC-AUC = 0.862`, `Accuracy = 85.95%`) baselines in `scikit-learn`, demonstrating why tree models outperform linear models (`+0.088` AUC) on U-shaped product churn (`7.58%` at 2 products vs. `82.71%–100%` at 3–4 products).
  * **Retention Strategy & Financial ROI Modeling:** Isolated `4` mutually exclusive high-risk segments (`1,713` customers / `976` churners — `17.1%` of customers driving `60.4%` of deposit losses) and built a Year-1 retention ROI model incorporating outreach and promotional rate costs, identifying a **`13.34%` break-even threshold** and **`+50.0%` net Year-1 ROI** at `20%` churn reduction.

---

## 3. LinkedIn Project Description (Copy-Paste Ready)

> **Banking Customer Churn & Retention Analytics | SQL (MySQL) • Python • Statistical Testing • scikit-learn**
>
> Most churn analyses stop at "who left?"—I built this end-to-end retail banking project to answer **how much deposit value is bleeding, why, and which customers a retention team should call first.**
>
> Working with `10,000` customer records (`Churn_Modelling.csv`), I built a reproducible pipeline across Python (`pandas`, `scipy`, `seaborn`, `scikit-learn`) and MySQL (`16` analytical queries using CTEs and window functions):
>
> 🔍 **Key Findings:**
> • **20.37% churn drains 24.26% of deposits (`185.59M` currency units):** Churned customers carry 25% higher average balances than retained ones.
> • **Germany drives 52.79% of all lost deposits (`97.97M`):** German customers churn at `32.44%` (double France and Spain) with zero unfunded accounts.
> • **The Product Depth Paradox:** `2` products is the sweet spot (`7.58%` churn), while `1`-product holders lose `129.67M` and `3–4` product holders churn at `82.7%–100%`.
> • **What doesn't matter:** Hypothesis testing (`p > 0.05` or negligible effect sizes) proved `Tenure`, `EstimatedSalary`, `CreditScore`, and `HasCrCard` are non-drivers—helping reallocate retention spend.
> • **ROI & Break-Even:** Targeting `4` mutually exclusive segments (`1,713` customers, `976` churners accounting for `60.4%` of lost deposits) breaks even at **`13.34%` churn reduction** under a gated promotional offer and yields **`+50.0%` Year-1 ROI** at `20%` reduction.
>
> 📊 *Currently completing the interactive 4-page Power BI executive dashboard (data model, theme, and risk-scored target list are already live in the repo).*
>
> 🔗 Repo link: `[https://github.com/Samk709/banking-churn-retention-analytics.git]`

---

## 4. Two-Minute Interview Pitch (Simple, Natural English)

> *"For my portfolio project, I analyzed customer churn for a retail bank using a 10,000-customer dataset across France, Germany, and Spain. Rather than jumping straight into machine learning, I approached it the way a bank analyst would—focusing on deposit exposure and actionable retention decisions.*
>
> *First, I audited the data in Python. While there were no missing values or duplicates, I noticed that 36% of customers had zero balance, which distorted simple averages. So I engineered 7 business segments—including age groups, zero-balance flags, FICO credit bands, and product tiers.*
>
> *Next, I ran and analyzed 16 MySQL queries using CTEs and window functions to quantify the financial problem. Overall churn was 20.37%, but the bank was losing 24.26% of its total deposits—185.6 million currency units—because funded customers were leaving faster than zero-balance accounts. Germany stood out immediately: it had only 25% of customers, yet accounted for 53% of all lost deposits with a 32.4% churn rate.*
>
> *In Python, I ran Chi-Square tests with Cramér's V and Welch's t-tests with Cohen's d to separate real drivers from noise. Age (46–65 churning near 50%), product count, Germany, and inactivity were the true drivers, whereas tenure, salary, credit score, and owning a credit card had practically zero impact. Interestingly, product count had a U-shaped curve—2 products had just 7.6% churn, while 3 or 4 products jumped to 83%–100% churn. That's why a simple Random Forest reached 0.862 ROC-AUC while linear Logistic Regression lagged at 0.775.*
>
> *Finally, I grouped the top risk cohorts into 4 mutually exclusive segments—just 17% of the bank that drives 60% of deposit losses—and modeled a retention campaign across all 1,713 customers, factoring in both outreach costs and a gated promotional interest rate. The break-even point is a 13.3% churn reduction, and a 20% reduction delivers a +50% Year-1 ROI. Right now, I'm finishing the 4-page Power BI dashboard so Relationship Managers can filter and act on the top retained at-risk clients directly."*

---

## 5. 10 Likely Interview Questions & Short Model Answers

### 1. What is the break-even churn reduction for your retention campaign, and why does it matter?
**Model Answer:** Under our gated campaign model (costing `150` currency units per outreach across all `1,713` targeted customers = `256,950`, plus a 6-month `+0.50%` promotional rate at `25%` uptake = `127,531`, totaling `384,481`), against `2,882,670` in annual revenue-at-risk across those 4 segments, **break-even is `13.34%` churn reduction** (`~130` customers saved). If the bank gave the promo rate unconditionally to 100% of balances (`767,075` total cost), break-even jumps to **`26.61%`**. This proves to leadership why rate incentives must be gated to high-risk inactive accounts rather than blasted across the whole cohort.

### 2. What are the main limitations of your analysis?
**Model Answer:** Three main ones: (1) **Post-hoc segment selection**—the 4 priority segments were chosen *after* inspecting churn in this dataset, so lift estimates (`10%–30%`) need an A/B pilot or holdout validation before scaling; (2) **Public teaching dataset**—it's a static 10,000-row benchmark without timestamps, transaction logs, complaints, or competitor interest rates; and (3) **Illustrative financial assumptions**—our `2.5%` NIM, `50` product fee, `150` outreach cost, and `25%` promo uptake are benchmark proxies that Finance would calibrate with real cost-of-funds and multi-year Customer Lifetime Value.

### 3. Why did Pearson correlation say `NumOfProducts` had almost no relationship with churn (`r = -0.05`), even though it's your #1 categorical driver?
**Model Answer:** Pearson correlation only measures straight-line relationships. `NumOfProducts` has a strong **U-shaped relationship**: churn drops from `27.7%` (1 product) to `7.6%` (2 products), then shoots up to `82.7%` (3 products) and `100%` (4 products). The drop and spike cancel each other out in a linear correlation, which is why non-linear Chi-Square testing (`Cramér's V = 0.388`) and tree models caught it immediately.

### 4. You found `CreditScore` was statistically significant (`p = 0.0085`) in a t-test—why did you still recommend ignoring it?
**Model Answer:** Because with `10,000` rows, even tiny, meaningless gaps look statistically significant. Churned customers averaged `645.4` vs. `651.9` for retained—only a `6.5`-point difference (`Cohen's d = -0.067`, negligible), and `credit_score_band` wasn't even significant in Chi-Square (`p = 0.063`). In business analytics, you pair p-values with **effect sizes** so you don't chase noise.

### 5. Why did overall `Balance` differ strongly between churned and retained (`p < 0.0001`), yet among funded accounts (`Balance > 0`) it wasn't significant (`p = 0.174`)?
**Model Answer:** Because `36.17%` of customers hold `0.00` balance, and zero-balance accounts churn at only `13.8%` (all located in France/Spain), pulling down the retained average (`72.7K` vs. `91.1K`). Once you filter to funded accounts (`Balance > 0`), both churned (`120.7K`) and retained (`119.5K`) sit near `120K`. The real risk comes from **having a funded account in an inactive or German cohort**, not from subtle balance differences above 100K.

### 6. Why did you keep `359` high-age outliers (`Age > 62`) and `3,617` zero-balance accounts instead of removing them?
**Model Answer:** In banking, customers aged 63–92 and zero-balance checking accounts are valid customers, not data errors. Deleting or capping them would bias our demographic churn rates and overstate average deposit holdings. Instead, I kept all records and used `age_group` and `zero_balance_flag` to isolate them cleanly.

### 7. Your Random Forest has `85.95%` accuracy and `0.862` ROC-AUC, yet Recall is only `35.9%`. Is that model useful?
**Model Answer:** Yes—when used correctly! Because only `20.37%` of customers churn, the default `0.50` probability cutoff is too strict, causing low recall (`35.9%`) even though precision is `88.0%`. In practice, the bank doesn't use a hard `0.50` yes/no cutoff; it uses the model's **predicted churn probability** to rank retained customers from riskiest to safest and match outreach volume to Relationship Manager capacity (or lower the threshold to `~0.30`).

### 8. How did you avoid double-counting when modeling savings across your 4 priority segments?
**Model Answer:** Customers overlap—for example, a 50-year-old inactive German customer with 3 products falls into multiple risk buckets. I enforced **mutually exclusive conditional logic** (`np.select` in Python / sequential `CASE` in SQL) so each of the `1,713` customers is assigned to only one priority segment, ensuring zero double-counting of saved customers or deposits.

### 9. Which SQL window functions did you use, and what business problem did each solve?
**Model Answer:** I used three: (1) `SUM(...) OVER ()` to compare each country's `% of customers` against its `% of lost deposits` (exposing Germany's `25.1%` vs. `52.8%` gap); (2) `DENSE_RANK()` to rank multi-attribute segments (`Geography + age_group + activity`) by both churn rate and deposit loss simultaneously; and (3) `ROW_NUMBER() OVER (PARTITION BY Geography ORDER BY Balance DESC)` plus cumulative `SUM() OVER (ORDER BY ...)` to pull top-3 high-balance churners per country and verify Pareto deposit concentration.

### 10. If you had 3 more months and live bank data, what would you ask for next?
**Model Answer:** I would request (1) **monthly time-series snapshots** (login frequency, deposit balance trend over the 90 days *before* exit) to build true early-warning triggers; (2) **product-level details** (which exact 3rd/4th product causes `83%–100%` churn); and (3) **internal Net Interest Margin, servicing costs, and A/B test results** from a small pilot in Germany to measure real retention lift and Customer Lifetime Value.
