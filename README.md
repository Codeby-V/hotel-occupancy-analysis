# Hotel occupancy analysis (France)

## Business question
When and where are French hotels and similar accommodation least busy, so that their facilities and staff are free to host activities for non-guests?

Sub-questions:
1. Which months and departments have the lowest occupancy?
2. Is this seasonality stable from year to year (excluding 2020-2021)?
3. Where are low occupancy and a large number of nights combined?

## Data
INSEE monthly survey of collective tourist accommodation, published on
[data.gouv.fr](https://www.data.gouv.fr/datasets/frequentation-des-hebergements-touristiques/) (dataset DS_TOUR_FREQ). Scope: hotels and similar accommodation, department level
(a department is a French administrative area, 101 in total), 2011 to 2026 (data up to October 2026).
- Core: monthly occupancy rate (totals)
- Complement: total monthly nights (in thousands), which gives the size of each market

The raw files are not committed; download them from the page above into `data/`.

## Data cleaning
Documented step by step in `notebooks/01_exploration_and_cleaning.ipynb`. In short:
- Missing values are dropped, since filling them would invent data.
- A block of implausible values in Charente (March-August 2016, some above 100 %) is removed.
- 2020-2021 rows that have a value are kept and flagged `is_covid`, and excluded from seasonal comparisons.
- Unusual but plausible values are kept and documented.

The cleaned tables are saved as Parquet in `data/`.

## Data limits
- 2020-2021: many values are missing, especially from January to June 2020 and from November 2020 to April 2021, so department-level data is patchy and these years are excluded from seasonal comparisons.
- 2026 is partial (data to October): compare months, not yearly averages.
- Occupancy measures how full the beds are, not how busy the facilities (spa, pool, restaurant) are, so a low rate is only a proxy for spare capacity to host activities.
- Early 2022: low rates appear in several departments at once; the data does not state a cause.

## Project structure
- `notebooks/01_exploration_and_cleaning.ipynb`: exploration, cleaning, checks
- `data/`: cleaned tables (Parquet)
- `sql/`: analysis queries (in progress)

## Setup
```bash
python3 -m venv .venv
source .venv/bin/activate
pip install pandas pyarrow duckdb jupyter ipykernel matplotlib
```

## Status
Work in progress. Done: exploration and cleaning. Next: SQL analysis, dashboard, findings.
