# Hotel occupancy analysis (France)

## Business question

When and where are French hotels and similar accommodation least busy, so that their facilities and staff are free to host activities for non-guests?

Three sub-questions:

1. Which months and departments have the lowest occupancy?
2. Is this seasonality stable from year to year (excluding 2020-2021)?
3. Where are low occupancy and a large number of nights combined?

## Data

Source: INSEE, tourist accommodation attendance (fréquentation des hébergements touristiques), published on [data.gouv.fr](https://www.data.gouv.fr/datasets/frequentation-des-hebergements-touristiques/).

- `DS_TOUR_FREQ_data.csv`: the raw data, 194,015 rows and 23 columns, separator `;`.
- `DS_TOUR_FREQ_metadata.csv`: the dictionary of codes (variables and modalities), used to get the department names.

The raw CSV files are not in the repository (see `.gitignore`). Download them from the link above and place them in `data/`.

After cleaning, there are two tables, saved as Parquet: occupancy rate (17,967 rows) and number of nights (17,961 rows). Both cover 101 departments, from January 2011 to October 2026.

## Data cleaning

Notebook `01_exploration_and_cleaning.ipynb` documents each decision.

- Missing values are dropped in both tables.
- In department 16 (Charente), the occupancy rates from March to August 2016 are implausible, so they are removed from the occupancy table. The nights for these months are kept.
- 2020 and 2021 are flagged with `is_covid` and excluded from the analysis.
- Unusual but plausible values are kept.

## Findings

1. **Winter is the least busy season for hotels.**
December, January and February are the least busy months, with average occupancy rates of 44.0%, 42.2% and 46.6%, respectively, compared to over 62% between June and September. Therefore, it is recommended to prioritise these three months for offering activities to non-hotel guests, as this is when hotels have the most unused capacity, staff are likely to be more available, and hotels could benefit the most from an additional source of revenue.

2. **Seasonality remains consistent throughout the years.**
Across the 13 years studied, the results remain relatively consistent. January is the least busy month in 12 out of the 13 years, with December being the exception in 2012. Furthermore, both December and January are consistently among the three least busy months every year. Therefore, the programme can confidently be implemented on an annual basis, without having to reconsider the timing from one year to the next.

3. **Even if the question of where to start remains open, the question of when is already answered.**
Indeed, the least busy months are relatively consistent across departments. Out of the 101 departments studied, January is the least busy month in 60 departments and December in 28, accounting for approximately 87% of all departments. Therefore, regardless of which departments are prioritised, the period during which activities are offered can remain the same. The decision of where to start can consequently be based on other criteria, such as the size of the hotel market in each department.

4. **Prioritise departments with a large hotel market and significant unused capacity.**
Between November and March, 14 departments have an occupancy rate below the median (44.9%) and a number of overnight stays above the median (67,300 per month). What makes these departments particularly interesting is that, despite having a relatively large hotel market, a significant proportion of their accommodation capacity remains unused during this period. They therefore represent an opportunity to leverage existing hotel resources and generate additional revenue.
Among these departments, department 06 (Alpes-Maritimes) stands out with an average of 442,200 overnight stays per month and an occupancy rate of only 42.3%.
Furthermore, four of these departments (department 29 (Finistère), department 56 (Morbihan), department 65 (Hautes-Pyrénées) and department 66 (Pyrénées-Orientales)) meet both criteria not only during the winter months but also when looking at the full year.
Therefore, it is recommended to start with these four departments, as they present potential opportunities to generate additional revenue beyond the winter season, followed by department 06 (Alpes-Maritimes) due to the size of its hotel market.

## Data limits

- The data is patchy in 2020 and 2021 (many missing values), and 2026 stops in October.
- The occupancy rate is a proxy: it shows how full the hotels are, not how many facilities or staff are actually available.
- In January 2022, the occupancy rates are very low in department 75 (Paris) and department 92 (Hauts-de-Seine). They are kept because they are plausible.
- 12 department-months have an occupancy rate but no nights (department 976 (Mayotte), 2015). They stay in the occupancy table and have no value for nights.

## Project structure

```
hotel-occupancy-analysis/
├── data/
│   ├── occupancy_clean.parquet
│   └── nights_clean.parquet
├── notebooks/
│   ├── 01_exploration_and_cleaning.ipynb
│   └── 02_sql_analysis.ipynb
├── sql/
│   └── 01_... to 06_... (the six final queries)
└── README.md
```

The queries in `sql/` need the views created in `02_sql_analysis.ipynb` (`hotel_monthly` and `department_profile`).

## Setup

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install pandas pyarrow duckdb jupyter ipykernel matplotlib
```

## Status

Done: exploration and cleaning, SQL analysis, findings. Next: data agent.