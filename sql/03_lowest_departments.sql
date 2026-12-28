-- Which departments have the lowest average occupancy?
-- Requires the view hotel_monthly (notebook section 1.3).
SELECT department_label,
       COUNT(*) AS nb_months,
       ROUND(AVG(occupancy_rate), 1) AS avg_occupancy
FROM hotel_monthly
WHERE NOT is_covid
GROUP BY department_label
ORDER BY avg_occupancy
LIMIT 10;
