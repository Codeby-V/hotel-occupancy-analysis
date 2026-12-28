-- For how many departments is each calendar month the emptiest?
-- Requires the view hotel_monthly (notebook section 1.3).
WITH monthly AS (
    SELECT department_label,
           month_num,
           AVG(occupancy_rate) AS avg_occ
    FROM hotel_monthly
    WHERE NOT is_covid
    GROUP BY department_label, month_num
),
ranked AS (
    SELECT department_label,
           month_num,
           RANK() OVER (PARTITION BY department_label ORDER BY avg_occ) AS rank_lowest
    FROM monthly
)
SELECT month_num AS emptiest_month,
       COUNT(*) AS nb_departments
FROM ranked
WHERE rank_lowest = 1
GROUP BY month_num
ORDER BY nb_departments DESC, month_num;
