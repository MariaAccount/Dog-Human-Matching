
-- Which breeds have the most energy?
SELECT breed, energy_level, playfulness_level
FROM dogs
ORDER BY energy_level DESC, playfulness_level DESC
LIMIT 10;