-- Is the seasonality stable from year to year (2020-2021 and 2026 excluded)?
-- Requires the view hotel_monthly (notebook section 1.3).
WITH monthly AS (
    SELECT year,
           month_num,
           AVG(occupancy_rate) AS avg_occ
    FROM hotel_monthly
    WHERE NOT is_covid AND year < 2026
    GROUP BY year, month_num
),
ranked AS (
    SELECT year,
           month_num,
           RANK() OVER (PARTITION BY year ORDER BY avg_occ) AS rank_lowest
    FROM monthly
)
SELECT year,
       MAX(CASE WHEN rank_lowest = 1 THEN month_num END) AS lowest,
       MAX(CASE WHEN rank_lowest = 2 THEN month_num END) AS second_lowest,
       MAX(CASE WHEN rank_lowest = 3 THEN month_num END) AS third_lowest
FROM ranked
GROUP BY year
ORDER BY year;
