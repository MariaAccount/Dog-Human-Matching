-- How are breeds distributed across affection ratings?
SELECT affectionate_with_family AS rating,
       COUNT(*) AS breeds,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM dogs), 1) AS pct
FROM dogs
GROUP BY rating
ORDER BY rating;