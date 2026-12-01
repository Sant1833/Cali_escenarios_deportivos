"""
ETL Pipeline: Cleaning & Demographic Enrichment of Cali Sports Facilities
Author: Santiago Andrés García Sánchez
"""
from pathlib import Path
import pandas as pd

RAW_DIR = Path("data/raw")
PROCESSED_DIR = Path("data/processed")


def standardize_text(series: pd.Series) -> pd.Series:
    """Trim whitespace, normalize case, and strip accents for reliable joins."""
    return (
        series.astype(str)
        .str.strip()
        .str.upper()
        .str.normalize("NFKD")
        .str.encode("ascii", errors="ignore")
        .str.decode("utf-8")
    )


def run_etl(facilities_file: str, population_file: str) -> pd.DataFrame:
    """Load raw datasets, clean fields, merge demographics, and compute KPIs."""
    df_fac = pd.read_csv(RAW_DIR / facilities_file)
    df_pop = pd.read_csv(RAW_DIR / population_file)

    # 1. Deduplicate and standardize join keys
    df_fac = df_fac.drop_duplicates().copy()
    df_fac["territorio_key"] = standardize_text(df_fac["comuna_corregimiento"])
    df_pop["territorio_key"] = standardize_text(df_pop["territorio"])

    # 2. Aggregate facility counts per territory
    agg_fac = (
        df_fac.groupby("territorio_key", as_index=False)
        .agg(total_escenarios=("territorio_key", "count"))
    )

    # 3. Merge with demographic data
    df_merged = pd.merge(df_pop, agg_fac, on="territorio_key", how="left")
    df_merged["total_escenarios"] = df_merged["total_escenarios"].fillna(0).astype(int)

    # 4. Compute coverage rate per 10,000 residents
    df_merged["tasa_por_10k_hab"] = (
        (df_merged["total_escenarios"] * 10_000) / df_merged["poblacion_total"]
    ).round(2)

    PROCESSED_DIR.mkdir(parents=True, exist_ok=True)
    output_path = PROCESSED_DIR / "cobertura_deportiva_cali.csv"
    df_merged.to_csv(output_path, index=False)
    print(f"ETL completed successfully -> {output_path} ({len(df_merged)} rows)")
    return df_merged


if __name__ == "__main__":
    # Update filenames to match your exact CSV names in data/raw/
    print("Ready to execute ETL. Place raw CSVs in data/raw/ and call run_etl().")
