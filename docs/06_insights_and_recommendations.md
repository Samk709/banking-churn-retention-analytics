# Phase 6: Executive Insights & Retention Recommendations

**Project:** Banking Customer Churn & Retention Analytics  
**Portfolio Baseline:** `10,000` Customers | `2,037` Churned (`20.37%`) | `764.86M currency units` Total Deposits | `185.59M currency units` Lost Deposits (`24.26%`) | `4.79M currency units` Annual Revenue-at-Risk Proxy

---

## 1. Top 5 Data-Backed Findings & Concrete Retention Actions

### Finding 1: Germany Is the Bank's Biggest Deposit Bleed (Not Just a Churn-Rate Problem)
* **Evidence:** Germany represents **`25.09%`** of customers (`2,509`), yet drives **`39.96%` of all exits** (`814`, churn rate **`32.44%`**—double France's `16.15%` and Spain's `16.67%`) and **`52.79%` of all lost deposits (`97.97M currency units`)**. Unlike France and Spain, **`0` German customers have a zero balance**—100% hold funded accounts averaging `119,730 currency units`. Female customers in Germany churn at **`37.55%`**, and inactive high-balance (`100K+ currency units`) German customers churn at **`45.06%`** (`55.89M currency units` lost).
* **Business Impact:** Losing one German customer costs nearly **twice as much deposit value** as losing a French or Spanish customer.
* **Concrete Retention Action:** Launch a **Germany-first Retention Task Force** targeting currently retained `100K+ currency units` inactive German accounts (`53` top-priority clients aged 45–65 in our Power BI P1 queue holding `6.99M currency units`) with Relationship Manager check-ins, a gated 6-month `+0.50%` promotional savings rate, and localized service feedback calls.

---

### Finding 2: Mid-Career & Pre-Retirement Customers (Ages 46–65) Churn at Nearly 50%
* **Evidence:** Statistical testing confirms `Age` is the #1 continuous driver (`t = 30.42`, `p < 0.0001`, large effect `Cohen's d = 0.74`). Churned customers average **`44.84` years** vs. `37.41` for retained. Specifically, ages **`46–55` (`50.57%`)** and **`56–65` (`48.32%`)** combine for **`49.92%` churn** (`922` exits out of `1,847`), accounting for **`45.26%` of all exits** and **`82.54M currency units` (`44.47%`) of lost deposits**. In `Germany | Inactive | 56–65`, churn hits **`95.65%`** (`66` of `69`).
* **Business Impact:** The bank is losing customers right at their **peak wealth-accumulation stage**, right before retirement planning and mortgage/investment lock-in.
* **Concrete Retention Action:** Trigger **proactive wealth & retirement advisory outreach at Age 45**—offering fee-free financial reviews, preferential term-deposit rates, and dedicated advisor support for balances `>= 100K currency units`.

---

### Finding 3: The Product Depth Paradox — 2 Products Retain, 1 or 3+ Products Churn
* **Evidence:** `NumOfProducts` has the strongest categorical association with churn (`Chi² = 1,503.63`, `Cramér's V = 0.388`, `p < 0.0001`), following a sharp **U-shaped curve**:
  * **1 Product (`5,084` customers):** **`27.71%` churn**, responsible for **`129.67M currency units` (`69.87%` of all lost deposits)**.
  * **2 Products (`4,590` customers):** **`7.58%` churn** (the retention sweet spot).
  * **3 Products (`266` customers):** **`82.71%` churn** (`18.89M currency units` lost).
  * **4 Products (`60` customers):** **`100.00%` churn** (`60` of `60` exited, `5.62M currency units` lost).
* **Business Impact:** Single-product customers lack switching friction and leave easily with large balances, whereas 3–4 product holders appear to suffer from **over-bundling, hidden fees, or service friction**.
* **Concrete Retention Action:**
  1. **For 1-Product Funded Clients (`Germany 1-Product >= 100K currency units`):** Run a **Second-Product Adoption campaign** (e.g., pair a checking account with a zero-fee high-yield savings or automated investment account) to move them into the `7.58%`-churn 2-product sweet spot.
  2. **For 3+ Product Clients (`8` retained `100K+ currency units` clients in our P2 queue):** Immediately pause aggressive cross-selling and conduct a **product simplification & fee-audit call**.

---

### Finding 4: Inactivity Doubles Churn Risk — Issuing a Credit Card Alone Does Not Retain
* **Evidence:** Inactive members (`4,849` customers) churn at **`26.85%`** (`1,302` exits, **`118.47M currency units` lost**) vs. **`14.27%`** (`735` exits, `67.12M currency units` lost) for Active members (`Chi² = 242.99`, `p < 0.0001`). Crucially, owning a credit card (`HasCrCard`) shows **no meaningful protection** (`20.18%` with card vs. `20.81%` without card; `p = 0.492`). Meanwhile, funded accounts (`Balance > 0`) churn at `24.08%` vs. `13.82%` for zero-balance accounts, and **`Balance >= 100K currency units` accounts drive `85.93%` (`159.49M currency units`) of all lost deposits**.
* **Business Impact:** Measuring retention success by "cards issued" creates a false sense of security while inactive depositors quietly move their cash to competitors.
* **Concrete Retention Action:** Build a **90-Day Inactivity Early-Warning Trigger** on funded (`>= 100K currency units`) accounts—if digital login or transaction activity drops for 60–90 days, trigger automated app nudges, direct-deposit cashback incentives, and an RM check-in call.

---

### Finding 5: Tenure, Salary, and Credit Score Are Non-Drivers — Stop Over-Spending on Them
* **Evidence:** Hypothesis tests prove that **`Tenure`** (`18.87%–21.30%` across bands; `t-test p = 0.166`), **`EstimatedSalary`** (`19.87%–21.47%`; `p = 0.229`), and **`CreditScore`** (`645.4` vs. `651.9`; negligible `Cohen's d = -0.067`, `credit_score_band Chi² p = 0.063`) have **no practical impact** on churn. Even 9–10 year "loyal" veterans churn at **`21.30%`**, slightly *above* the `20.37%` baseline.
* **Business Impact:** Generic "anniversary loyalty rewards," income-tier promotions, or prime credit score perks waste retention budget on customers who are no more or less likely to leave.
* **Concrete Retention Action:** **Reallocate budget** away from broad tenure/credit-score mailers and redirect 100% of discretionary retention incentives to the **4 high-ROI target segments** identified below.

---

## 2. Retention Savings & Financial Impact Model (10%, 20%, 30% Reduction)

To prevent double-counting overlapping customer groups, we grouped our highest-risk cohorts into **4 mutually exclusive priority segments** totaling **`1,713` targeted customers** and **`204,050,089` currency units** in combined deposits (`111,996,800` churned + `92,053,289` retained):

| Mutually Exclusive Target Segment | Total Customers | Total Segment Deposits (currency units) | Churned Customers | Segment Churn Rate | Lost Deposits (currency units) | Annual Revenue-at-Risk (currency units) |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: |
| **1. Germany \| Inactive \| Age 46–65** | `294` | `35,553,530` | `240` | `81.63%` | `29,001,371` | `741,734` |
| **2. Multi-Product (3+) *(excl. Seg 1)*** | `299` | `22,389,870` | `253` | `84.62%` | `21,205,638` | `570,791` |
| **3. Germany \| 1-Product \| Bal ≥ 100K *(excl. 1–2)*** | `916` | `118,154,829` | `357` | `38.97%` | `44,217,716` | `1,123,293` |
| **4. France/Spain \| Inactive \| Age 46–65 \| Bal ≥ 100K** | `204` | `27,951,860` | `126` | `61.76%` | `17,572,075` | `446,852` |
| **Total Top 4 Target Segments** | **`1,713`** (`17.1%`) | **`204,050,089`** | **`976`** (`47.9%` of churn) | **`56.98%`** | **`111,996,800`** (`60.4%` of loss) | **`2,882,670`** (`60.2%` of risk) |

### Explicit Modeling Assumptions (Illustrative & Transparent)
1. **Net Interest Margin (NIM) Proxy (`2.50%`):** Each `1 currency unit` of retained retail deposit earns `2.50%` annually in net interest spread.
2. **Product Fee Proxy (`50 currency units / product / year`):** Each active banking product generates `50 currency units/year` in net fee/interchange revenue.
3. **Mutually Exclusive Cohorts:** Every customer belongs to at most one priority segment above so zero deposits or customers are counted twice.
4. **Full-Cohort Outreach Cost (`150 currency units × all 1,713 targeted customers`):** Because the bank must intervene across the *entire* target cohort before knowing exactly who would exit, outreach/servicing is costed across all **`1,713` customers** (`1,713 × 150 = 256,950 currency units`).
5. **Promotional Rate Cost (`+0.50%` for 6 months = `0.25%` Year-1 cost on deposits):**
   - **Targeted / Opt-In Base Case (`25%` enrollment rate):** In practice, a `+0.50%` 6-month promotional rate is gated or redeemed by `~25%` of eligible targeted balances (`204,050,089 × 0.25% × 25% = 127,531 currency units`). **Total Campaign Cost = `256,950 + 127,531 = 384,481 currency units`.**
   - **100% Blanket Promo Stress Test:** If every single customer across all `204,050,089` currency units of deposits received the 6-month `+0.50%` promo rate automatically (`204,050,089 × 0.25% = 510,125 currency units`), **Total Campaign Cost = `256,950 + 510,125 = 767,075 currency units`.**
6. **Conservative 1-Year Horizon:** Only Year-1 revenue savings are counted (ignoring multi-year Customer Lifetime Value).

### Projected Year-1 Savings & ROI (Gated 25% Promo Uptake Base Case)

| Scenario (Churn Reduction in Top 4 Segments) | Customers Saved | Deposits Preserved (currency units) | Gross Annual Revenue Saved (currency units) | Outreach Cost (`1,713 × 150`) | Promo Rate Cost (`25%` uptake) | Total Campaign Cost (currency units) | **Net Year-1 Gain (currency units)** | **Net Year-1 ROI** | New Bank-Wide Churn Rate |
| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| **Baseline (No Action)** | `0` | `0` | `0` | `0` | `0` | `0` | `0` | — | `20.37%` |
| **10% Reduction** | `98` (`97.6`) | `11,199,680` | `288,267` | `256,950` | `127,531` | `384,481` | **`-96,214`** | **`-25.0%`** | `19.39%` |
| **20% Reduction** | `195` (`195.2`) | `22,399,360` | `576,534` | `256,950` | `127,531` | `384,481` | **`+192,053`** | **`+50.0%`** | `18.42%` |
| **30% Reduction** | `293` (`292.8`) | `33,599,040` | `864,801` | `256,950` | `127,531` | `384,481` | **`+480,320`** | **`+124.9%`** | `17.44%` |

### Stress Test Insight: Why Rate Cuts Must Be Gated (100% Blanket Promo Comparison)
If the bank gave the 6-month `+0.50%` promotional rate unconditionally to **100% of targeted deposits** (`767,075 currency units` total cost), Year-1 net results would be **`-478,808 currency units` (`-62.4%` ROI)** at 10% reduction, **`-190,541 currency units` (`-24.8%` ROI)** at 20%, and **`+97,726 currency units` (`+12.7%` ROI)** at 30%.
* **Break-Even Churn Reduction:** Under the gated (`25%` uptake) model (`384,481` cost vs. `2,882,670` annual revenue-at-risk), the campaign **breaks even at `13.34%` churn reduction** (`~130` customers saved out of `976` historical churners). Under a `100%` blanket promo (`767,075` cost), break-even jumps to **`26.61%` churn reduction** (`~260` customers saved).
* **Commercial Takeaway:** Paying promotional interest to customers who would have stayed anyway creates heavy **deadweight cost**. That is why the bank should start with low-cost behavioral outreach (RM calls, digital reactivation, 2nd-product onboarding) and reserve `+0.50%` rate bonuses strictly for verified high-risk, inactive German depositors (`P1` / opt-in offers).

---

## 3. Limitations & Analytical Caveats

1. **Post-Hoc Segment Selection:** The 4 priority segments were defined *after* observing historical churn in this dataset. In production, segment rules and expected lift (`10%–30%`) should be validated on a **holdout period or controlled A/B pilot** before scaling budget.
2. **Public Teaching Dataset:** `Churn_Modelling.csv` is a static, anonymized benchmark dataset (`10,000` rows) lacking account opening/exit dates, transaction logs, customer service complaints, or competitor interest rates.
3. **Illustrative Financial Assumptions:** The `2.50%` Net Interest Margin, `50 currency units` product fee, `150 currency units` outreach cost, and `+0.50%` promotional rate uptake (`25%`) are illustrative retail banking benchmarks. Before execution, Finance and Treasury must plug in actual internal cost-of-funds, marginal servicing costs, and multi-year Customer Lifetime Value (CLV).
