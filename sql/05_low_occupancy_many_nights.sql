-- Where are low occupancy (below the median) and many nights (above the median) combined?
-- Requires the view department_profile (notebook section 4.1).
WITH medians AS (
    SELECT MEDIAN(avg_occupancy)        AS median_occupancy,
           MEDIAN(avg_nights_thousands) AS median_nights
    FROM department_profile
)
SELECT p.department_label,
       p.avg_occupancy,
       p.avg_nights_thousands
FROM department_profile AS p
CROSS JOIN medians AS m
WHERE p.avg_occupancy < m.median_occupancy
  AND p.avg_nights_thousands > m.median_nights
ORDER BY p.avg_nights_thousands DESC;
