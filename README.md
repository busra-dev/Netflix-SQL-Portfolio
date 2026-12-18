# Netflix Viewing Trends: H2 2025 vs H1 2026

A PostgreSQL project comparing Netflix viewing reports for July–December 2025 and January–June 2026.

## Data sources

- [Netflix What We Watched: Second Half of 2025](https://about.netflix.com/en/news/what-we-watched-the-second-half-of-2025)
- [Netflix What We Watched: First Half of 2026](https://about.netflix.com/en/news/what-we-watched-the-first-half-of-2026)

The report workbooks are not included in this repository. Download them from Netflix’s official pages and prepare the Movies and Shows sheets as UTF-8 CSV files before loading them into PostgreSQL.

## Questions explored

- How did total viewing hours and the Movies/Series mix change between periods?
- Which titles led each period?
- Which titles with matching content type and release date gained or lost views?
- How do availability, release cohort, and runtime relate to viewing?

## Methods and tools

- PostgreSQL 18 and psql
- A unified `netflix_titles` view built from the Movies and Shows source sheets
- Data type conversion, missing value checks, and runtime parsing
- CTEs, window functions, `NTILE`, `ROW_NUMBER`, and `PERCENTILE_CONT`

## Key findings

- Total reported viewing hours increased from 96.21 billion in H2 2025 to 97.66 billion in H1 2026, about 1.5%.
- The Series share rose from 74.21% to 76.13%; the Movies share fell from 25.79% to 23.87%.
- *KPop Demon Hunters* had 481.6 million report-period views in H2 2025 and 130.4 million in H1 2026.
- Several earlier seasons of *Bridgerton* and other returning franchises gained views in H1 2026.

## Interpretation

Reported viewing hours increased by about 1.5% from H2 2025 to H1 2026. Series viewing rose by 4.1%, while movie viewing fell by 6.1%. The Series share increased by 1.92 percentage points, and its growth more than offset the decline in movie viewing.

Several returning titles, including earlier seasons of *Bridgerton* and *ONE PIECE: Season 1*, gained report-period views in H1 2026. This suggests continued viewing of selected catalog titles, but the reports do not explain what caused those increases.

## Visuals

### Reported viewing hours

![Stacked comparison of reported viewing hours and Movies/Series share by report period](visuals/viewing-hours-by-period.png)

### Largest changes among repeat titles

![Largest increases and decreases in report-period views for exact title, type, and release-date matches](visuals/repeat-title-view-changes.png)

### Selected returning titles

![Report-period views for selected returning titles in H2 2025 and H1 2026](visuals/selected-returning-titles.png)

## Limitations

- Netflix defines views as hours viewed divided by runtime; this is not a count of unique viewers.
- Release dates are missing for many entries. The title comparison requires matching content type and release date, so entries without a date are excluded.
- The two reports cover different six-month windows. Changes are descriptive and do not establish what caused viewing to rise or fall.
- Content type follows the report’s source sheet. Some entries listed in Movies have series-like names, so they are not automatically reclassified.

## Project files

- `00_schema.sql` — raw table and unified view definitions
- `01`–`06` — H1 2026 analysis
- `07`–`10` — report-period setup and import steps
- `11`–`15` — cross-period comparisons and title matching checks
- `visuals/` — chart generation script and PNG figures
- `16_load_reports_template.sql` — psql import template for both periods; update the file paths and run only on empty raw tables.