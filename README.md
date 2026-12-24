# Online Retail Sales Analysis

**LOKOSSOU Assivoin Koffi Abel** - Data & Business Analysis project

**[Read the full report (PDF, in French)](Analyse_des_ventes.pdf)**

## Business question
How to increase sales, retain the best customers and reduce cancellations?

## Tools
PostgreSQL and Python, run in Termux on Android.

## Key results (Dec 2010 - Dec 2011)
| Indicator | Value |
|---|---|
| Retained product sales | GBP 9,962,198 |
| Orders | 19,770 |
| Average order value | GBP 503.90 |
| Identified customers | 4,333 |
| Customers with 2+ orders | 65.3% |
| Cancellations / sales | 2.31% |

- Sales peak in November 2011 (December 2011 is incomplete).
- The United Kingdom accounts for about 85% of sales.
- Champions and Loyal customers: about 40% of identified customers, 82% of their sales.

## Recommendations
1. Launch a loyalty programme for Champions.
2. Win back at-risk customers.
3. Encourage recent occasional buyers to order again.
4. Prepare stock from summer for the year-end peak.
5. Validate very large orders before processing.

## Project files
- `convertir.py`: data conversion
- `import.sql`, `audit.sql`, `nettoyage.sql`: import, quality checks, cleaning
- `kpi.sql`, `analyses.sql`, `gros.sql`: indicators and analyses
- `rfm.sql`: customer segmentation
- `verif.sql`: assumption checks
- `graphiques.py`, `rapport.html`: charts

## Limitations
No cost data (profitability unknown), only about one year of data, about a quarter of rows have no customer ID.

## Data
[Online Retail, UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/352/online+retail), CC BY 4.0. Raw data files are not included in this repository.
