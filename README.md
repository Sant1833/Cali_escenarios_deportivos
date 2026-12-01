# 🏟️ Geospatial & Equity Analysis of Public Sports Facilities in Cali

![Python](https://img.shields.io/badge/Python-3.10+-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-Data_Wrangling-150458?style=for-the-badge&logo=pandas&logoColor=white)
![GeoPandas](https://img.shields.io/badge/GeoPandas-Spatial_Analysis-139C5A?style=for-the-badge)
![SQL](https://img.shields.io/badge/SQL-Analytical_Queries-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![BI](https://img.shields.io/badge/BI-Power_BI_%2F_Looker-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)

## 📌 Business & Urban Planning Problem
Equitable access to public sports infrastructure directly impacts public health, youth engagement, and social cohesion. Using **617 municipal open-data records** from the Mayor's Office of Santiago de Cali (*Datos Abiertos Alcaldía de Cali*) combined with official demographic projections, this project evaluates **territorial equity across Cali's 22 urban districts (*comunas*) and 15 rural zones (*corregimientos*)**.

**Core Questions Answered:**
1. Which *comunas* and *corregimientos* suffer the steepest deficit in sports facilities per 10,000 inhabitants?
2. How does the city-wide mean compare against the median when accounting for high-concentration sports complexes?
3. How are different facility types (recreational parks, sports centers, multi-purpose courts) distributed across urban and rural territories?

---

## 🔍 Key Findings
- **9.5x Territorial Coverage Gap:** **Comuna 7** leads urban access with **6.11 facilities per 10,000 residents** (12.37 installations per 10k), whereas **Comuna 3** (**0.64**) and **Comuna 22** (**0.79**) show the lowest per-capita availability—well below the urban median of **2.20 facilities per 10,000 residents** (mean: **2.41**).
- **Urban vs. Rural Trade-off:** Urban *comunas* concentrate **95.95% of all facilities (592)** and **98.42% of individual sports installations (1,432)**, averaging **2.42 installations per facility**. In contrast, rural *corregimientos* hold **4.05% of facilities (25)** with simpler infrastructure (**0.92 installations per facility**), yet achieve a higher per-capita rate (**6.82 vs. 2.44 per 10k residents**) due to lower population density, led by **Navarro (25.71)** and **La Leonera (23.92)**.
- **Infrastructure Mix:** Four categories account for **76.3% of all registered venues**—Recreational Parks (**25.3%**), Sports Centers / *Polideportivos* (**19.1%**), Multi-Purpose Courts (**16.7%**), and Single Courts (**15.2%**)—while High-Performance Centers represent only **0.8%**.

---

## 📊 Visualizations

### Spatial Coverage Rate per 10,000 Inhabitants
![Cali Sports Coverage Map](assets/mapa_escenarios_por_10k.png)

### District Ranking & Infrastructure Breakdown
| Coverage Ranking (Per 10k Residents) | Facility Types Distribution |
| :---: | :---: |
| ![Ranking by District](assets/ranking_esc_por_10k.png) | ![Facility Types](assets/tipos_escenario.png) |

---

## 🗂️ Repository Structure
```text
Cali_escenarios_deportivos/
├── assets/
│   ├── corregimientos_esc_por_10k.png
│   ├── escenarios_por_comuna.png
│   ├── instalaciones_pct.png
│   ├── mapa_escenarios_por_10k.png
│   ├── ranking_esc_por_10k.png
│   └── tipos_escenario.png
├── data/
│   ├── raw/                 # Original municipal open-data CSVs & DIVIPOLA geodatabase
│   └── processed/           # Cleaned, standardized datasets ready for BI & SQL
├── notebooks/
│   ├── 01_exploracion.ipynb
│   ├── 02_analisis.ipynb
│   ├── 03_poblacion_mapa.ipynb
│   └── 04_graficos_finales.ipynb
├── sql/
│   └── analisis_cobertura.sql
├── src/
│   └── etl_pipeline.py      # Reproducible Python ETL script
├── requirements.txt
└── README.md
```

---

## 🚀 How to Reproduce Locally
```bash
# 1. Clone the repository
git clone [https://github.com/Sant1833/Cali_escenarios_deportivos.git](https://github.com/Sant1833/Cali_escenarios_deportivos.git)
cd Cali_escenarios_deportivos

# 2. Create a virtual environment and install dependencies
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt

# 3. Run the ETL pipeline
python src/etl_pipeline.py
```

---

## 👤 Author
**Santiago Andrés García Sánchez** — Data Engineering Student & Junior Data Analyst  
[LinkedIn](https://linkedin.com/in/santiago-garcia-sanchez) • [GitHub](https://github.com/Sant1833)
---

## 👤 Author
**Santiago Andrés García Sánchez** — Data Engineering Student & Junior Data Analyst  
[LinkedIn](https://linkedin.com/in/santiago-garcia-sanchez) • [GitHub](https://github.com/Sant1833)
