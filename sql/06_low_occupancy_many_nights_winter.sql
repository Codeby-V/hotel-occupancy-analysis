-- Same selection as 05, restricted to the quietest months (November to March).
-- Requires the view hotel_monthly (notebook section 1.3).
WITH winter AS (
    SELECT department_label,
           ROUND(AVG(occupancy_rate), 1)   AS avg_occupancy,
           ROUND(AVG(nights_thousands), 1) AS avg_nights_thousands
    FROM hotel_monthly
    WHERE NOT is_covid
      AND month_num IN (11, 12, 1, 2, 3)
    GROUP BY department_label
),
medians AS (
    SELECT MEDIAN(avg_occupancy)        AS median_occupancy,
           MEDIAN(avg_nights_thousands) AS median_nights
    FROM winter
)
SELECT w.department_label,
       w.avg_occupancy,
       w.avg_nights_thousands
FROM winter AS w
CROSS JOIN medians AS m
WHERE w.avg_occupancy < m.median_occupancy
  AND w.avg_nights_thousands > m.median_nights
ORDER BY w.avg_nights_thousands DESC;
