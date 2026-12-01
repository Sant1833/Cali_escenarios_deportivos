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
3. How are different facility types (multi-purpose courts, swimming pools, outdoor gyms) distributed across urban and rural territories?

---

## 🔍 Key Findings
- **Territorial Coverage Gap:** High disparity between top-served districts (**Comuna [Top #]** with **[X.XX]** facilities per 10k residents) and underserved high-density districts (**Comuna [Bottom #]** with **[X.XX]** per 10k residents), falling well below the municipal median.
- **Urban vs. Rural Distribution:** Urban *comunas* concentrate **[X%]** of total facilities, whereas rural *corregimientos* show **[higher/lower per-capita coverage — verify in resumen_urbano_rural.csv]**.
- **Infrastructure Mix:** Neighborhood multi-purpose courts (*canchas múltiples*) represent **[X%]** of registered installations, while specialized aquatic and athletic facilities remain centralized.

---

## 📊 Visualizations & Interactive Dashboard
- **Interactive Dashboard:** *(Agrega aquí el enlace público de Looker Studio / Power BI cuando lo publiques, o borra esta línea mientras tanto)*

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