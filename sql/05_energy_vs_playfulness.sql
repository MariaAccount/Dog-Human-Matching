-- Are energetic breeds also playful? (supports averaging both into "energy")
SELECT energy_level,
       COUNT(*) AS breeds,
       ROUND(AVG(playfulness_level), 2) AS avg_playfulness
FROM dogs
GROUP BY energy_level
ORDER BY energy_level;