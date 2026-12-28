-- Which calendar months have the lowest average occupancy?
-- Requires the view hotel_monthly (notebook section 1.3).
SELECT month_num,
       ROUND(AVG(occupancy_rate), 1) AS avg_occupancy
FROM hotel_monthly
WHERE NOT is_covid
GROUP BY month_num
ORDER BY avg_occupancy;
