"""
Phase 2: Data Cleaning & Feature Engineering
Project: Banking Customer Churn & Retention Analytics

Purpose:
    1. Run automated data quality checks (nulls, duplicates, data types, ranges, outliers).
    2. Apply documented cleaning decisions (drop non-analytical RowNumber, trim strings, enforce dtypes).
    3. Engineer 7 business-aligned features for SQL, Python EDA, and Power BI.
    4. Export a clean, analysis-ready dataset to data/processed/churn_cleaned.csv.
"""

from pathlib import Path
import numpy as np
import pandas as pd


RAW_PATH = Path("Churn_Modelling.csv")
OUT_PATH = Path("data/processed/churn_cleaned.csv")


def audit_data_quality(df: pd.DataFrame) -> None:
    """Print a structured data quality report before cleaning."""
    print("=== DATA QUALITY AUDIT ===")
    print(f"Rows: {df.shape[0]:,} | Columns: {df.shape[1]}")
    print("\nMissing values per column:")
    print(df.isnull().sum().to_string())

    print(f"\nExact duplicate rows: {df.duplicated().sum()}")
    print(f"Duplicate CustomerId: {df['CustomerId'].duplicated().sum()}")
    print(f"Duplicate RowNumber:  {df['RowNumber'].duplicated().sum()}")

    # Check domain validity for key numeric and binary fields
    checks = {
        "Age < 18 or Age > 100": ((df["Age"] < 18) | (df["Age"] > 100)).sum(),
        "CreditScore < 300 or > 850": ((df["CreditScore"] < 300) | (df["CreditScore"] > 850)).sum(),
        "Balance < 0": (df["Balance"] < 0).sum(),
        "EstimatedSalary <= 0": (df["EstimatedSalary"] <= 0).sum(),
        "Tenure < 0 or > 10": ((df["Tenure"] < 0) | (df["Tenure"] > 10)).sum(),
        "Invalid binary flags": (
            ~df["HasCrCard"].isin([0, 1])
            | ~df["IsActiveMember"].isin([0, 1])
            | ~df["Exited"].isin([0, 1])
        ).sum(),
    }
    print("\nDomain validity checks:")
    for rule, count in checks.items():
        print(f"  - {rule}: {count}")


def clean_data(df: pd.DataFrame) -> pd.DataFrame:
    """Apply documented cleaning steps while preserving CustomerId as primary key."""
    cleaned = df.copy()

    # Trim whitespace from text columns for consistent grouping in SQL and Power BI
    for col in ["Surname", "Geography", "Gender"]:
        cleaned[col] = cleaned[col].astype(str).str.strip()

    # Drop RowNumber (sequential CSV index with no business meaning)
    cleaned = cleaned.drop(columns=["RowNumber"])

    # Enforce explicit numeric types
    int_cols = [
        "CustomerId",
        "CreditScore",
        "Age",
        "Tenure",
        "NumOfProducts",
        "HasCrCard",
        "IsActiveMember",
        "Exited",
    ]
    for col in int_cols:
        cleaned[col] = cleaned[col].astype("int64")

    cleaned["Balance"] = cleaned["Balance"].astype("float64").round(2)
    cleaned["EstimatedSalary"] = cleaned["EstimatedSalary"].astype("float64").round(2)

    return cleaned


def engineer_features(df: pd.DataFrame) -> pd.DataFrame:
    """Create business-aligned demographic, behavioral, and financial segments."""
    feat = df.copy()

    # 1. Age Groups (life-stage banking segments)
    feat["age_group"] = pd.cut(
        feat["Age"],
        bins=[17, 25, 35, 45, 55, 65, 120],
        labels=["18-25", "26-35", "36-45", "46-55", "56-65", "66+"],
    ).astype(str)

    # 2. Tenure Bands (customer relationship lifecycle)
    feat["tenure_band"] = pd.cut(
        feat["Tenure"],
        bins=[-1, 2, 5, 8, 10],
        labels=["0-2 yrs (New)", "3-5 yrs (Growing)", "6-8 yrs (Established)", "9-10 yrs (Loyal)"],
    ).astype(str)

    # 3. Zero-Balance Flag (1 = zero deposit balance, 0 = funded account)
    feat["zero_balance_flag"] = np.where(feat["Balance"] == 0, 1, 0)

    # 4. Balance Bands (separates zero-balance accounts from funded deposit tiers)
    feat["balance_band"] = np.select(
        [
            feat["Balance"] == 0,
            feat["Balance"] < 100_000,
            feat["Balance"] < 140_000,
            feat["Balance"] >= 140_000,
        ],
        [
            "Zero (0)",
            "Low (<100K)",
            "Medium (100K-140K)",
            "High (140K+)",
        ],
        default="Unknown",
    )

    # 5. Credit Score Bands (standard retail banking FICO-style tiers)
    feat["credit_score_band"] = pd.cut(
        feat["CreditScore"],
        bins=[0, 579, 669, 739, 799, 900],
        labels=[
            "Poor (<580)",
            "Fair (580-669)",
            "Good (670-739)",
            "Very Good (740-799)",
            "Excellent (800+)",
        ],
    ).astype(str)

    # 6. Salary Bands (income tiers aligned to ~50K intervals)
    feat["salary_band"] = pd.cut(
        feat["EstimatedSalary"],
        bins=[-1, 50_000, 100_000, 150_000, 1_000_000],
        labels=["Low (<50K)", "Lower-Mid (50K-100K)", "Upper-Mid (100K-150K)", "High (150K+)"],
    ).astype(str)

    # 7. Products-per-Customer Segment (combines rare 3 and 4 product holders)
    feat["product_segment"] = np.select(
        [
            feat["NumOfProducts"] == 1,
            feat["NumOfProducts"] == 2,
            feat["NumOfProducts"] >= 3,
        ],
        [
            "Single Product (1)",
            "Dual Product (2)",
            "Multi-Product (3+)",
        ],
        default="Unknown",
    )

    return feat


def print_feature_summary(df: pd.DataFrame) -> None:
    """Print segment counts and churn rates for engineered features."""
    print("\n=== ENGINEERED FEATURE DISTRIBUTIONS ===")
    features = [
        "age_group",
        "tenure_band",
        "zero_balance_flag",
        "balance_band",
        "credit_score_band",
        "salary_band",
        "product_segment",
    ]
    for col in features:
        summary = (
            df.groupby(col, observed=False)["Exited"]
            .agg(customers="count", churned="sum", churn_rate_pct=lambda s: round(s.mean() * 100, 2))
        )
        print(f"\n-- {col} --")
        print(summary.to_string())


def main() -> None:
    df_raw = pd.read_csv(RAW_PATH)
    audit_data_quality(df_raw)

    df_clean = clean_data(df_raw)
    df_final = engineer_features(df_clean)

    OUT_PATH.parent.mkdir(parents=True, exist_ok=True)
    df_final.to_csv(OUT_PATH, index=False, lineterminator="\n")

    print(f"\nSaved cleaned dataset to: {OUT_PATH} ({df_final.shape[0]:,} rows, {df_final.shape[1]} columns)")
    print_feature_summary(df_final)


if __name__ == "__main__":
    main()
