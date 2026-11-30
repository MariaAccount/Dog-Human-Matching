-- How does neuroticism vary across countries? (countries with at least 1,000 respondents)
SELECT country,
       COUNT(*) AS respondents,
       ROUND(AVG(neuroticism), 3) AS avg_neuroticism
FROM humans
WHERE country <> 'NONE'
GROUP BY country
HAVING COUNT(*) >= 1000
ORDER BY avg_neuroticism DESC;