# Music Store Analysis
> SQL business intelligence on a digital music store — 7 questions, 7 answers, actionable insights.

![Python](https://img.shields.io/badge/Python-3.10+-blue?style=flat-square&logo=python)
![MySQL](https://img.shields.io/badge/MySQL-8.0-orange?style=flat-square&logo=mysql)
![Jupyter](https://img.shields.io/badge/Jupyter-Notebook-F37626?style=flat-square&logo=jupyter)

---

## Overview

This project performs end-to-end business intelligence analysis on the **Chinook Digital Music Store** dataset — a relational database modelling a real-world online music retailer. The analysis moves from raw data through Python cleaning, SQL querying, and chart-level visualisation to produce a final written business insights report.

The goal is not just to answer queries — it is to translate data into decisions a store manager could act on tomorrow.

---

## Dataset

The Chinook database contains **7 interconnected tables** representing the full lifecycle of a music store:

| Table | Rows | Description |
|---|---|---|
| Artist | 275 | Recording artists |
| Album | 347 | Albums linked to artists |
| Track | 3,503 | Tracks with genre, duration, and unit price |
| Genre | 25 | Music genre categories |
| Invoice | 614 | Customer purchase invoices |
| Invoice Line | 4,757 | Individual track-level purchases |
| Customer | 59 | Customer details with country and contact info |

---

## Project Structure

```
Music-Store-Analysis/
│
├── data/                        # Raw Chinook database files
├── processed_data/              # Cleaned CSVs exported after Python preprocessing
├── notebooks/                   # Jupyter notebooks (cleaning + SQL analysis)
└── Results/                     # Chart outputs and business insights report
```

---

## Workflow

### 1. Data cleaning — Python
- Loaded raw tables and inspected for nulls, duplicates, and type mismatches
- Standardised column names and date formats
- Exported cleaned tables as CSVs to `processed_data/`

### 2. SQL analysis — MySQL via Jupyter
Seven business questions were answered using MySQL queries across joined tables:

| # | Question | Business Purpose |
|---|---|---|
| Q1 | Which artists sell the most tracks? | Catalog stocking strategy |
| Q2 | What are the most purchased individual tracks? | Storefront featuring and bundling |
| Q3 | Which artist is most preferred in each country? | Regional market personalisation |
| Q4 | Who are the highest spending customers? | VIP loyalty programme targeting |
| Q5 | Who are the least active customers? | Re-engagement campaign targets |
| Q6 | Which genres generate the most sales? | Inventory prioritisation by genre |
| Q7 | Which genre dominates in each country? | Country-level catalog optimisation |

### 3. Visualisation — Python (Matplotlib / Seaborn)
Each query result was visualised inline in the notebook — horizontal bar charts, donut charts, and dual-panel comparisons matching the analytical question.

### 4. Business insights report
A written report (`Results/`) summarises every finding with a plain-English interpretation and a concrete recommendation for store management.

---

## Key Findings

- **Queen** leads all artists globally with 192 tracks sold — 48% more than the #3 artist
- **Rock accounts for 57.6%** of all revenue. Metal is a distant but loyal second at 13.5%
- **War Pigs** is the single most purchased track (31 times) — an outlier worth featuring
- **Czech Republic** produces the top 2 spenders globally despite being a small market
- **Spain and Norway** are the only countries where Metal outperforms Rock — unique catalog opportunity
- **Mark Philips** visited 10 times but purchased only 30 tracks — a high-intent, low-conversion customer worth a targeted pricing campaign
- **Reggae has only 2 total sales** — candidate for removal or deep discounting

---

## Business Recommendations

| Finding | Recommended Action |
|---|---|
| Rock = 57.6% of revenue | Increase Rock inventory by 30% |
| Metal = strong #2 | Increase Metal inventory by 15% |
| Queen leads globally | Expand Queen back-catalog immediately |
| Czech Republic = top spenders | Launch VIP loyalty programme |
| Spain & Norway prefer Metal | Dedicated Metal sections for those markets |
| Brazil top artist = Metallica | Stock more local and regional preferences per country |
| Reggae = 2 sales | Deep discount or remove from catalog |
| Mark Philips pattern | Price sensitivity re-engagement campaign |

---

## Tech Stack

| Tool | Purpose |
|---|---|
| Python 3.10+ | Data cleaning and preprocessing |
| Pandas | Dataframe operations |
| MySQL 8.0 | Business intelligence queries |
| Jupyter Notebook | Analysis environment |
| Matplotlib / Seaborn | Visualisation |

---

## How to Run

```bash
# Clone the repository
git clone https://github.com/divyabhuvaneshwaran/Music-Store-Analysis.git
cd Music-Store-Analysis

# Install dependencies
pip install pandas matplotlib seaborn mysql-connector-python jupyter

# Launch Jupyter
jupyter notebook
```

Open the notebook in `notebooks/` and run cells sequentially. Ensure your MySQL server is running and the Chinook database is loaded before executing SQL cells.

---

## About

**Analyst:** Divya Bhuvaneshwaran  
**Dataset:** Chinook Digital Music Store (open source)  
**Tools:** MySQL · Python · Jupyter  
**Focus:** SQL business intelligence, customer analytics, genre and market segmentation
