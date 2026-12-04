"""
Phase 5 Helper: Export Power BI Dimension Sort Tables & Retention Opportunities List
Project: Banking Customer Churn & Retention Analytics
"""

from pathlib import Path
import numpy as np
import pandas as pd
from sklearn.compose import ColumnTransformer
from sklearn.ensemble import RandomForestClassifier
from sklearn.pipeline import Pipeline
from sklearn.preprocessing import OneHotEncoder

IN_PATH = Path("data/processed/churn_cleaned.csv")
OUT_DIR = Path("data/powerbi")
OUT_DIR.mkdir(parents=True, exist_ok=True)

df = pd.read_csv(IN_PATH)

# 1. Dimension Sort Tables (fixes alphabetical sorting in Power BI visuals)
dim_age = pd.DataFrame({
    "age_group": ["18-25", "26-35", "36-45", "46-55", "56-65", "66+"],
    "age_sort_order": [1, 2, 3, 4, 5, 6],
})
dim_balance = pd.DataFrame({
    "balance_band": ["Zero (0)", "Low (<100K)", "Medium (100K-140K)", "High (140K+)"],
    "balance_sort_order": [1, 2, 3, 4],
})
dim_product = pd.DataFrame({
    "product_segment": ["Single Product (1)", "Dual Product (2)", "Multi-Product (3+)"],
    "product_sort_order": [1, 2, 3],
})
dim_credit = pd.DataFrame({
    "credit_score_band": [
        "Poor (<580)", "Fair (580-669)", "Good (670-739)",
        "Very Good (740-799)", "Excellent (800+)"
    ],
    "credit_sort_order": [1, 2, 3, 4, 5],
})

dim_age.to_csv(OUT_DIR / "dim_age_group.csv", index=False, lineterminator="\n")
dim_balance.to_csv(OUT_DIR / "dim_balance_band.csv", index=False, lineterminator="\n")
dim_product.to_csv(OUT_DIR / "dim_product_segment.csv", index=False, lineterminator="\n")
dim_credit.to_csv(OUT_DIR / "dim_credit_score_band.csv", index=False, lineterminator="\n")

# 2. Score all customers with our Phase 4 Random Forest (max_depth=6) for risk ranking
feature_cols = [
    "CreditScore", "Geography", "Gender", "Age", "Tenure",
    "Balance", "NumOfProducts", "HasCrCard", "IsActiveMember", "EstimatedSalary"
]
num_features = ["CreditScore", "Age", "Tenure", "Balance", "NumOfProducts", "EstimatedSalary", "HasCrCard", "IsActiveMember"]
cat_features = ["Geography", "Gender"]

rf_pipe = Pipeline([
    ("prep", ColumnTransformer([
        ("num", "passthrough", num_features),
        ("cat", OneHotEncoder(drop="first"), cat_features),
    ])),
    ("clf", RandomForestClassifier(n_estimators=200, max_depth=6, random_state=42)),
])
rf_pipe.fit(df[feature_cols], df["Exited"])
df["churn_risk_score_pct"] = (rf_pipe.predict_proba(df[feature_cols])[:, 1] * 100).round(1)

# 3. Build Actionable High-Risk, High-Value Retention Target List (currently retained: Exited = 0)
retained = df[df["Exited"] == 0].copy()
retained["priority_tier"] = np.select(
    [
        (retained["Geography"] == "Germany") & (retained["Age"].between(45, 65)) & (retained["IsActiveMember"] == 0) & (retained["Balance"] >= 100_000),
        (retained["NumOfProducts"] >= 3) & (retained["Balance"] >= 100_000),
        (retained["Geography"] != "Germany") & (retained["Age"].between(45, 65)) & (retained["IsActiveMember"] == 0) & (retained["Balance"] >= 100_000),
        (retained["Balance"] >= 100_000) & (retained["churn_risk_score_pct"] >= 30.0),
    ],
    [
        "P1: Germany Inactive Age 45-65 (Bal >= 100K)",
        "P2: Multi-Product 3+ (Bal >= 100K)",
        "P3: France/Spain Inactive Age 45-65 (Bal >= 100K)",
        "P4: Other High-Risk Watchlist (Risk >= 30%, Bal >= 100K)",
    ],
    default="Not Targeted",
)

targets = retained[retained["priority_tier"] != "Not Targeted"].copy()
targets["annual_nim_at_risk"] = (targets["Balance"] * 0.025).round(2)
targets["recommended_action"] = np.select(
    [
        targets["priority_tier"].str.startswith("P1"),
        targets["priority_tier"].str.startswith("P2"),
        targets["priority_tier"].str.startswith("P3"),
        targets["priority_tier"].str.startswith("P4"),
    ],
    [
        "Dedicated RM call + savings rate bonus + digital re-activation",
        "Product simplification review + fee waiver + RM concierge",
        "Targeted digital reactivation campaign + dual-product bundle offer",
        "Proactive check-in + personalized loyalty rate offer",
    ],
    default="",
)

cols_out = [
    "CustomerId", "Geography", "Gender", "Age", "age_group", "Tenure",
    "Balance", "balance_band", "NumOfProducts", "product_segment",
    "IsActiveMember", "CreditScore", "EstimatedSalary",
    "churn_risk_score_pct", "priority_tier", "annual_nim_at_risk", "recommended_action"
]
targets = targets[cols_out].sort_values(["priority_tier", "Balance"], ascending=[True, False])
targets.to_csv(OUT_DIR / "retention_opportunities.csv", index=False, lineterminator="\n")

print("=== POWER BI EXPORTS VERIFICATION ===")
print(f"Total retention targets exported: {len(targets):,}")
summary = targets.groupby("priority_tier").agg(
    customers=("CustomerId", "count"),
    total_balance=("Balance", "sum"),
    avg_balance=("Balance", "mean"),
    avg_risk_pct=("churn_risk_score_pct", "mean"),
    annual_nim_at_risk=("annual_nim_at_risk", "sum"),
).round(2)
print(summary.to_string())
print("\nTotal Retained Deposits in Target List:", f"{targets['Balance'].sum():,.2f}")
print("Total Annual NIM at Risk in Target List:", f"{targets['annual_nim_at_risk'].sum():,.2f}")
