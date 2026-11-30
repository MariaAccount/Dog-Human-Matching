-- Where do the respondents come from?
SELECT country,
       COUNT(*) AS respondents,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM humans), 1) AS pct
FROM humans
GROUP BY country
ORDER BY respondents DESC
LIMIT 10;