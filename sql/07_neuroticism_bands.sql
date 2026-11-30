-- How many people have low, medium or high neuroticism? (relevant for rule R2)
SELECT CASE
           WHEN neuroticism < 0.33 THEN 'low'
           WHEN neuroticism < 0.67 THEN 'medium'
           ELSE 'high'
       END AS band,
       COUNT(*) AS people,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM humans), 1) AS pct
FROM humans
GROUP BY band
ORDER BY MIN(neuroticism);