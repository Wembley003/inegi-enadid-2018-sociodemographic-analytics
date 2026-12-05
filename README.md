# Sociodemographic & Maternal-Child Health Analytics · INEGI ENADID 2018

![R](https://img.shields.io/badge/R-dplyr_%26_ggplot2-276DC3?style=flat-square&logo=r&logoColor=white)
![Python](https://img.shields.io/badge/Python-Statistical_Verification-3776AB?style=flat-square&logo=python&logoColor=white)
![Statistics](https://img.shields.io/badge/INEGI-ENADID_2018_Methodology-0F766E?style=flat-square)

Methodological framework, weighted microdata analysis scripts (**R** & **Python**), and indicator verification for Mexico's **National Survey of Demographic Dynamics (ENADID 2018 — INEGI)**, focusing on **Section 8 (Maternal and Child Health)**, household classification, expansion factors (`fac_per`, `fac_viv`), and statistical precision controls.

![ENADID 2018 Section 8 Indicators](docs/img/enadid_smi_indicators.png)

## Key Official Indicators Verified (ENADID 2018)

| Table / Indicator | Universe & Denominator Rule | Verified National Result | Methodological Note |
|---|---|---|---|
| **Cuadro 8.3 · Revisión Posparto** | Women with last pregnancy (`9,715,017`), **excluding** *No sabe* (`198,456`) → `N = 9,516,561` | **82.05%** with checkup (`7,808,009`) · **17.95%** without (`1,708,552`) | Among those with checkup, **83.60%** (`6,527,617`) had their first visit within 15 days and **16.40%** after 15 days. |
| **Cuadro 8.4 · Lactancia Materna** | Live births (`8,775,293`), **including** *No especificado* (`133,924`) | **92.13%** breastfed (`8,085,014`) · **6.34%** not (`556,355`) · **1.53%** unspecified | Universe is smaller than Cuadros 8.1/8.3 because it counts live births rather than total pregnancies. |
| **Cuadro 8.2 · Cesáreas** | Women with C-section vs. all deliveries | **50.5%** of C-sections were scheduled (**23.3%** of all deliveries) | Decision timing: **46.2%** prenatal visits, **25.6%** before labor, **28.3%** during labor. |
| **Cuadros 2.2 & 2.3 · TGF** | Women of childbearing age (MEF: 15–49 yrs; module interviews 15–54 yrs) | **2.07** (Cuadro 2.2) vs **2.10** (Cuadro 2.3) | Differences reflect reference period definitions (triennium vs. quinquennium). |
| **Cuadro 16.1 · Hogares** | Household class (Familiar / No familiar) & type | **0.5%** *compuestos* · **0.6%** *corresidentes* (national) | State cells repeating `0.43%` reflect a **tabulation floor** (*piso de tabulación*) due to high CV / low sample count — not valid for state ranking. |

## Core Methodological Safeguards Implemented

1. **Weighted Stratum Rates (Avoiding Simpson's / Unweighted Average Bias):** When grouping the 32 federal entities into custom strata (`<150k`, `150k–400k`, `>400k`), rates are strictly computed as $\sum \text{Numerator} / \sum \text{Denominator}$, never as a simple arithmetic mean of state percentages.
2. **Survey Expansion Factors:** Uses official INEGI person (`fac_per` in `SMI`) and housing (`fac_viv` in `TSDem`) expansion weights for unbiased national and state estimates.
3. **Statistical Precision & CV Awareness:** Flags low-precision cells (high Coefficient of Variation / tabulation floors) before any comparative ranking.

## Repository Structure

```text
├── src/
│   └── enadid_smi_indicators.py     # Verified Python calculations & denominator assertions
├── R/
│   └── analisis_enadid_2018.R       # Weighted TSDem/SMI microdata pipeline & population pyramid
├── docs/img/
│   └── enadid_smi_indicators.png    # Publication-ready INEGI-styled summary figure
├── requirements.txt
└── LICENSE
```

## Author

**Wembley Emmanuel Ibarra Tepato** · Data Science, Public Statistics & Quantitative Analytics
